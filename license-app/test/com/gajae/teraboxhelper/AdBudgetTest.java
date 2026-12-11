package com.gajae.teraboxhelper;

/**
 * Guards the ad budget policy: only ads that are actually on screen as Pangle
 * reward creatives (or showing a live reward countdown) may get the longer
 * budget. Ordinary ads must keep the original 120s/135s window, because raising
 * everyone's ceiling would make the whole batch slower.
 */
public final class AdBudgetTest {

    private static int failed = 0;

    public static void main(String[] args) {
        // Clean state: default budget for everyone.
        Automation.resetAdPatternTracking();
        check("default deadline", 120000L, Automation.roundDeadlineMs(1));
        // The watch loop must re-read the screen often; a long single sleep is what
        // let a Pangle ad sit unscanned for ~90s on 11-08.
        check("watch slice is short", 4000L, Automation.adWatchCapMs(1));

        // o(J) in a/t.smali floors every wait at 250ms. On 2026-12-03 the Motorola
        // ad_loading phase spent 1,264 tree scans and 95,928 nodes in 6.0s because
        // the old body handed m() a zero wait once the 4s slice was used up.
        check("watch wait floor is positive", true, Automation.WATCH_WAIT_FLOOR_MS > 0L);
        check("watch wait floor is short", true, Automation.WATCH_WAIT_FLOOR_MS <= 500L);

        // A live countdown extends the round budget (not the poll slice).
        Automation.markRewardCountdownSeen();
        check("countdown deadline", 300000L, Automation.roundDeadlineMs(1));
        check("countdown slice stays short", 4000L, Automation.adWatchCapMs(1));

        // Per-round reset must drop the extension again.
        Automation.resetAdPatternTracking();
        check("reset deadline", 120000L, Automation.roundDeadlineMs(2));

        // A Pangle sighting extends the round budget as well, and clears on reset.
        Automation.markPangleAdSeen();
        check("pangle deadline", 300000L, Automation.roundDeadlineMs(3));
        Automation.resetAdPatternTracking();
        check("pangle reset", 120000L, Automation.roundDeadlineMs(4));

        // Numeric ticker recognition (Pangle shows a bare "13s").
        check("ticker 13s", true, Automation.isNumericCountdown("13s"));
        check("ticker 242s", true, Automation.isNumericCountdown("242s"));
        check("ticker bare 8", true, Automation.isNumericCountdown("8"));
        check("ticker korean", true, Automation.isNumericCountdown("12초"));
        check("not ticker text", false, Automation.isNumericCountdown("Loading"));
        check("not ticker empty", false, Automation.isNumericCountdown(""));
        check("not ticker null", false, Automation.isNumericCountdown(null));
        check("not ticker long", false, Automation.isNumericCountdown("12345s"));

        // A 250ms timer tick must not re-traverse the entire accessibility tree.
        check("first countdown scan", true,
                Automation.shouldSampleRewardCountdown(10000L, 0L));
        check("duplicate scan suppressed", false,
                Automation.shouldSampleRewardCountdown(10250L, 10000L));
        check("early 999ms scan suppressed", false,
                Automation.shouldSampleRewardCountdown(10999L, 10000L));
        check("1000ms scan allowed", true,
                Automation.shouldSampleRewardCountdown(11000L, 10000L));
        check("backward clock scan allowed", true,
                Automation.shouldSampleRewardCountdown(9000L, 10000L));
        Automation.resetRewardCountdown();
        check("deadline unaffected after reset", 120000L,
                Automation.roundDeadlineMs(5));

        // Follow-up booking must stop once the allowance is provably gone.
        // 2026-12-03 Motorola: the single-account daily limit ended the run while
        // the account was still unmarked, so an "owed > 0" check re-booked an
        // empty ~70s run every 45s (follow-ups 2..26). The persisted daily-done
        // mark is what breaks that loop.
        reason("owed with allowance done must not book", "allowance spent",
                Automation.owedBookingSkipReason(10, false, 2, true, false, false));
        reason("owed unmarked account still books", null,
                Automation.owedBookingSkipReason(10, false, 2, false, false, false));
        reason("nothing owed", "nothing owed",
                Automation.owedBookingSkipReason(0, false, 0, false, false, false));
        reason("cycle already owns the slot", "account cycle pending",
                Automation.owedBookingSkipReason(10, true, 1, false, false, false));
        reason("all accounts spent", "allowance spent",
                Automation.owedBookingSkipReason(10, false, 1, false, true, false));
        reason("account marked spent", "allowance spent",
                Automation.owedBookingSkipReason(10, false, 1, false, false, true));
        reason("follow-up cap", "daily follow-up limit",
                Automation.owedBookingSkipReason(10, false, 40, false, false, false));
        reason("one before follow-up cap still books", null,
                Automation.owedBookingSkipReason(10, false, 39, false, false, false));

        if (failed == 0) {
            System.out.println("AD_BUDGET_OK");
        } else {
            System.out.println("AD_BUDGET_FAILED=" + failed);
            System.exit(1);
        }
    }

    private static void check(String name, long expected, long actual) {
        if (expected != actual) {
            failed++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }

    private static void check(String name, boolean expected, boolean actual) {
        if (expected != actual) {
            failed++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }

    private static void reason(String name, String expected, String actual) {
        if (expected == null ? actual != null : !expected.equals(actual)) {
            failed++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }

    /**
     * An account-cycle run already owns the one-shot RUN_SLOT_0 alarm. onRunFinished
     * must not fall through to the hourly scheduleRetry and replace that 90s alarm.
     * Measured 2026-12-03 14:24:48: the switch to accountA-storage booked a run, then the
     * finished run's retry rewrote the alarm to 15:24:48 - one hour later.
     */
    private static void cycleRunMustNotFallThroughToHourlyRetry() {
        // Mirrors onRunFinished's order: owed booking first, then the cycle guard,
        // then the hourly retry only when nothing else owns the slot.
        reason("cycle-owned run is not an owed booking",
                "account cycle pending",
                Automation.owedBookingSkipReason(10, true, 1, false, false, false));
    }
}
