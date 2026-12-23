package com.dualcore.teracookie;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;

import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Small helpers used by the automation worker and the schedule receiver.
 * Written in Java so the logic can be reviewed and rebuilt without hand-editing
 * smali; callers only invoke these static methods.
 */
public final class Automation {

    /** Benefit tiers seen on the TeraBox benefits page when nothing is left. */
    private static final int MIN_CLAIMED_TIERS = 3;

    /** Upper bound the app already applies to a batch. */
    private static final int MAX_ROUNDS = 200;

    /** Progress text such as "6/10" stored by the event logger. */
    private static final Pattern PROGRESS = Pattern.compile("(\\d+)\\s*/\\s*(\\d+)");

    private Automation() {
    }

    /**
     * The "N/M" progress counter as a pair, or null when it cannot be read.
     *
     * Kept separate from {@link #PROGRESS} so the spent-account decision can be
     * tested without Android. Returns null for anything that is not a sane
     * counter (0/0, 5/4, "70", null).
     */
    static int[] parseProgress(String text) {
        if (text == null) {
            return null;
        }
        String s = text.trim();
        if (s.isEmpty()) {
            return null;
        }
        java.util.regex.Matcher m = PROGRESS.matcher(s);
        if (!m.find()) {
            return null;
        }
        try {
            int done = Integer.parseInt(m.group(1));
            int total = Integer.parseInt(m.group(2));
            if (done < 0 || total <= 0 || done > total) {
                return null;
            }
            return new int[] {done, total};
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /**
     * True when the counter reads 0/N: nothing earned from this account all day.
     *
     * On 2026-11-27 an account sat at "0/70" and every ad came back
     * NOT_STARTED or credited nothing. The worker's {@code dailyRewardDone}
     * flag covers only "counter missing" and "tiers claimed", so this case
     * ended as {@code run_failed} and the other accounts were never tried.
     */
    public static boolean isZeroProgress(String text) {
        int[] p = parseProgress(text);
        return p != null && p[0] == 0;
    }

    /**
     * Whether this account has nothing left today, and why.
     *
     * @return one of "daily_reward_done", "claimed_tiers", "zero_progress",
     *         or "not_spent"
     */
    public static String spentReason(boolean dailyFlag, String progressText,
                                     int claimedTiers) {
        if (dailyFlag) {
            return "daily_reward_done";
        }
        if (claimedTiers >= MIN_CLAIMED_TIERS) {
            return "claimed_tiers";
        }
        if (isZeroProgress(progressText)) {
            return "zero_progress";
        }
        return "not_spent";
    }

    /**
     * Whether an ending run should hand TeraBox to the next account.
     *
     * A single failure must not abandon an account that still has rewards.
     * `reason:"not_spent"` means the account was not proven spent; the only
     * evidence that justifies leaving it is {@link #ENTRY_FAILURE_LIMIT}
     * CONSECUTIVE rounds that never entered an ad. A rewarded video that played
     * but credited nothing is retried on the same account (user correction,
     * 2026-12-11: "3회연속보상이 아니라 광고진입으로").
     *
     * History: three `benefit_dialog_unavailable` failures once abandoned a live
     * account (measured 2026-12-04, account at 3/200); the opposite fix then
     * refused every handover (2026-12-08, 36 entry failures / 200 rounds owed).
     * The try counter is now bumped once per round and only when no ad started,
     * so three tries means three real ad-entry failures.
     */
    static boolean shouldSwitchAccountOnEnd(String reason, boolean multiAccountOn,
                                            int cyclesDone, int maxCycles,
                                            boolean allSpent, int consecutiveFailures) {
        return shouldSwitchAccountOnEnd(reason, multiAccountOn, cyclesDone,
                maxCycles, allSpent, consecutiveFailures, 0);
    }

    static boolean shouldSwitchAccountOnEnd(String reason, boolean multiAccountOn,
                                            int cyclesDone, int maxCycles,
                                            boolean allSpent, int consecutiveFailures,
                                            int entryFailures) {
        if (!multiAccountOn) {
            return false;
        }
        if ("not_spent".equals(reason) && entryFailures < ENTRY_FAILURE_LIMIT) {
            // Stay on the account for reward failures or < 3 entry failures.
            // After 3 consecutive benefit-entry failures (e.g. TeraBox withheld
            // the chest/watch entry on this account), move on to the next account
            // without marking this one spent/200.
            return false;
        }
        if (allSpent || cyclesDone >= maxCycles) {
            return false;
        }
        return true;
    }

    /**
     * Benefit-entry ATTEMPTS after which an account is considered unable to
     * progress for now, so the run moves to the next account instead of retrying it
     * forever.
     *
     * The user's instruction (2026-12-09): "진행 시도를 3번해보고 안되면 진행불가하고
     * 다음 계정으로 로그인해서 진행해". Three tries, then declare the account
     * unavailable and log in to the next one.
     *
     * Counted in ATTEMPTS, one per round, not in scans. The earlier counter was
     * scan-based (limit 12, roughly one attempt) and the switch still waited for
     * three failed ROUNDS on top of that, so a withheld page cost about 9 minutes
     * before the account was left. The attempt counter is bumped once per failed
     * round by the worker, so three tries means three rounds.
     */
    static final int ENTRY_FAILURE_LIMIT = 3;

    /**
     * UI state index meaning "이 계정은 지금 진행 불가".
     *
     * Reuses the CANCELLED slot (5) because that is already rendered as a stopped
     * run, and adds the human-readable cause in the detail line. A brand-new state
     * would need a name in the status table, which the UI reads by index.
     */
    static final int STATE_PROGRESS_UNAVAILABLE = 5;

    /**
     * True once this account has failed to show the benefits page often enough that
     * the run should move on now, without waiting for the round budget.
     *
     * The user's request (2026-12-09): "진입할 페이지가 없으면 진행불가로 앱에서
     * 표시하고 다른 계정으로 넘어가". This is the predicate behind that display.
     */
    public static boolean shouldReportProgressUnavailable(int entryFailures) {
        return entryFailures >= ENTRY_FAILURE_LIMIT;
    }

    /**
     * True when this run has spent its benefit-entry tries on the current account.
     *
     * Called by the smali worker right after it records one failed try, so the app
     * can show "진행 불가" at the third try instead of waiting for the round-level
     * handover decision. Public because package "a" calls it.
     */
    public static boolean enterBenefitAttemptsExhausted() {
        return consecutiveEntryFailures >= ENTRY_FAILURE_LIMIT;
    }

    /** Human-readable cause shown in the app while an account cannot progress. */
    public static String progressUnavailableDetail() {
        return "\uc9c4\ud589 \ubd88\uac00: \ud61c\ud0dd \ud398\uc774\uc9c0 \uc5c6\uc74c"
                + " (\ub2e4\ub978 \uacc4\uc815\uc73c\ub85c \uc804\ud658)";
    }

    /** Benefit-entry attempts this run. Three of these move the run on. */
    private static int consecutiveEntryFailures = 0;

    /**
     * Records that one round failed WITHOUT entering an ad.
     *
     * The smali worker calls this on every `round_failed`, including a watched ad
     * that paid nothing. Only an ad-entry failure counts toward the three-try
     * handover (user correction, 2026-12-11: "3회연속보상이 아니라 광고진입으로"):
     * a rewarded video that played but credited no Gold is a network/reward issue,
     * not evidence that the account cannot enter ads. `adsThisRound` is bumped by
     * {@link #noteAdStarting()} and reset at the start of each round, so this
     * increments only when no ad started in the round.
     */
    public static void noteBenefitEntryFailure() {
        if (adsThisRound > 0) {
            return;
        }
        if (lastService instanceof RewardAccessibilityService
                && stopped((RewardAccessibilityService) lastService)) {
            return;
        }
        consecutiveEntryFailures++;
    }

    /** Any rewarded round clears the entry-failure streak. */
    public static void clearBenefitEntryFailures() {
        consecutiveEntryFailures = 0;
    }

    /**
     * Consecutive entry failures this run.
     *
     * PUBLIC because the smali scan loop (package "a") calls it to decide when to
     * show "진행 불가" in the app. Measured 2026-12-09 08:38:06: a package-private
     * version threw
     *
     *   workflow_fatal_error {"error":"IllegalAccessError",
     *                         "message":"Method 'int
     *                         com.dualcore.teracookie.Automation.benefitEntryFailures()'
     *                         is inaccessible"}
     *
     * and the run died on the first missing-entry scan.
     */
    public static int benefitEntryFailures() {
        return consecutiveEntryFailures;
    }

    /** Clears per-run failure tracking. Called when a run starts. */
    public static void resetBenefitEntryFailures() {
        consecutiveEntryFailures = 0;
    }

    /**
     * Called when a run ends without reaching the daily-done branch, i.e. the
     * "3 rounds in a row produced nothing" path.
     *
     * That path used to just log run_failed and return, which is what left
     * multi-account stuck: an account whose counter still rendered (0/70) never
     * set dailyRewardDone, so onDailyRewardDone never ran. This performs the
     * same switch it would have done, under the same guards, and reports
     * whether a follow-up run was booked.
     */
    public static boolean onRunEndedWithoutRewards(Object service, String progressText,
                                                   int consecutiveFailures) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (stopped(s)) return false;
        try {
            String rawCurrentPre = accountIdFromNodes(s.F());
            String currentPre = rawCurrentPre.isEmpty()
                    ? pref(s, KEY_ACCOUNT_ID, "")
                    : resolveAccountKey(s, rawCurrentPre);
            int countedPre = accountRounds(s, currentPre);
            int claimedPre = countClaimedTiersOnScreen(s);
            boolean progressPre = hasLiveProgressCounterOnScreen(s);
            if (!isMultiAccountEnabled(s)) {
                // Even in single-account mode, finalize a visibly finished (5 Claimed,
                // no live N/M counter) account so bookOwedRounds stops retrying every 45s.
                if (isCompletedByClaimedTiers(countedPre, claimedPre,
                        progressPre, benefitEntryFailures())) {
                    if (countedPre < DAILY_TARGET) {
                        setAccountRounds(s, currentPre, DAILY_TARGET);
                    }
                    markAccountDone(s, currentPre);
                    markDailyRewardComplete(s);
                    android.util.Log.i("TBHelper",
                            "event account_completed_from_claimed_tiers {\"account\":\""
                                    + currentPre + "\",\"counted\":" + DAILY_TARGET
                                    + ",\"claimed\":" + claimedPre + ",\"singleAccount\":true}");
                    try {
                        Intent home = new Intent(s, MainActivity.class);
                        home.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                                | Intent.FLAG_ACTIVITY_CLEAR_TOP
                                | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                        s.startActivity(home);
                        android.util.Log.i("TBHelper", "event daily_complete_return_home {}");
                    } catch (RuntimeException ignored) {
                        // Best effort home return.
                    }
                }
                return false;
            }
            int cycles = cycleCount(s);
            if (cycles >= MAX_CYCLES_PER_DAY) {
                // If the quota was spent entirely on switches that produced no
                // reward, it was never legitimately used - every one of those was a
                // withheld page, so the account was never tested. Reset once and try
                // again rather than sitting on one account for the rest of the day.
                int earned = roundsToday(s);
                if (earned <= 0) {
                    resetCycleCount(s);
                    cycles = 0;
                    android.util.Log.i("TBHelper",
                            "event account_cycle_limit_recovered {\"roundsToday\":"
                                    + earned + "}");
                } else {
                    android.util.Log.i("TBHelper",
                            "event account_cycle_limit {\"cycles\":" + cycles + "}");
                    return false;
                }
            }
            String rawCurrent = accountIdFromNodes(s.F());
            String current = rawCurrent.isEmpty()
                    ? pref(s, KEY_ACCOUNT_ID, "")
                    : resolveAccountKey(s, rawCurrent);
            // Re-read the live counter: the caller passes "" because the value
            // captured before this round's ad is older than what is on screen now.
            String liveProgress = progressText;
            if (liveProgress == null || liveProgress.isEmpty()) {
                liveProgress = progressForToday(s);
            }
            String reason = spentReason(false, liveProgress, 0);
            // Three benefit-entry ATTEMPTS without the page is the user's switch rule:
            // "진행 시도를 3번해보고 안되면 진행불가하고 다음 계정으로 로그인해서 진행해".
            //
            // MEASURED 2026-12-09 12:20:12 on 0.9.334: the run switched correctly but
            // never logged `account_progress_unavailable`, because the page was
            // withheld while the counter read "0/200" and `spentReason` therefore
            // returned "zero_progress", not "not_spent". Zero progress is evidence the
            // POOL is empty, not that the account was tested - the page never opened,
            // so the try counter is the authority here.
            boolean entryUnusable = benefitEntryFailures() >= ENTRY_FAILURE_LIMIT;
            int countedNow = accountRounds(s, current);
            int claimedOnScreen = countClaimedTiersOnScreen(s);
            boolean progressOnScreen = hasLiveProgressCounterOnScreen(s);
            if (isCompletedByClaimedTiers(countedNow, claimedOnScreen,
                    progressOnScreen, benefitEntryFailures())) {
                // Three full rounds failed to enter an ad while all 5 tiers are
                // visibly Claimed (or 199/200 with 3+ claimed) and no live N/M
                // progress counter is present. (TeraBox keeps id/watch clickable
                // on the finished page, so absence of N/M is the true signal.)
                reason = "claimed_tiers";
                entryUnusable = false;
                android.util.Log.i("TBHelper",
                        "event account_completed_from_claimed_tiers {\"account\":\""
                                + current + "\",\"counted\":" + countedNow
                                + ",\"claimed\":" + claimedOnScreen + "}");
            } else if (entryUnusable && countedNow >= DAILY_TARGET && !progressOnScreen) {
                // Already at 200/200 and no live N/M counter after 3 full failed
                // rounds: finalize as daily_reward_done so the account is not retried.
                reason = "daily_reward_done";
                entryUnusable = false;
            }
            if (entryUnusable) {
                // Report the account as "cannot progress now" rather than "spent".
                // The distinction matters because the page is withheld per account
                // while its reward pool is empty (user report, 2026-12-09): the
                // account is retried on a later run, and the done mark is NOT written.
                android.util.Log.i("TBHelper",
                        "event account_progress_unavailable {\"account\":\"" + current
                                + "\",\"entryFailures\":" + benefitEntryFailures()
                                + ",\"reason\":\"benefits page withheld\"}");
                // Show it in the app: the run is not "spent", it is "진행 불가" for
                // this account, and the next account is about to be tried.
                showProgressUnavailable(s);
            }
            if (!shouldSwitchAccountOnEnd(reason, true, cycles, MAX_CYCLES_PER_DAY,
                    allAccountsSpentToday(s), consecutiveFailures,
                    benefitEntryFailures())) {
                android.util.Log.i("TBHelper",
                        "event account_handover_skipped {\"reason\":\"" + reason
                                + "\",\"failures\":" + consecutiveFailures
                                + ",\"entryFailures\":" + benefitEntryFailures()
                                + ",\"cycles\":" + cycles + "}");
                return false;
            }
            android.util.Log.i("TBHelper",
                    "event account_handover {\"reason\":\"" + reason
                            + "\",\"failures\":" + consecutiveFailures
                            + ",\"entryFailures\":" + benefitEntryFailures()
                            + ",\"cycles\":" + cycles + ",\"account\":\""
                            + current + "\"}");
            // Only write this account off for the day when there is evidence it is
            // spent. `reason == "not_spent"` means the opposite: no progress counter,
            // no claimed tiers, no zero counter - i.e. nothing proved it is finished,
            // it just produced three failures in a row.
            //
            // MEASURED 2026-12-08 08:07:40 on the Motorola Edge 30 (0.9.314): the
            // failure budget handed over from accountC, `markAccountDone` wrote the
            // next account off even though nothing had been tried on it, and the
            // Google picker then reported
            //
            //   account_picker_scan {"visibleNodes":34,"emails":3,
            //                        "alreadyUsed":3,"spent":3}
            //   all_accounts_spent {"roundsToday":400}
            //   owed_rounds_not_booked {"owed":99,"completed":199,
            //                           "reason":"allowance spent"}
            //
            // The home screen at that moment read:
            //
            //   acco***tB@example.com   200 / 200
            //   accountA@example.com      0 / 200     <- untouched, 200 rounds left
            //   accountC@example.com   200 / 200     <- current
            //   전체 400 / 600
            //
            // so a full account was written off for the rest of the day and the
            // scheduled retry that would have used it was suppressed. Writing it off
            // is only safe when the account is provably done, so require that.
            // Write this account off for the day only when there is evidence it is
            // finished. The withheld-page case is the opposite: the page never opened,
            // so the account was never tested and it must be retried once its pool
            // refills. `entryUnusable` therefore blocks the write-off even when the
            // counter happens to read 0/200.
            boolean provenSpent = !entryUnusable && !"not_spent".equals(reason)
                    && (claimedOnScreen >= 5 || accountRounds(s, current) >= DAILY_TARGET - 1);
            if (provenSpent) {
                markAccountDone(s, current);
            } else {
                android.util.Log.i("TBHelper",
                        "event account_not_written_off {\"reason\":\"" + reason
                                + "\",\"claimed\":" + claimedOnScreen
                                + ",\"rounds\":" + accountRounds(s, current)
                                + ",\"account\":\"" + current + "\"}");
            }
            recordStageProgress(s, current, progressForToday(s));
            calibrateCountToStages(s, current);
            if (provenSpent && "claimed_tiers".equals(reason)
                    && accountRounds(s, current) < DAILY_TARGET) {
                setAccountRounds(s, current, DAILY_TARGET);
            }
            logSpentSnapshot(s, current);
            return performAccountSwitch(s, cycles, current);
        } catch (RuntimeException e) {
            android.util.Log.i("TBHelper", "event account_handover_failed {}");
            return false;
        }
    }

    /**
     * True when the benefits page shows only claimed tiers, which is how the
     * page looks once the daily reward allowance is used up. Only meaningful
     * when the reward progress counter could not be read.
     *
     * A visible watch entry overrides the tier count. Measured 0.9.300,
     * 2026-12-05 00:41: five "Claimed" tier rows coexisted with the
     * "영상 시청 (93/100)" button, and the helper reported the allowance as spent
     * because it was reading a store page left in TeraBox where the counter is
     * absent. The watch entry is the direct evidence that rounds remain.
     */
    /**
     * Whether the daily allowance is provably used up.
     *
     * A visible watch entry overrides the tier count. Measured 0.9.300,
     * 2026-12-05 00:41: five "Claimed" tier rows coexisted with the
     * "영상 시청 (93/100)" button, and the helper reported the allowance as spent
     * because it was reading a store page left in TeraBox where the counter is
     * absent. The watch entry is the direct evidence that rounds remain.
     *
     * Measured again on 0.9.310, 2026-12-07 04:19:43 - the failure this guard did
     * not stop. The tree was the post-claim screen (progress="" , claimed=5,
     * 77 nodes) read 73 ms after the previous round credited, i.e. while TeraBox
     * was still redrawing the benefits page. `claimed` was 5 and no watch entry
     * had been painted yet, so this returned true, the run ended and the account
     * was handed over with `reason:"not_spent"` although 101 rounds remained.
     *
     * The distinguishing fact is the missing progress counter: a real benefits
     * page always shows N/M. When the page cannot be read at all, this must not
     * claim the allowance is spent - the retry pause handles that case and a
     * genuinely spent page will still be spent when it is read properly.
     *
     * @return true only when a readable page shows claimed tiers and no watch entry
     */
    public static boolean dailyRewardUsedUp(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        int claimed = 0;
        boolean sawWatchEntry = false;
        boolean sawProgressCounter = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            if (isClaimedLabel(node.d) || isClaimedLabel(node.e)) {
                claimed++;
            }
            if (node.c != null && (node.c.contains("watch_process")
                    || node.c.endsWith("/watch")
                    || node.c.endsWith(":id/watch"))) {
                sawWatchEntry = true;
            }
            String label = text(node);
            if (label.contains("\uc601\uc0c1 \uc2dc\uccad")
                    || label.contains("\uc601\uc0c1\uc2dc\uccad")) {
                sawWatchEntry = true;
            }
            if (!sawProgressCounter && PROGRESS.matcher(label).find()) {
                sawProgressCounter = true;
            }
        }
        if (sawWatchEntry) {
            return false;
        }
        // A page with no readable N/M counter is not a benefits page: it is the
        // transient post-claim screen. Refuse to call that "spent".
        if (!sawProgressCounter) {
            return false;
        }
        return claimed >= MIN_CLAIMED_TIERS;
    }

    /**
     * True when an account is provably finished after hiding its counter:
     * three consecutive rounds failed to enter an ad with no active watch entry,
     * AND either all 5 reward tiers are visibly Claimed (even if counted < 199
     * after a mid-day split/reinstall) or counted >= 199 with 3+ Claimed tiers.
     */
    static boolean isCompletedByClaimedTiers(int countedRounds, int claimedTiers,
                                             boolean watchVisible, int entryFailures) {
        if (entryFailures < ENTRY_FAILURE_LIMIT || watchVisible) {
            return false;
        }
        return claimedTiers >= 5
                || (countedRounds >= DAILY_TARGET - 1 && claimedTiers >= MIN_CLAIMED_TIERS);
    }

    private static int countClaimedTiersOnScreen(RewardAccessibilityService s) {
        List<a.A> nodes = s == null ? null : s.F();
        if (nodes == null || nodes.isEmpty()) {
            return 0;
        }
        int claimed = 0;
        for (a.A node : nodes) {
            if (node != null && node.h && "com.dubox.drive".equals(node.a)
                    && (isClaimedLabel(node.d) || isClaimedLabel(node.e))) {
                claimed++;
            }
        }
        return claimed;
    }

    /**
     * True when any visible TeraBox node shows a live stage progress counter (N/M).
     * TeraBox leaves id/watch clickable even after all 5 tiers are Claimed, so the
     * presence of a real N/M counter (not the clickable id/watch) distinguishes an
     * active benefits page from a finished one.
     */
    private static boolean hasLiveProgressCounterOnScreen(RewardAccessibilityService s) {
        List<a.A> nodes = s == null ? null : s.F();
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            String label = text(node);
            if (label.isEmpty() || label.indexOf('/') < 0) {
                continue;
            }
            int[] p = parseProgress(label);
            if (p != null && p[1] > 0 && p[1] < DAILY_TARGET) {
                return true;
            }
        }
        return false;
    }

    /**
     * True when the screen is the Gold Centre's exchange catalogue, which has no
     * rewarded-video entry at all.
     *
     * MEASURED 2026-12-08 on the Motorola Edge 30, TeraBox 3.12.1, on all three
     * accounts including the one at 0 / 200: the avatar -> "Gold 센터" path opens
     * `CommonWebViewActivity` showing 나의 Gold / Gold 수령 / 상품 교환, with
     * "100GB 210", "1일 Premium 135" and the coupon tabs. There is no
     * "영상 시청" / reward_video entry anywhere on it, and the home screen offers no
     * benefits entry either (only 미션 / 공간 분석기 / 기프트카드 / 비밀공간).
     *
     * So on this build the daily-benefits page simply is not provided. The helper
     * cannot make one appear, but it must stop paying 12 scans of ~14 s per
     * attempt (168 s) across three attempts per round to rediscover that on every
     * account. Detecting the catalogue lets the entry loop give up immediately.
     *
     * Anchored on two independent markers so a partial read cannot trigger it.
     */
    public static boolean isGoldExchangeCatalogue(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        boolean sawExchange = false;
        boolean sawGoldAmount = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label.contains("\uc0c1\ud488 \uad50\ud658")) {
                sawExchange = true;
            }
            if (label.contains("\ub098\uc758 Gold") || label.contains("Gold \uc218\ub839")) {
                sawGoldAmount = true;
            }
        }
        return sawExchange && sawGoldAmount;
    }

    /** Clears the once-per-round guard for the Gold-catalogue verdict. */
    public static void resetGoldCatalogueVerdict() {
        goldCatalogueSeenThisRound = false;
    }

    private static boolean goldCatalogueSeenThisRound = false;

    /**
     * Reports once per round that this build offers no benefits page.
     *
     * Kept separate from the detector so the caller can log without re-walking the
     * tree, and so tests can assert the once-per-round behaviour.
     *
     * @return true the first time the catalogue is seen in this round
     */
    public static boolean noteGoldExchangeCatalogueSeen() {
        if (goldCatalogueSeenThisRound) {
            return false;
        }
        goldCatalogueSeenThisRound = true;
        android.util.Log.i("TBHelper",
                "event benefits_page_absent_gold_catalogue {}");
        return true;
    }

    private static boolean isClaimedLabel(String raw) {        if (raw == null) {
            return false;
        }
        String s = raw.trim();
        if (s.isEmpty() || s.length() > 24) {
            return false;
        }
        String lower = s.toLowerCase();
        return lower.equals("claimed")
                || lower.equals("received")
                || s.equals("수령완료")
                || s.equals("수령 완료")
                || s.equals("받기 완료")
                || s.equals("완료");
    }

    /**
     * Rounds a scheduled run should attempt: the rounds still missing to reach
     * the TeraBox daily target, based on the last progress the app recorded.
     * Falls back to 0 when no usable progress is known, so the caller can keep
     * the user's preset.
     */
    /**
     * Rounds a scheduled run should attempt: what is still missing to reach the daily
     * target for the account that is signed in, never more than the user's preset.
     *
     * Counted rounds, not TeraBox's progress string. That string is per stage, not per
     * day - it reads "42/70" and later "32/100" during the same run - so subtracting it
     * from a daily target produced nonsense: an hourly retry taken at "42/70" would
     * have asked for 28 rounds and stopped the day 170 short.
     *
     * @return the round count to use, or 0 to leave the preset alone
     */
    public static int scheduledRounds(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return 0;
            }
            int preset = Math.max(1, Math.min(MAX_ROUNDS, p.getInt("rounds", MAX_ROUNDS)));
            int remaining = DAILY_TARGET - accountRounds(context, rememberedAccount(context));
            if (remaining <= 0) {
                return 0;
            }
            // Never above what the user asked for: a short preset is a deliberate
            // choice, and this should only ever trim a run, never extend one.
            return Math.min(preset, remaining);
        } catch (RuntimeException e) {
            return 0;
        }
    }

    /**
     * Applies {@link #scheduledRounds} to the saved round count used by the
     * next run. Returns the value that will be used, or 0 when the preset is
     * left untouched.
     *
     * Deliberately does NOT write the trimmed value back to "rounds". An earlier
     * version did, which destroyed the user's preset: one scheduled run asking for
     * the remainder (for example 21 of 200) left "rounds" at 21, so every later
     * run - scheduled or manual - only attempted 21 and the home screen no longer
     * showed 200 selected. The run still ends at the right point without the
     * trim, because a spent allowance ends the run early (dailyRewardDone) and
     * books the next account or stops; the loop cap is only the user's own preset.
     */
    public static int applyScheduledRounds(Context context) {
        return scheduledRounds(context);
    }

    // ── retry after a scheduled run found no rewards ──────────────────────

    private static final String PREF_RETRY_COUNT = "schedule_retry_count";
    private static final String PREF_RETRY_DAY = "schedule_retry_day";
    private static final int MAX_RETRIES = 3;
    private static final long RETRY_DELAY_MS = 60L * 60L * 1000L;

    /**
     * Called when a run has just finished.
     *
     * Two jobs. A scheduled run that earned nothing books one more attempt an hour
     * later, for the case where the daily reset has not happened yet. And a run that
     * ended still owing rewards books an immediate follow-up, which is what makes the
     * preset mean "this many rewards" rather than "this many attempts".
     *
     * @param completedRounds rounds completed by the run that just ended
     * @return true when a follow-up or retry was booked
     */
    /**
     * Brings the helper app's MainActivity back to the foreground once a run finishes
     * its configured rounds so the user immediately sees the completion status instead
     * of a motionless TeraBox screen.
     */
    /**
     * Called right after `run_complete` (Configured rounds completed).
     * When running a full daily quota (>= DAILY_TARGET, i.e. 200) with multi-account
     * enabled, hands over to the next account via {@link #onDailyRewardDone}; only
     * returns to MainActivity when no follow-up account switch was booked (e.g. a
     * short test batch like 5/5, single-account mode, or all accounts finished).
     */
    public static void onConfiguredRoundsComplete(
            Object service, int configuredRounds, int completedRounds) {
        if (configuredRounds >= DAILY_TARGET && completedRounds >= DAILY_TARGET) {
            if (onDailyRewardDone(service)) {
                return;
            }
        }
        returnToHelperHome(service);
    }

    public static void returnToHelperHome(Object service) {
        if (!(service instanceof Context)) {
            return;
        }
        Context context = (Context) service;
        try {
            android.content.Intent home = new android.content.Intent(context, MainActivity.class);
            home.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                    | android.content.Intent.FLAG_ACTIVITY_CLEAR_TOP
                    | android.content.Intent.FLAG_ACTIVITY_SINGLE_TOP
                    | android.content.Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
            context.startActivity(home);
            android.util.Log.i("TBHelper", "event run_complete_return_home {}");
        } catch (RuntimeException error) {
            android.util.Log.w("TBHelper", "run_complete_return_failed", error);
        }
    }

    public static boolean onRunFinished(Context context, int completedRounds) {
        if (context instanceof RewardAccessibilityService && stopped((RewardAccessibilityService) context)) {
            android.util.Log.i("TBHelper", "event stopped_run_no_followup {}");
            return false;
        }
        if (dailyGoalsMet(context)) {
            clearRetries(context);
            try {
                android.content.Intent home = new android.content.Intent(context, MainActivity.class);
                home.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                        | android.content.Intent.FLAG_ACTIVITY_CLEAR_TOP
                        | android.content.Intent.FLAG_ACTIVITY_SINGLE_TOP);
                context.startActivity(home);
                android.util.Log.i("TBHelper", "event daily_complete_return_home {}");
            } catch (RuntimeException error) {
                android.util.Log.w("TBHelper", "daily_complete_return_failed", error);
            }
            return false;
        }
        if (completedRounds > 0) clearRetries(context);
        // Owed first, even at zero: a killed run can end with nothing completed
        // while still owing rewards, and the hourly retry is the wrong tool for
        // that (it also requires the daily schedule to be on).
        if (bookOwedRounds(context, completedRounds)) {
            return true;
        }
        // The account cycle already booked its own run into the SAME ONE-SHOT
        // alarm slot (RUN_SLOT_0) with a 90s delay. Falling through to
        // scheduleRetry() here replaced that alarm with a one-hour one, so a
        // freshly switched account sat idle for an hour instead of continuing.
        //
        // Measured 2026-12-03 14:24:48 on the Motorola device: the switch to
        // accountA-storage succeeded and logged account_cycle_run_booked, then this method
        // logged run_daily_reward_done and the pending alarm became
        // `origWhen=2026-12-03 15:24:48` - exactly one hour later. The next
        // account's whole allowance was delayed by an hour.
        if (cycleRunPending(context)) {
            android.util.Log.i("TBHelper",
                    "event retry_skipped_for_cycle_run {}");
            return true;
        }
        // A run that hit its own configured-round count is NOT necessarily done.
        //
        // Measured 2026-12-04 03:25 on the Motorola device a 300-round request was
        // trimmed to 10 by scheduledRounds(), completed 10/10, and logged
        // "Configured rounds completed (10/10)" with 177 of the day's rewards still
        // unclaimed. Because completedRounds > 0 this method returned false and
        // nothing re-booked the remainder.
        //
        // The per-account tally against DAILY_TARGET is the reliable remainder: it
        // is day-scoped and updated on every credited round. Ask for another run
        // when it is still short, regardless of how many rounds this run finished.
        int earned = accountRounds(context, rememberedAccount(context));
        if (earned >= DAILY_TARGET) {
            return false;
        }
        if (!allAccountsSpentToday(context)
                && !allowanceDoneToday(context)) {
            if (bookOwedRounds(context, completedRounds)) {
                return true;
            }
        }
        if (completedRounds > 0) {
            return false;
        }
        return scheduleRetry(context, 0);
    }

    /**
     * Whether an account-cycle run is already booked into the alarm slot.
     *
     * The stored `account_cycle_pending` flag alone is NOT trustworthy. Measured
     * live on 2026-12-04: after a run aborted at 12:05:27 the device sat with an
     * MBridge dialog on screen for 35 minutes, and the only reason nothing
     * re-booked was this flag. Its consumer (`mayStartScheduledRun`) clears it,
     * but that only runs when the alarm fires - and the alarm had been rewritten
     * to the next day at 01:11:
     *
     *   11:25:49 owed_rounds_not_booked {"owed":135,"reason":"account cycle pending"}
     *   11:25:49 retry_skipped_for_cycle_run {}
     *   dumpsys alarm -> RUN_SLOT_0 origWhen=2026-12-05 01:11:00
     *
     * A cycle is booked CYCLE_START_DELAY_MS (90s) ahead, so a genuine pending
     * cycle is seconds old. Anything older than CYCLE_STALE_MS is a leftover and
     * must not block booking.
     */
    private static boolean cycleRunPending(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null || !p.getBoolean(KEY_CYCLE_PENDING, false)) {
                return false;
            }
            long bookedAt = p.getLong(KEY_CYCLE_AT, 0L);
            long age = System.currentTimeMillis() - bookedAt;
            if (bookedAt > 0L && age >= 0L && age > CYCLE_STALE_MS) {
                // Left over from an earlier booking whose alarm never fired.
                p.edit().putBoolean(KEY_CYCLE_PENDING, false)
                        .remove(KEY_CYCLE_AT).apply();
                android.util.Log.i("TBHelper",
                        "event cycle_pending_cleared {\"ageMs\":" + age + "}");
                return false;
            }
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Follow-up runs allowed per reward day, so a bad streak cannot loop all night.
     *
     * Raised from 12: on 11-09 the cap was hit at 5 completed rounds with 294 still
     * owed, and the batch then sat idle until the next scheduled start. A run that
     * earns nothing is already stopped by the consecutive-failure rule, so this cap
     * only guards against a long series of short runs, not against real work. 40
     * leaves room for the restarts a 200-reward day actually needs.
     */
    private static final int MAX_OWED_RUNS_PER_DAY = 40;
    private static final String KEY_OWED_RUNS = "owed_runs_today";
    private static final String KEY_OWED_DAY = "owed_runs_day";
    private static final long OWED_START_DELAY_MS = 45L * 1000L;

    /**
     * Books another run when the one that just ended still owes rewards.
     *
     * The target counts rewards, not attempts. A round that paid nothing - or one cut
     * short because Android reclaimed the helper for memory - used an attempt without
     * earning anything, so the run can finish its loop below target. On 10-01 that cost
     * 9 rounds on one account (nine low-memory kills) plus one genuinely unrewarded
     * round.
     *
     * What is still owed is already tracked: the service writes the remainder after
     * every rewarded round, and a resumed run picks it up. This only has to notice that
     * the remainder is still above zero and start one more run.
     *
     * Not booked when the account has spent its daily allowance - then the shortfall is
     * TeraBox's limit, not something another run can fix.
     *
     * @return true when a follow-up run was booked
     */
    private static boolean bookOwedRounds(Context context, int completedRounds) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return false;
            }
            // The remainder to book is the DAY's shortfall for this account, not the
            // remaining count of the run that just ended.
            //
            // `active_run_remaining` only tracks the current run and reaches 0 when
            // that run completes its own configured count, even if the account has
            // far more of the daily 200 still available. Measured 2026-12-04 03:25:
            // a 300-round request trimmed to 10 by scheduledRounds() finished 10/10,
            // `active_run_remaining` hit 0, and this method declined - so the
            // remaining 177 rewards were never re-booked.
            //
            // accountRounds() is day-scoped and updated on every credited round, so
            // DAILY_TARGET - accountRounds() is the true remainder. Fall back to the
            // stored run counter when the tally is empty, which is the pre-existing
            // behaviour for a first run of the day.
            int earned = accountRounds(context, rememberedAccount(context));
            if (earned >= DAILY_TARGET) {
                return false;
            }
            int owed = DAILY_TARGET - earned;
            if (owed <= 0) {
                return false;
            }
            String day = today();
            // Prior follow-up count for this reward day. A stale day key must read as 0.
            int used = day.equals(p.getString(KEY_OWED_DAY, ""))
                    ? p.getInt(KEY_OWED_RUNS, 0) : 0;
            // The allowance is gone: no further run can earn the remainder today.
            //
            // accountDoneToday() alone is NOT enough. Measured 2026-12-03 on the
            // Motorola device: the single-account run hit TeraBox's daily limit
            // (the progress counter disappeared) and run_daily_reward_done closed
            // the run, but nothing marked the account spent - that only happens on
            // the multi-account handover, which is off here. bookOwedRounds then
            // saw owed=10 with an unmarked account and booked a follow-up 45s
            // later. Every follow-up burned ~70s walking the benefits screen,
            // found no counter, logged run_daily_reward_done with 0 completed, and
            // booked another one: follow-ups 2..26 ran from 13:06 onward with no
            // reward possible.
            //
            // markDailyRewardComplete() runs on exactly the daily-done branch, so
            // its persisted mark is direct evidence the allowance is gone. That is
            // the missing input this decision needed.
            boolean allowanceDone = allowanceDoneToday(context);
            String skip = owedBookingSkipReason(owed,
                    p.getBoolean(KEY_CYCLE_PENDING, false), used,
                    allowanceDone, allAccountsSpentToday(context),
                    accountDoneToday(context, rememberedAccount(context)));
            if (skip != null) {
                if (allowanceDone) {
                    // Record it so later checks in this run and the next run's
                    // dashboard both see the day as finished.
                    markAccountDone(context, rememberedAccount(context));
                }
                android.util.Log.i("TBHelper", "event owed_rounds_not_booked {\"owed\":"
                        + owed + ",\"completed\":" + completedRounds
                        + ",\"reason\":\"" + skip + "\"}");
                return false;
            }
            AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
            PendingIntent pi = a.g.q(context, 0);
            if (am == null || pi == null) {
                return false;
            }
            // Same one-shot flag the account cycle uses, so the receiver accepts this
            // alarm even when the daily schedule is switched off.
            p.edit().putBoolean(KEY_CYCLE_PENDING, true)
                    .putLong(KEY_CYCLE_AT, System.currentTimeMillis())
                    .putString(KEY_OWED_DAY, day)
                    .putInt(KEY_OWED_RUNS, used + 1)
                    .apply();
            setAlarm(am, System.currentTimeMillis() + OWED_START_DELAY_MS, pi);
            android.util.Log.i("TBHelper", "event owed_rounds_booked {\"owed\":" + owed
                    + ",\"completed\":" + completedRounds + ",\"followUp\":" + (used + 1) + "}");
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Whether a follow-up run must NOT be booked, and why.
     *
     * Pure so the 2026-12-03 retry storm stays fixed: on that run the
     * single-account daily limit ended the run while the account was still
     * unmarked, so an "owed &gt; 0" check alone re-booked an empty run every 45s
     * and each one cost ~70s. {@code allowanceDone} is the persisted mark written
     * by {@link #markDailyRewardComplete}, which fires on that exact branch.
     *
     * @param owed           rounds the run still wants
     * @param cyclePending   an account-cycle alarm already owns the next slot
     * @param usedFollowUps  follow-ups already booked today
     * @return a stable reason string, or null when booking is allowed
     */
    static String owedBookingSkipReason(int owed, boolean cyclePending,
                                        int usedFollowUps, boolean allowanceDone,
                                        boolean allAccountsSpent,
                                        boolean accountDone) {
        if (owed <= 0) {
            return "nothing owed";
        }
        if (cyclePending) {
            return "account cycle pending";
        }
        if (allowanceDone || allAccountsSpent || accountDone) {
            return "allowance spent";
        }
        if (usedFollowUps >= MAX_OWED_RUNS_PER_DAY) {
            return "daily follow-up limit";
        }
        return null;
    }

    /**
     * Finds the small store badge some playable ads show in the top-left corner
     * after the canvas is touched (for example a "Google Play" label). The app's
     * own store matcher skips it because the label is only a few pixels tall and
     * is not marked clickable, so this check is deliberately looser: it only
     * requires a visible node in the top-left area whose label looks like a
     * store call to action.
     *
     * @return the node to tap, or null when nothing suitable is on screen
     */
    public static a.A findTopLeftStoreBadge(List<a.A> nodes, int screenWidth, int screenHeight) {
        if (nodes == null || nodes.isEmpty() || screenWidth <= 0 || screenHeight <= 0) {
            return null;
        }
        int maxX = screenWidth * 45 / 100;
        int maxY = screenHeight * 22 / 100;
        a.A best = null;
        for (a.A node : nodes) {
            if (node == null || !node.h || !node.g) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            if (cx <= 0 || cy <= 0 || cx > maxX || cy > maxY) {
                continue;
            }
            if (node.f() <= 0 || node.c() <= 0) {
                continue;
            }
            // Ignore anything covering a large part of the screen: the badge is
            // small, and tapping a full-screen container would hit the game.
            if (node.f() > screenWidth / 2 || node.c() > screenHeight / 5) {
                continue;
            }
            if (!a.m.ak(node.d())) {
                continue;
            }
            if (best == null || node.c() < best.c()) {
                best = node;
            }
        }
        return best;
    }

    // ---- top-left media advance (video page -> X page) ----

    /**
     * Top-right "next page" control on Pangle express-video ads.
     *
     * Measured live on 0.9.304, 2026-12-05 07:20:43, on a Pangle
     * `TTRewardExpressVideoActivity` (43 nodes). The control is three concentric
     * UNLABELLED nodes at the right edge, none marked clickable:
     *
     *     View   [891,151][1033,271]  142x120  centre (962,211)
     *     View   [928,151][1020,243]   92x92   centre (974,197)
     *     Image  [944,181][1005,240]   61x59   centre (974,210)
     *
     * Screenshots 24 s apart show it alternating between a ">>" glyph and a
     * countdown ("8s"), and the page artwork changes after it is tapped: it pages
     * the comic forward. Tapping it does not end the ad, so it cannot cost a
     * reward, but without it the creative sits on one page for the whole budget -
     * which is the "progress is slow" symptom reported from the device.
     *
     * Deliberately narrow, because every filter below is required by measurement:
     * - only while a Pangle reward container is on screen (`tt_video_reward` etc.),
     *   so no other ad family and no ordinary page can match;
     * - only in the right 12% and top 15% of the screen;
     * - unlabelled and with no resource id, which the close X always has;
     * - smaller than the close-control box, so an X is never taken for this.
     *
     * @return the outermost matching node, or null
     */
    public static a.A findTopRightAdvance(List<a.A> nodes,
                                          int screenWidth, int screenHeight) {
        if (nodes == null || nodes.isEmpty() || screenWidth <= 0 || screenHeight <= 0) {
            return null;
        }
        if (!mayCloseNow(lastAdStartMs)) {
            return null;
        }
        if (!hasPangleContainer(nodes)) {
            return null;
        }
        int minX = screenWidth - (screenWidth * 12 / 100);
        int maxY = screenHeight * 15 / 100;
        a.A best = null;
        int bestArea = -1;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String id = node.c == null ? "" : node.c.trim();
            if (!id.isEmpty()) {
                continue;
            }
            if (!text(node).trim().isEmpty()) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            // The measured shapes are 142x120, 92x92 and 61x59 on 1080x2340.
            // Scale the floor with the width and the ceiling with the height:
            // the fixed 55/200 px window rejected the same control on a
            // 720-wide phone and could accept a taller banner on a 1440 one.
            int minSide = Math.max(10, screenWidth * 50 / 1000);
            if (w < minSide || h < minSide
                    || w > screenWidth / 4 || h > screenHeight * 90 / 1000) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            if (cx < minX || cy > maxY || cx <= 0 || cy <= 0) {
                continue;
            }
            int area = w * h;
            // Prefer the outermost (largest) of the concentric nodes: its centre is
            // the centre of the whole control.
            if (area > bestArea) {
                best = node;
                bestArea = area;
            }
        }
        // Diagnostic while the control is new: record what the scan saw when it
        // finds nothing but a Pangle creative is on screen, so a rejection reason
        // is visible instead of guessed.
        if (best == null && pangleDiagnosticDue()) {
            int candidates = 0;
            StringBuilder seen = new StringBuilder();
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                int w = node.k - node.i;
                int h = node.l - node.j;
                int cx = node.a();
                int cy = node.b();
                if (cx < minX || cy > maxY || w < 20 || h < 20) {
                    continue;
                }
                candidates++;
                if (seen.length() < 220) {
                    seen.append(seen.length() == 0 ? "" : ";")
                            .append(w).append("x").append(h)
                            .append("@").append(cx).append(",").append(cy)
                            .append(" id=").append(node.c == null ? "" : node.c);
                }
            }
            android.util.Log.i("TBHelper",
                    "event advance_scan_miss {\"topRight\":" + candidates
                            + ",\"gate\":" + mayCloseNow(lastAdStartMs)
                            + ",\"budget\":" + advancePageBudgetLeft()
                            + ",\"nodes\":\"" + seen + "\"}");
        }
        return best;
    }

    private static long lastAdvanceDiagnosticAt = 0L;

    /** One diagnostic line per 5 s so a miss is visible without flooding. */
    private static boolean pangleDiagnosticDue() {
        long now = System.currentTimeMillis();
        if (now - lastAdvanceDiagnosticAt < 5000L) {
            return false;
        }
        lastAdvanceDiagnosticAt = now;
        return true;
    }

    /** Advance taps allowed per round; the creative pages, so allow a few. */
    private static final int MAX_ADVANCE_PAGE_TAPS_PER_ROUND = 6;

    private static int advancePageTaps = 0;

    /** Records one top-right advance tap. */
    public static void noteAdvancePageTap() {
        if (advancePageTaps < 1000) {
            advancePageTaps++;
        }
    }

    public static boolean advancePageBudgetLeft() {
        return advancePageTaps < MAX_ADVANCE_PAGE_TAPS_PER_ROUND;
    }

    /** Clears the advance-page budget. Call once per round. */
    public static void resetAdvancePageTracking() {
        advancePageTaps = 0;
    }

    /**
     * Taps the top-right advance control when it is present and the budget allows.
     *
     * Called from the watch loop so the creative pages forward during the watch,
     * instead of sitting on one page until the round budget expires. Safe to call
     * on every scan: the predicate is narrow and the budget caps the taps.
     *
     * @return true when a tap was dispatched
     */
    public static boolean tryTapTopRightAdvance(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (!advancePageBudgetLeft()) {
            return false;
        }
        try {
            List<a.A> nodes = s.F();
            a.A target = findTopRightAdvance(nodes, deviceScreenWidth(s),
                    deviceScreenHeight(s));
            if (target == null) {
                return false;
            }
            int x = target.a();
            int y = target.b();
            if (x <= 0 || y <= 0) {
                return false;
            }
            boolean tapped = s.m(x, y, "com.dubox.drive");
            if (tapped) {
                noteAdvancePageTap();
            }
            android.util.Log.i("TBHelper",
                    "event ad_advance_page_tapped {\"centerX\":" + x
                            + ",\"centerY\":" + y
                            + ",\"taps\":" + advancePageTaps
                            + ",\"watchedMs\":" + currentAdElapsedMs()
                            + ",\"dispatchAccepted\":" + tapped + "}");
            return tapped;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Media-advance taps allowed per round. One: the control either moves the ad on or it does not. */
    private static final int MAX_MEDIA_ADVANCE_TAPS_PER_ROUND = 1;

    private static int mediaAdvanceTaps = 0;

    /** Clears the media-advance tap budget. Call once at the start of every round. */
    public static void resetMediaAdvanceTracking() {
        mediaAdvanceTaps = 0;
    }

    /**
     * Finds the small top-left media control some video ads show on their first
     * page (for example a play/pause disc in the corner). Tapping it moves the ad
     * to its next page, where the close X appears - observed on a book-rental video
     * creative whose round otherwise ran the full budget before completing.
     *
     * Strictly a transition, tried only after the close-X scan and every other
     * advance path found nothing: the caller runs it inside the post-gate endcard
     * chain, so the 33s reward gate has already passed, and the tap budget is one
     * per round. Controls owned by other paths are refused here - close/skip ids
     * (the close scan runs first), store labels (the badge path owns them), and
     * TeraBox's own chrome such as its title-bar back button.
     *
     * @return the node to tap, or null when nothing suitable is on screen
     */
    public static a.A findTopLeftMediaAdvance(List<a.A> nodes, int screenWidth, int screenHeight) {
        if (nodes == null || nodes.isEmpty() || screenWidth <= 0 || screenHeight <= 0) {
            return null;
        }
        if (mediaAdvanceTaps >= MAX_MEDIA_ADVANCE_TAPS_PER_ROUND) {
            return null;
        }
        // Only as a last resort, and only after the reward has had its watch time.
        // On 11-09 round 7 tapped >| at 38s, the store opened, the ad was killed and
        // the round closed with no payment. The tap is worth trying when nothing else
        // can close the ad, but it must never pre-empt the X or the reward.
        if (!mayCloseNow(lastAdStartMs)) {
            return null;
        }
        // The observed >| control sits at roughly x=7-8%, y=8.25% of the screen.
        // A broad 15% top-left scan also matched larger containers and badges: in a
        // 164-round batch, taps at (84,172), (84,84) and (108,296) immediately
        // opened the store and turned 13 rounds into 70-80s closes, while the real
        // >| at (87,193) still closed at 38-40s. Keep the narrow control band and
        // reject any candidate whose bounds contain a store CTA label.
        int minX = screenWidth * 5 / 100;
        int maxX = screenWidth * 11 / 100;
        int minY = screenHeight * 77 / 1000;
        int maxY = screenHeight * 9 / 100;
        a.A best = null;
        int bestArea = 0;
        for (a.A node : nodes) {
            // Visibility and enabled state are required; clickability is not.
            // The observed >| control may or may not expose itself as clickable,
            // and a tap on a non-clickable candidate is simply rejected by the
            // dispatcher without changing state - the per-round cap of one bounds
            // the cost. Whether the tap landed on a clickable node is recorded in
            // the event for later tuning.
            if (node == null || !node.h || !node.g) {
                continue;
            }
            int width = node.k - node.i;
            int height = node.l - node.j;
            // Too small to aim at reliably, or too large to be a corner control.
            if (width <= 8 || height <= 8) {
                continue;
            }
            if (width > 60 || height > 60) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            if (cx <= 0 || cy <= 0 || cx < minX || cx > maxX || cy < minY || cy > maxY) {
                continue;
            }
            // Close and skip controls belong to the close scan, which runs first.
            String tail = node.e() != null ? node.e().toLowerCase() : "";
            if (tail.contains("close") || tail.contains("skip") || tail.contains("dismiss")
                    || tail.contains("exit") || tail.contains("left_button")) {
                continue;
            }
            // Store badges belong to the badge path. A store label may sit inside
            // a larger container rather than on the tapped node itself, so inspect
            // every visible store label's center against this candidate.
            if (a.m.ak(node.d()) || containsStoreLabel(nodes, node)) {
                continue;
            }
            int area = width * height;
            if (best == null || area < bestArea) {
                best = node;
                bestArea = area;
            }
        }
        if (best != null) {
            mediaAdvanceTaps++;
        }
        return best;
    }

    /** True when a store CTA label sits inside the candidate's bounds. */
    private static boolean containsStoreLabel(List<a.A> nodes, a.A candidate) {
        for (a.A other : nodes) {
            if (other == null || other == candidate || !other.h) {
                continue;
            }
            String label = text(other);
            if (!a.m.ak(label)) {
                continue;
            }
            int cx = other.a();
            int cy = other.b();
            if (cx >= candidate.i && cx <= candidate.k
                    && cy >= candidate.j && cy <= candidate.l) {
                return true;
            }
        }
        return false;
    }

    // ---- stalled playable-ad recovery ----

    /**
     * How long the layout must hold still before it counts as stalled.
     *
     * This is a duration, not a repeat count, on purpose. An earlier version
     * counted identical scans, which silently tightened when the watch-loop poll
     * was shortened from 2000ms to 1200ms: three repeats went from ~11s of real
     * time down to ~4s, moving the trigger close to the range where a normal ad
     * might briefly hold still. Measuring elapsed time keeps the threshold fixed
     * no matter how fast the loop polls.
     *
     * Normal ads never held still across even two consecutive scans in the batch
     * logs (31 rounds, all maxRepeat=1, scans about 3.6s apart), so 10s leaves a
     * wide margin.
     */
    private static final long STALL_HOLD_MS = 10000L;
    private static final int MAX_STALL_TAPS_PER_ROUND = 4;

    private static String stallSignature = "";
    private static long stallSince = 0L;
    private static int stallTaps = 0;

    /** Clears the stall tracker. Call once at the start of every round. */
    public static void resetStallTracking() {
        stallSignature = "";
        stallSince = 0L;
        stallTaps = 0;
    }

    /**
     * Clears per-ad pattern markers. Called with the other per-round resets so a
     * Pangle/landing-page sighting in one round cannot inflate the next round's
     * budget - the extension only ever applies to the ad that is on screen now.
     */
    public static void resetAdPatternTracking() {
        pangleAdSeenAt = 0L;
        vungleAdSeenAt = 0L;
        vungleCloseSeenAt = 0L;
        countdownSeenAt = 0L;
        mbridgePlayableSkipSeenThisAd = false;
        // Distinct runs can reuse the same round/attempt pair (e.g. 1/1).
        // Reset the snapshot tracker too or it may reuse the previous
        // creative's SDK family, visible-X age and changed-state flags.
        AdPatternTrace.resetForNewAd();
        AdCloseController.resetVungleCloseAttempts();
    }

    /**
     * Some playable ads stop responding with a small control left in the top-left
     * corner. The node tree then repeats byte for byte while the helper only
     * rescans, so the round burns its whole 2 minute budget for nothing. Batch
     * logs show the same three nodes (a 66x66 view plus an 18x18 image at 22,103)
     * repeating 28 times across 117 seconds without a single tap: the stage probe
     * rejects them as a control and they are not marked clickable, so no existing
     * path touches them.
     *
     * This returns that control once the layout has held still for
     * {@link #STALL_HOLD_MS} so the caller can tap it by coordinate and let the ad
     * move on. Tapping is capped per round and the hold must build up again
     * between taps, so a frozen ad is nudged a few times rather than hammered.
     *
     * @return the node to tap, or null while the screen is still changing
     */
    /**
     * True when the active tree is a Pangle/MBridge reward video.
     *
     * Pangle renders its close X as unlabeled, non-clickable views at the top
     * right. The normal close scan skips them, while the stalled-control path
     * only finds the mute button at the top left and taps that forever. The
     * caller uses this to tap the observed top-right X coordinate instead.
     */
    private static long pangleAdSeenAt = 0L;
    private static volatile long vungleAdSeenAt = 0L;
    private static volatile long vungleCloseSeenAt = 0L;

    /** Mark only a structurally identified Vungle end card (never the ad's CTA). */
    public static void markVungleAdSeen() {
        vungleAdSeenAt = System.currentTimeMillis();
    }

    /** This marker is cleared for every ad, so one ad cannot extend the next. */
    public static boolean isVungleAdRecent() {
        long at = vungleAdSeenAt;
        return at != 0L && System.currentTimeMillis() - at < 180000L;
    }

    /** Only a real accessible Vungle X earns a longer watch/deadline budget. */
    public static void markVungleCloseSeen() {
        vungleCloseSeenAt = System.currentTimeMillis();
    }

    public static boolean isVungleCloseRecent() {
        long at = vungleCloseSeenAt;
        return at != 0L && System.currentTimeMillis() - at < 180000L;
    }

    public static void markPangleAdSeen() {
        pangleAdSeenAt = System.currentTimeMillis();
    }

    public static boolean isPangleAdRecent() {
        return pangleAdSeenAt != 0L
                && System.currentTimeMillis() - pangleAdSeenAt < 300000L;
    }

    public static a.A findTopRightClose(List<a.A> nodes, int w, int h) {
        if (nodes == null || w <= 0 || h <= 0) {
            return null;
        }
        // Prefer the exact Pangle close container. Its clickable wrapper is
        // tt_video_ad_close_layout ([933,145]-[1012,224] => centre 972,184 on this
        // device) while the child ImageView sits ~42px lower (956,207-1009,263).
        // Tapping the child lands at (982,235), just outside the real hit area -
        // exactly the "presses empty space, then presses X again" report.
        a.A exact = findPangleCloseNode(nodes);
        if (exact != null) {
            return exact;
        }
        a.A best = null;
        int bestArea = Integer.MAX_VALUE;
        int minX = w * 75 / 100;
        int maxY = h * 25 / 100;
        for (a.A n : nodes) {
            if (n == null || !n.h) {
                continue;
            }
            int cx = (n.i + n.k) / 2;
            int cy = (n.j + n.l) / 2;
            int nw = n.k - n.i;
            int nh = n.l - n.j;
            // Measured close boxes are 40-100 px on 1080 wide. A fixed 40 px
            // floor rejected the same control on a 720-wide phone, where it
            // scales to ~29 px.
            int minSide = Math.max(10, w * 35 / 1000);
            if (cx < minX || cy > maxY || nw < minSide || nh < minSide
                    || nw > w / 2 || nh > h / 5) {
                continue;
            }
            int area = nw * nh;
            if (area < bestArea) {
                best = n;
                bestArea = area;
            }
        }
        return best;
    }

    public static boolean hasPangleContainer(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || node.c == null) {
                continue;
            }
            if (node.c.contains("tt_video_reward_container")
                    || node.c.contains("tt_full_reward_video_loading")
                    || node.c.contains("tt_video_ad_close_layout")) {
                // Keep the marker fresh for as long as the creative is on screen:
                // roundDeadlineMs uses it to grant the longer Pangle budget, and
                // these ads can hold a countdown for minutes before the X appears.
                markPangleAdSeen();
                return true;
            }
        }
        return false;
    }

    /**
     * Leaves TeraBox sub-pages the helper must never sit on.
     *
     * Tapping the treasure chest can land on "비밀공간" (SafeBox) or another promo
     * page instead of the benefits panel - observed on 11-09, where the run then
     * scanned a SafeBox intro screen for the rest of the round. These pages are
     * recognised by their activity or title and backed out of immediately, so a
     * mis-tap costs a second instead of the round.
     *
     * @return true when a wrong page was found and left
     */
    public static boolean escapeWrongTeraPage(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        // Once per round: the caller loops, and an unrecoverable page would
        // otherwise relaunch TeraBox forever.
        if (wrongPageEscaped) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            String cls = s.n == null ? "" : s.n;
            boolean safeBox = cls.contains("SafeBox") || cls.contains("safebox");
            if (!safeBox) {
                List<a.A> nodes = s.F();
                if (nodes != null) {
                    for (a.A node : nodes) {
                        String label = text(node);
                        if (label.equals("비밀공간") || label.equals("SafeBox")
                                || label.equals("코퍼 열기")) {
                            safeBox = true;
                            break;
                        }
                    }
                }
            }
            if (!safeBox) {
                return false;
            }
            wrongPageEscaped = true;
            android.util.Log.i("TBHelper", "event wrong_page_escaped {\"class\":\""
                    + cls + "\"}");
            // The SafeBox intro screen only offers its own back arrow, so use the
            // system Back and then make sure TeraBox's home is what remains.
            s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            Thread.sleep(1200L);
            s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            Thread.sleep(1200L);
            launchHostCleanTask(s);
            Thread.sleep(2000L);
            return true;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Resets TeraBox when the benefit scan keeps meeting the same stuck screen.
     *
     * Guards against ending a batch on a screen nothing in the helper can dismiss:
     * the same tree three times is enough evidence, and one task reset costs far
     * less than losing the remaining rounds.
     */
    public static void resetHostIfStuck(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            if (!isStuckOnSameScreen(s)) {
                return;
            }
            resetStuckScreen();
            // A premature shortcut that led to a stuck benefits page must not
            // trigger another early shortcut during the same round/attempt.
            giftCardFallbackCooldown = true;
            android.util.Log.i("TBHelper", "event stuck_screen_reset_host {}");
            // Prefer clean-task relaunch first (zero Settings UI dependency);
            // escalate to Settings force-stop only if clean task did not recover.
            if (!resetHostTask(s)) {
                forceStopHost(s);
            }
            Thread.sleep(2500L);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort
        }
    }

    /** Per-round guard so a wrong-page escape happens at most once. */
    private static boolean wrongPageEscaped = false;
    private static boolean giftCardFallbackCooldown = false;

    /** Clears the wrong-page guard. Call with the other per-round resets. */
    public static void resetWrongPageGuard() {
        wrongPageEscaped = false;
        giftCardFallbackCooldown = false;
    }

    /**
     * Waits for the home-screen treasure chest/bonus bag and taps its center.
     *
     * The node is not clickable (clickable=false), so the normal resource click
     * path skipped it. The chest also appears a few seconds after the home tab
     * is shown, so a single scan misses it and the worker wanders into the gift
     * card web page instead.
     */
    public static boolean tapBonusBag(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        long started = System.currentTimeMillis();
        long deadline = started + 12000L;
        int safeFallbackSnapshots = 0;
        while (System.currentTimeMillis() < deadline) {
            List<a.A> nodes = s.F();
            lastBonusBagNodes = nodes;
            // A HOME-only chest cannot be found on a fully confirmed reward
            // panel or the Gold Centre check-in page. The old search wasted
            // the entire twelve seconds on these pages before the existing
            // normal reward/Gold Centre flow could process them.
            if (ScreenClassifier.skipHomeBonusBagSearch(nodes)) {
                android.util.Log.i("TBHelper", "event bonus_bag_search_shortcut {\"reason\":\"known_non_home_panel\",\"elapsedMs\":"
                        + (System.currentTimeMillis() - started) + "}");
                return false;
            }
            // A home-only chest cannot appear on these pages either, and after
            // a host restart the worker used to sit here for the full twelve
            // seconds (measured 15.5s twice per recovery on 2026-11-25). Early
            // exit taps nothing and skips no payout check: the caller falls
            // back to the gift-card entry and verifies it independently.
            String stopReason = ScreenClassifier.bonusBagStopReason(
                    nodes, isHostLoadingDialog(nodes));
            if (stopReason != null) {
                android.util.Log.i("TBHelper", "event bonus_bag_search_shortcut {\"reason\":\""
                        + stopReason + "\",\"elapsedMs\":"
                        + (System.currentTimeMillis() - started) + "}");
                return false;
            }
            if (nodes != null) {
                for (a.A node : nodes) {
                    if (node == null || !node.h || node.c == null) {
                        continue;
                    }
                    if (!node.c.contains("bonus_bag")
                            && !node.c.contains("treasure_chest")) {
                        continue;
                    }
                    int x = node.a();
                    int y = node.b();
                    if (x <= 0 || y <= 0) {
                        continue;
                    }
                    // MEASURED 2026-12-09 on a 1080x2340 Samsung:
                    //   bonus_bag bounds=[798,1361][1080,1699]  <- the whole chest
                    //   close     bounds=[1015,1445][1054,1484] <- the X inside it
                    // The node spans the chest, so its centre IS the chest centre.
                    // The old up-left offset (1.2x wide, 2.6x tall) moved the tap to
                    // (601,797) - far outside the chest - so the panel never opened
                    // and the loop retapped a no-op point. Tap the centre, and only
                    // step away from it when a close X sits near that centre.
                    int side = Math.max(1, Math.min(node.k - node.i, node.l - node.j));
                    int tx = x;
                    int ty = y;
                    if (closeSitsNear(nodes, x, y, side)) {
                        tx = x - side / 4;
                        ty = y + side / 6;
                    }
                    if (tx <= 0 || ty <= 0) {
                        tx = x;
                        ty = y;
                    }
                    if (s.m(tx, ty, "com.dubox.drive")) {
                        android.util.Log.i("TBHelper",
                                "event bonus_bag_tapped {\"resourceId\":\"" + node.c
                                        + "\",\"x\":" + tx + ",\"y\":" + ty + "}");
                        try {
                            Thread.sleep(2500L);
                        } catch (InterruptedException e) {
                            Thread.currentThread().interrupt();
                        }
                        return true;
                    }
                }
            }
            // The worker already knows how to enter the Gold Centre by the
            // exact gift-card link and verify the resulting benefits screen.
            // The experimental two-second shortcut caused repeated WebView
            // resets on the switched account. Give the home page eight seconds
            // to settle; a verified alternative can still save four seconds.
            // After an actual stuck-screen reset, disable the shortcut for
            // the current round and use the original full twelve-second path.
            boolean fallbackVisible = !giftCardFallbackCooldown
                    && ScreenClassifier.safeGiftCardFallbackVisible(nodes);
            if (fallbackVisible) {
                safeFallbackSnapshots++;
                if (ScreenClassifier.giftCardFallbackReady(
                        System.currentTimeMillis() - started, safeFallbackSnapshots,
                        fallbackVisible, giftCardFallbackCooldown)) {
                    android.util.Log.i("TBHelper",
                            "event bonus_bag_alternative_ready {\"elapsedMs\":"
                                    + (System.currentTimeMillis() - started) + "}");
                    return false;
                }
            } else {
                safeFallbackSnapshots = 0;
            }
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
        }
        // The timeout used to be a dead end: no record of what was on screen,
        // so the 2026-11-25 12.4s loss could not be explained from the log.
        // One compact shape line makes the next occurrence diagnosable.
        if (lastBonusBagNodes != null) {
            android.util.Log.i("TBHelper", "event bonus_bag_search_timeout {\"elapsedMs\":"
                    + (System.currentTimeMillis() - started)
                    + ",\"shape\":\"" + bonusBagShape(lastBonusBagNodes) + "\"}");
        } else {
            android.util.Log.i("TBHelper", "event bonus_bag_search_timeout {\"elapsedMs\":"
                    + (System.currentTimeMillis() - started) + ",\"shape\":\"no_nodes\"}");
        }
        return false;
    }

    /**
     * Enters the rewarded-video panel only through the home Gift-card shortcut.
     *
     * User request, 2026-12-10:
     *
     *     영상시청 진입을 보석상자 말고 기프트카드 -> 영상시청으로만 해
     *
     * The home shortcut labelled 기프트카드 opens the same daily-benefit page
     * whose clickable row is id=watch ("영상 시청 (N/100)"). The bonus-bag /
     * treasure-chest path is deliberately not used here.
     *
     * Returns true only when the watch row tap was dispatched.
     */
    public static boolean openBenefitFromGiftCard(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        rememberService(s);
        long started = System.currentTimeMillis();
        // A cold gift-card page can take a few seconds to expose its banner.
        // 10 s was measured to be enough; a longer wait only delayed recovery
        // when TeraBox was stuck on its own Loading dialog after an ad.
        long deadline = started + 10000L;
        boolean giftTapped = false;
        long giftTappedAt = 0L;
        int screenW = deviceScreenWidth(s);
        int screenH = deviceScreenHeight(s);
        boolean relaunchedFromLauncher = false;
        boolean relaunchedFromLoading = false;
        long loadingSince = 0L;
        while (System.currentTimeMillis() < deadline) {
            if (stopped(s)) {
                return false;
            }
            String fgPkg = s.o == null ? "" : s.o;
            if (!relaunchedFromLauncher && isHomeLauncherPackage(fgPkg)) {
                relaunchedFromLauncher = true;
                boolean relaunched = launchHostCleanTask(s);
                android.util.Log.i("TBHelper",
                        "event gift_card_relaunched_from_launcher {\"foreground\":\""
                                + fgPkg + "\",\"relaunched\":" + relaunched + "}");
                sleepBriefly(1200L);
                continue;
            }
            String winCls = s.n == null ? "" : s.n;
            if (winCls.contains("widget.dialog.Loading")) {
                if (loadingSince == 0L) {
                    loadingSince = System.currentTimeMillis();
                } else if (!relaunchedFromLoading
                        && System.currentTimeMillis() - loadingSince >= 6000L) {
                    relaunchedFromLoading = true;
                    boolean relaunched = launchHostCleanTask(s);
                    android.util.Log.i("TBHelper",
                            "event gift_card_relaunched_from_loading {\"relaunched\":"
                                    + relaunched + "}");
                    loadingSince = 0L;
                    deadline = Math.max(deadline, System.currentTimeMillis() + 8000L);
                    sleepBriefly(1500L);
                    continue;
                }
            } else {
                loadingSince = 0L;
            }
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                sleepBriefly(500L);
                continue;
            }
            if (isActiveAdScreenForGiftCard(s, nodes)) {
                if (giftTapped) {
                    // Tapping the gift-card tab often triggers a 5s Vungle/AppLovin
                    // interstitial before showing the Gold centre. Dismiss it inline
                    // instead of aborting and burning attempts 1..3 in 6 seconds.
                    boolean dismissed = dismissGiftCardInterstitial(s);
                    android.util.Log.i("TBHelper",
                            "event gift_card_interstitial_handled {\"window\":\""
                                    + (s.n == null ? "" : s.n)
                                    + "\",\"dismissed\":" + dismissed + "}");
                    if (dismissed) {
                        // Extend deadline so the Gold centre has time to render after close.
                        deadline = Math.max(deadline, System.currentTimeMillis() + 8000L);
                        giftTappedAt = System.currentTimeMillis();
                        continue;
                    }
                }
                android.util.Log.i("TBHelper",
                        "event gift_card_skipped_active_ad {\"window\":\""
                                + (s.n == null ? "" : s.n) + "\"}");
                return false;
            }
            if (dismissAttendanceRewardPopup(s, nodes, screenW)) {
                continue;
            }
            if (dismissEventImagePopup(s, nodes)) {
                continue;
            }
            if (!giftTapped) {
                a.A gift = null;
                for (a.A node : nodes) {
                    if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                        continue;
                    }
                    String label = text(node).trim();
                    if (label.equals("기프트카드") || label.equalsIgnoreCase("gift card")) {
                        int gx = node.a();
                        int gy = node.b();
                        // The home quick-link sits at the lower-left, just above
                        // the tab bar. The other 기프트카드 label is a banner row
                        // on the right that opens a CommonWebView gift-card page
                        // with no watch entry (measured 2026-12-10 19:21:
                        // giftTapped=true then CommonWebViewActivity timeout).
                        if (gx > 0 && gx < screenW * 40 / 100
                                && gy > screenH * 65 / 100) {
                            gift = node;
                            break;
                        }
                    }
                }
                int x = gift == null ? 0 : gift.a();
                int y = gift == null ? 0 : gift.b();
                if (x <= 0 || y <= 0) {
                    // No home quick link in this tree. The worker also calls
                    // this method from the benefit page itself (right after a
                    // reward settles), so do NOT keep waiting for home: fall
                    // through and tap an already-visible id=watch below. That
                    // turns the old 10 s timeout into one immediate tap.
                    // Never blind-tap a bottom coordinate: y=768 permille is
                    // 1797 on a 3-button phone, ~135 px lower under gesture
                    // navigation, and the node bounds already carry the right
                    // position.
                } else {
                    boolean ok = tapNodeOrBlind(s, gift);
                    android.util.Log.i("TBHelper",
                            "event gift_card_entry_tapped {\"centerX\":" + x
                                    + ",\"centerY\":" + y
                                    + ",\"dispatchAccepted\":" + ok + "}");
                    if (!ok) {
                        return false;
                    }
                    giftTapped = true;
                    giftTappedAt = System.currentTimeMillis();
                    // Poll up to 3s for the gift-card WebView fragment to expose
                    // id=watch or the "영상 시청" caption, returning immediately once
                    // ready instead of always sleeping a full 3s.
                    long waitEnd = System.currentTimeMillis() + 3000L;
                    while (System.currentTimeMillis() < waitEnd) {
                        sleepBriefly(250L);
                        List<a.A> readyNodes = s.F();
                        if (readyNodes == null) {
                            continue;
                        }
                        boolean ready = false;
                        for (a.A rn : readyNodes) {
                            if (rn == null || !rn.h || !"com.dubox.drive".equals(rn.a)) {
                                continue;
                            }
                            String rid = rn.c == null ? "" : rn.c;
                            String rl = text(rn).trim();
                            if (rid.endsWith("/watch") || rid.endsWith(":id/watch")
                                    || rid.contains("watch_process")
                                    || rl.equals("\uc601\uc0c1 \uc2dc\uccad")
                                    || rl.startsWith("\uc601\uc0c1 \uc2dc\uccad")) {
                                ready = true;
                                break;
                            }
                        }
                        if (ready) {
                            break;
                        }
                    }
                    continue;
                }
            }
            // The gift-card page has two observed layouts:
            //   - a daily-benefit dialog with id=watch at the bottom;
            //   - a banner whose leftmost coin sits just above a small
            //     "영상 시청" caption.
            // Scan for BOTH before tapping anything. The old code tapped the
            // banner position first and returned true, so on the dialog layout
            // it hit a "Claimed" row and the round timed out without an ad
            // (measured 2026-12-10 23:53:40).
            a.A caption = null;
            a.A watchById = null;
            a.A watchLabel = null;
            a.A bonusBag = null;
            boolean onGoldCentreTab = false;
            // The gift-card quick link opens the Gold centre tab. That page
            // keeps the home tab bar (llTabHome/mainTabView), so those ids are
            // NOT a reason to skip its banner coin: measured 2026-12-11 00:13,
            // the Gold centre page carries the exact "영상 시청" caption at
            // [95,1014][213,1057] and the coin at [101,913][205,1017] while
            // llTabHome is still present.
            for (a.A node : nodes) {
                if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                    continue;
                }
                String id = node.c == null ? "" : node.c;
                String label = text(node).trim();
                String lower = label.toLowerCase(java.util.Locale.ROOT);
                if (id.endsWith("/bonus_bag") || id.endsWith(":id/bonus_bag")) {
                    if (bonusBag == null && node.a() > 0 && node.b() > 0) {
                        bonusBag = node;
                    }
                }
                if (label.equals("Gold 센터")
                        || label.equals("기간한정 혜택")
                        || label.contains("연속 출석체크")) {
                    onGoldCentreTab = true;
                }
                boolean exactWatch = label.equals("영상 시청")
                        || lower.equals("watch video");
                boolean namedWatch = exactWatch || label.startsWith("영상 시청")
                        || lower.startsWith("watch video");
                if (id.endsWith("/watch") || id.endsWith(":id/watch")
                        || id.contains("watch_process")) {
                    if (watchById == null) watchById = node;
                } else if (namedWatch && watchLabel == null) {
                    watchLabel = node;
                }
                // The banner caption sits in the middle band. A page header at
                // the very top and a bottom tab label are not the coin anchor.
                if (exactWatch && node.b() >= screenH * 20 / 100
                        && node.b() <= screenH * 70 / 100) {
                    if (caption == null || node.b() < caption.b()) {
                        caption = node;
                    }
                }
            }
            // The resource id is the strongest signal that the daily-benefit
            // dialog is ALREADY open. Do NOT tap id/watch here: clicking watch
            // during OPENING_BENEFITS/RETURNING_TO_TERABOX launches an ad outside
            // WATCHING_AD, causing ad_encountered_while_opening and round_failed.
            // Return true so the worker reads progress_before and starts the ad
            // through STARTING_AD -> WATCHING_AD properly.
            if (watchById != null) {
                if (needsDailyBenefitScroll(nodes, screenH, dp(s, 28))) {
                    scrollDailyBenefitDown(s, screenW, screenH);
                }
                int x = watchById.a();
                int y = watchById.b();
                android.util.Log.i("TBHelper",
                        "event gift_card_watch_ready {\"centerX\":" + x
                                + ",\"centerY\":" + y
                                + ",\"resourceId\":\""
                                + (watchById.c == null ? "" : watchById.c) + "\"}");
                return true;
            }
            if (needsDailyBenefitScroll(nodes, screenH, dp(s, 28))) {
                scrollDailyBenefitDown(s, screenW, screenH);
                continue;
            }
            if (caption != null && (giftTapped || onGoldCentreTab)) {
                // Measured on 1080x2340: caption centre (150,1035), leftmost
                // coin (155,967). The 68 px offset follows the web page's
                // width, not the phone's aspect ratio; the old height-based
                // percentage moved 174 px off on a 16:9 1080-wide phone.
                int x = caption.a();
                int y = Math.max(1, caption.b() - screenW * 63 / 1000);
                boolean ok = s.tapBlind(x, y);
                android.util.Log.i("TBHelper",
                        "event gift_card_leftmost_coin_tapped {\"centerX\":" + x
                                + ",\"centerY\":" + y
                                + ",\"anchoredToCaption\":true"
                                + ",\"dispatchAccepted\":" + ok + "}");
                if (ok) {
                    // The coin starts the ad immediately on this layout.
                    sleepBriefly(1500L);
                    return true;
                }
            }
            if (watchLabel != null && (giftTapped || onGoldCentreTab)) {
                // A label-only watch entry: prefer native node click, then centre tap.
                int x = watchLabel.a();
                int y = watchLabel.b();
                boolean ok = tapNodeOrBlind(s, watchLabel);
                android.util.Log.i("TBHelper",
                        "event gift_card_watch_label_tapped {\"centerX\":" + x
                                + ",\"centerY\":" + y
                                + ",\"dispatchAccepted\":" + ok + "}");
                return ok;
            }
            if ((giftTapped || onGoldCentreTab) && bonusBag != null
                    && System.currentTimeMillis() - (giftTapped ? giftTappedAt : started) >= 2000L) {
                // On new accounts (day 1), the Gold centre banner has no "영상 시청" coin,
                // only the floating treasure chest (id/bonus_bag) on the right.
                int side = Math.max(1, Math.min(bonusBag.k - bonusBag.i, bonusBag.l - bonusBag.j));
                int bx = bonusBag.a();
                int by = bonusBag.b();
                if (closeSitsNear(nodes, bx, by, side)) {
                    bx = Math.max(1, bx - side / 4);
                    by = Math.max(1, by + side / 6);
                }
                boolean ok = s.tapBlind(bx, by);
                android.util.Log.i("TBHelper",
                        "event gift_card_bonus_bag_fallback_tapped {\"centerX\":" + bx
                                + ",\"centerY\":" + by
                                + ",\"dispatchAccepted\":" + ok + "}");
                if (ok) {
                    sleepBriefly(1500L);
                    return true;
                }
            }
            if (giftTapped
                    && System.currentTimeMillis() - giftTappedAt >= 6000L) {
                // Neither a caption nor a watch row was exposed. Last resort:
                // the measured banner position, scaled by width. This keeps
                // the old ability to enter on a page whose WebView text is
                // hidden, but only after both real matchers had time to run.
                int x = screenW * 143 / 1000;
                int y = screenW * 895 / 1000;
                boolean ok = s.tapBlind(x, y);
                android.util.Log.i("TBHelper",
                        "event gift_card_leftmost_coin_tapped {\"centerX\":" + x
                                + ",\"centerY\":" + y
                                + ",\"anchoredToCaption\":false"
                                + ",\"dispatchAccepted\":" + ok + "}");
                if (ok) {
                    sleepBriefly(1500L);
                    return true;
                }
            }
            sleepBriefly(500L);
        }
        android.util.Log.i("TBHelper",
                "event gift_card_entry_timeout {\"elapsedMs\":"
                        + (System.currentTimeMillis() - started)
                        + ",\"giftTapped\":" + giftTapped + "}");
        return false;
    }

    /**
     * Dismiss the consecutive-attendance reward modal ("연속 출석체크 보상 획득")
     * inside the Gold centre WebView so it does not intercept taps on the watch
     * entry underneath and trigger a false account handover.
     */
    private static boolean dismissAttendanceRewardPopup(
            RewardAccessibilityService s, List<a.A> nodes, int screenW) {
        a.A exactTitle = null;
        a.A genericTitle = null;
        boolean hasBonusMarker = false;
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            String label = text(node).trim();
            if (label.isEmpty()) {
                continue;
            }
            if (label.contains("연속 출석체크 보상 획득")
                    || label.contains("연속 출석 보상")
                    || label.contains("출석체크 성공")) {
                exactTitle = node;
            } else if (!label.startsWith("다음")
                    && (label.contains("출석체크 보상") || label.contains("출석 보상"))) {
                if (genericTitle == null) genericTitle = node;
            }
            if (label.contains("Gold 더블링") || label.contains("추가 보상")) {
                hasBonusMarker = true;
            }
        }
        a.A title = exactTitle != null ? exactTitle : (hasBonusMarker ? genericTitle : null);
        if (title == null) {
            return false;
        }
        a.A closeNode = null;
        int minCloseX = screenW * 70 / 100;
        int maxCloseX = screenW * 96 / 100;
        int minSide = Math.max(12, dp(s, 8));
        int maxSide = Math.max(80, dp(s, 56));
        int maxAbove = Math.max(120, dp(s, 96));
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            if (!text(node).trim().isEmpty()) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w < minSide || w > maxSide || h < minSide || h > maxSide) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            if (cx >= minCloseX && cx <= maxCloseX
                    && cy >= title.j - maxAbove && cy <= title.j) {
                if (closeNode == null || cx > closeNode.a()) {
                    closeNode = node;
                }
            }
        }
        int x;
        int y;
        if (closeNode != null) {
            x = closeNode.a();
            y = closeNode.b();
        } else {
            x = Math.max(1, screenW * 855 / 1000);
            y = Math.max(1, title.j - Math.max(dp(s, 20), screenW * 85 / 1000));
        }
        boolean ok = s.tapBlind(x, y);
        android.util.Log.i("TBHelper",
                "event attendance_popup_closed {\"x\":" + x
                        + ",\"y\":" + y
                        + ",\"matchedNode\":" + (closeNode != null)
                        + ",\"dispatchAccepted\":" + ok + "}");
        sleepBriefly(800L);
        return true;
    }

    /**
     * Dismisses TeraBox's full-screen event/promo image popup (ivActivityImg + ivClose)
     * or the Gold-box promo popup ("열어보시고 더 많은 Gold를 획득하세요" / "포기하기")
     * immediately inside openBenefitFromGiftCard instead of waiting for a 45s retry.
     */
    private static boolean dismissEventImagePopup(
            RewardAccessibilityService s, List<a.A> nodes) {
        if (isDailyBenefitPanel(nodes)) {
            return false;
        }
        a.A giveUpNode = null;
        boolean hasGoldBoxPromo = false;
        a.A updateCancelNode = null;
        boolean hasUpdatePrompt = false;
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            String rid = node.c == null ? "" : node.c;
            if (rid.endsWith("/ivClose")) {
                boolean ok = tapNodeOrBlind(s, node);
                android.util.Log.i("TBHelper",
                        "event gift_card_event_popup_closed {\"id\":\"ivClose\",\"x\":"
                                + node.a() + ",\"y\":" + node.b()
                                + ",\"dispatchAccepted\":" + ok + "}");
                sleepBriefly(1000L);
                return ok;
            }
            if (rid.endsWith("/tv_cancel")) {
                updateCancelNode = node;
            } else if (rid.endsWith("/tv_tera_box")) {
                hasUpdatePrompt = true;
            }
            String label = text(node).trim();
            if (label.equals("백업 잠시 보류")) {
                boolean ok = tapNodeOrBlind(s, node);
                android.util.Log.i("TBHelper",
                        "event gift_card_event_popup_closed {\"label\":\"백업 잠시 보류\",\"x\":"
                                + node.a() + ",\"y\":" + node.b()
                                + ",\"dispatchAccepted\":" + ok + "}");
                sleepBriefly(800L);
                return ok;
            }
            if (label.equals("포기하기")) {
                giveUpNode = node;
            } else if (label.contains("열어보시고 더 많은") || label.equals("지금 열기")) {
                hasGoldBoxPromo = true;
            } else if (label.contains("즉시 업데이트") || label.equalsIgnoreCase("update now")) {
                hasUpdatePrompt = true;
            }
        }
        if (updateCancelNode != null && hasUpdatePrompt) {
            boolean ok = tapNodeOrBlind(s, updateCancelNode);
            android.util.Log.i("TBHelper",
                    "event gift_card_event_popup_closed {\"id\":\"tv_cancel\",\"x\":"
                            + updateCancelNode.a() + ",\"y\":" + updateCancelNode.b()
                            + ",\"dispatchAccepted\":" + ok + "}");
            sleepBriefly(800L);
            return ok;
        }
        if (giveUpNode != null && hasGoldBoxPromo) {
            boolean ok = tapNodeOrBlind(s, giveUpNode);
            android.util.Log.i("TBHelper",
                    "event gift_card_event_popup_closed {\"label\":\"포기하기\",\"x\":"
                            + giveUpNode.a() + ",\"y\":" + giveUpNode.b()
                            + ",\"dispatchAccepted\":" + ok + "}");
            sleepBriefly(800L);
            return ok;
        }
        return false;
    }

    /**
     * Dismisses a short interstitial ad (e.g., 5s Vungle/AppLovin) that appears
     * right after tapping the gift-card tab, without burning worker attempts.
     */
    private static boolean dismissGiftCardInterstitial(RewardAccessibilityService s) {
        long end = System.currentTimeMillis() + 12000L;
        while (System.currentTimeMillis() < end) {
            if (stopped(s)) {
                return false;
            }
            List<a.A> cur = s.F();
            if (cur != null && !isActiveAdScreenForGiftCard(s, cur)) {
                return true;
            }
            if (tapKnownCloseControl(s)) {
                sleepBriefly(1000L);
                List<a.A> after = s.F();
                if (after != null && !isActiveAdScreenForGiftCard(s, after)) {
                    return true;
                }
            }
            sleepBriefly(500L);
        }
        return false;
    }

    /**
     * True when a full-screen rewarded ad is already active, so gift-card entry
     * should exit immediately instead of burning 10 seconds on a timeout.
     */
    private static boolean isActiveAdScreenForGiftCard(
            RewardAccessibilityService s, List<a.A> nodes) {
        String win = s.n == null ? "" : s.n;
        if (win.contains("MBRewardVideoActivity")
                || win.contains("AppLovinFullscreenActivity")
                || win.contains("VungleActivity")
                || win.contains("TTRewardVideoActivity")
                || win.contains("UnityAds")) {
            return true;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String id = node.c == null ? "" : node.c;
            if (id.contains("mbridge_tv_count") || id.contains("mbridge_vfpv")
                    || id.contains("tt_video_ad_")) {
                return true;
            }
        }
        return false;
    }

    /** Sleep without leaking an interrupt into the watch loop. */
    private static void sleepBriefly(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    /** Last tree inspected by {@link #tapBonusBag}, for timeout diagnostics. */
    private static List<a.A> lastBonusBagNodes;

    /**
     * Compact, content-free description of a tree for timeout diagnosis.
     *
     * Reports counts that decide {@link ScreenClassifier#bonusBagStopReason}:
     * visible nodes, ids, labels, clickables, WebViews, and how many nodes
     * belong to another package. No label text or email is ever logged.
     */
    static String bonusBagShape(List<a.A> nodes) {
        if (nodes == null) {
            return "null";
        }
        int visible = 0;
        int ids = 0;
        int labels = 0;
        int clickable = 0;
        int webviews = 0;
        int foreign = 0;
        java.util.LinkedHashSet<String> pkgs = new java.util.LinkedHashSet<>();
        for (a.A n : nodes) {
            if (n == null || !n.h) {
                continue;
            }
            visible++;
            if (n.c != null && !n.c.isEmpty()) {
                ids++;
            }
            if (n.d != null && !n.d.trim().isEmpty()) {
                labels++;
            } else if (n.e != null && !n.e.trim().isEmpty()) {
                labels++;
            }
            if (n.f) {
                clickable++;
            }
            String cls = n.b == null ? "" : n.b;
            if (cls.endsWith("WebView")) {
                webviews++;
            }
            if (n.a != null && !"com.dubox.drive".equals(n.a)
                    && !"com.dualcore.teracookie".equals(n.a)) {
                foreign++;
                if (pkgs.size() < 3) {
                    pkgs.add(n.a);
                }
            }
        }
        return "nodes=" + visible + ",ids=" + ids + ",labels=" + labels
                + ",clickable=" + clickable + ",webviews=" + webviews
                + ",foreign=" + foreign + ",pkgs=" + pkgs;
    }

    /** Vungle and Cocos have their own mutually exclusive recovery paths.
     * A MBridge playable may display its exact "m-playable-skip" control
     * while exposing an otherwise canvas-like hierarchy. v0.9.205 real
     * device showed the Cocos fallback touch (540,1170) and a subsequent
     * unrelated top-left tap (68,151) on that MBridge screen. The latter
     * left a 523-node tree with a single 7.9s accessibility scan.
     * Suppress only those two *unrelated* fallbacks on positively marked
     * MBridge playable surfaces; never reinterpret Skip as proof of credit.
     */
    // The exact MBridge marker may disappear temporarily when its video
    // transitions to postroll. Do not let a frame without that ID authorize
    // an unrelated Cocos centre tap or top-left recovery. Retain only within
    // the current ad (reset at ad start and on reward return).
    private static volatile boolean mbridgePlayableSkipSeenThisAd;

    public static boolean hasVerifiedMBridgePlayableSkip(List<a.A> nodes) {
        if (nodes != null) {
            for (a.A node : nodes) {
                if (node != null && node.h && "com.dubox.drive".equals(node.a)
                        && "m-playable-skip".equals(node.c)) {
                    if (!mbridgePlayableSkipSeenThisAd
                            && currentAdElapsedMs() >= 0L) {
                        try {
                            android.util.Log.i("TBHelper",
                                    "event mbridge_skip_per_ad_guard_armed {\"ageMs\":"
                                    + currentAdElapsedMs() + "}");
                        } catch (RuntimeException ignored) {
                            // Standalone Java tests use nonfunctional Android stubs.
                        }
                    }
                    mbridgePlayableSkipSeenThisAd = true;
                    return true;
                }
            }
        }
        return mbridgePlayableSkipSeenThisAd && currentAdElapsedMs() >= 0L;
    }

    public static a.A findStalledTopLeftControl(List<a.A> nodes, int screenWidth, int screenHeight) {
        if (nodes == null || nodes.isEmpty() || screenWidth <= 0 || screenHeight <= 0) {
            stallSignature = "";
            stallSince = 0L;
            return null;
        }
        if (hasVerifiedMBridgePlayableSkip(nodes)) {
            // The already-marked playable Skip is not a top-left stall
            // control. Never touch a completely different corner button.
            stallSignature = "";
            stallSince = 0L;
            return null;
        }
        // A 60s rewarded video is deliberately static while it counts down
        // ("26s left to be rewarded"). The stall matcher used to tap that screen's
        // feedback button, opening a store/page and adding ~10s; the close scan
        // already refuses to close before the reward. Wait the countdown out.
        if (hasRewardCountdown(nodes)) {
            return null;
        }
        String signature = layoutSignature(nodes);
        long now = System.currentTimeMillis();
        if (!signature.equals(stallSignature)) {
            stallSignature = signature;
            stallSince = now;
            return null;
        }
        if (stallSince == 0L) {
            stallSince = now;
            return null;
        }
        if (now - stallSince < STALL_HOLD_MS || stallTaps >= MAX_STALL_TAPS_PER_ROUND) {
            return null;
        }
        int maxX = screenWidth * 30 / 100;
        int maxY = screenHeight * 20 / 100;
        a.A best = null;
        int bestHeight = 0;
        for (a.A node : nodes) {
            if (node == null || !node.h || !node.g) {
                continue;
            }
            int width = node.k - node.i;
            int height = node.l - node.j;
            // Too small to aim at reliably, or too large to be a corner control.
            if (width <= 8 || height <= 8) {
                continue;
            }
            if (width > screenWidth / 4 || height > screenHeight / 8) {
                continue;
            }
            if (node.a() <= 0 || node.b() <= 0 || node.a() > maxX || node.b() > maxY) {
                continue;
            }
            // Tapping a store badge here opens the store and turns a stalled ad into
            // a 70s store round-trip. The badge path owns store CTAs; refuse any
            // candidate that carries one, directly or through a child label.
            if (a.m.ak(node.d()) || containsStoreLabel(nodes, node)) {
                continue;
            }
            if (best == null || height < bestHeight) {
                best = node;
                bestHeight = height;
            }
        }
        if (best != null) {
            stallTaps++;
            stallSince = now;
        }
        return best;
    }

    /** True while a rewarded video is still counting down or just finished paying. */
    static boolean hasRewardCountdown(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label == null || label.isEmpty()) {
                continue;
            }
            String lower = label.toLowerCase();
            if (lower.contains("left to be rewarded")
                    || lower.contains("watch the entire video")
                    || lower.contains("you will not be rewarded")
                    || lower.contains("have been rewarded")) {
                // miBridge labels the counter "28s left to be rewarded" rather than a bare
                // "28s", so it matched here and returned before reaching the numeric branch
                // - which is the only one that extended the round deadline. Marking it here
                // too is what keeps a live miBridge ad from being force-stopped on the old
                // 120s clock.
                markRewardCountdownSeen();
                return true;
            }
            // Pangle/ByteDance shows only a bare "242s" / "12s" / "8" ticker in the
            // top-right before the reward is granted. Treat a short all-digits label
            // as a countdown: on 11-08 a "242s" screen was mistaken for a broken ad, so
            // the helper kept sending Back/Home/force-stop while the ad was in fact
            // counting down normally.
            //
            // The Pangle-container requirement is gone. It was added when only Pangle
            // creatives showed this ticker, but miBridge (Temu, Mintegral) renders the
            // same thing - `mbridge_top_control` with `mbridge_tv_count` reading
            // "28s left to be rewarded" - and without the container check returning
            // true the deadline stayed at 120s instead of 300s. That is what put the
            // macro into round_timeout -> terabox_hang_force_restart in the middle of a
            // live miBridge ad (1113-run7 round 5: attempt 3 started at 02:04:42 and was
            // force-stopped at 02:04:46 on attempt 2's clock).
            String trimmed = label.trim();
            if (isNumericCountdown(trimmed)) {
                // Remember it so the round deadline is extended while the ad is
                // still counting toward its reward.
                markRewardCountdownSeen();
                return true;
            }
            if (label.contains("초") && label.length() <= 6) {
                markRewardCountdownSeen();
                return true;
            }
        }
        return false;
    }

    /** "242s", "12s", "30s" or a bare "8" (Pangle's reward ticker). */
    static boolean isNumericCountdown(String label) {
        if (label == null) {
            return false;
        }
        String s = label.trim();
        if (s.length() > 6 || s.isEmpty()) {
            return false;
        }
        int end = s.length();
        char last = s.charAt(end - 1);
        if (last == 's' || last == 'S' || last == '초') {
            end--;
        }
        if (end <= 0 || end > 4) {
            return false;
        }
        for (int i = 0; i < end; i++) {
            if (!Character.isDigit(s.charAt(i))) {
                return false;
            }
        }
        return true;
    }

    /** Bounds of every node, used to tell "screen unchanged" from "screen moved". */
    private static String layoutSignature(List<a.A> nodes) {
        StringBuilder sb = new StringBuilder();
        sb.append(nodes.size()).append('|');
        for (a.A node : nodes) {
            if (node == null) {
                continue;
            }
            sb.append(node.i).append(',').append(node.j).append(',')
              .append(node.k).append(',').append(node.l).append(';');
        }
        return sb.toString();
    }

    /** Last close tap: when, where, and for which round. Used to avoid repeat taps. */
    private static long lastCloseTapAt = 0L;
    private static int lastCloseTapX = 0;
    private static int lastCloseTapY = 0;

    /**
     * Whether a close tap at this point should be sent now.
     *
     * Two taps in one round were observed on 11-09 (rounds 2, 10, 13): the second
     * landed on the same control a second later, after the first had already
     * closed the ad, and the extra tap fell on whatever replaced it. Suppressing a
     * repeat at the same coordinates within the same screen state keeps the run
     * clean without risking a missed close.
     */
    public static boolean shouldSendCloseTap(int x, int y) {
        long now = System.currentTimeMillis();
        boolean repeat = lastCloseTapAt != 0L
                && now - lastCloseTapAt < 3000L
                && lastCloseTapX == x && lastCloseTapY == y;
        if (repeat) {
            android.util.Log.i("TBHelper", "event close_tap_suppressed {\"centerX\":" + x
                    + ",\"centerY\":" + y + "}");
            return false;
        }
        lastCloseTapAt = now;
        lastCloseTapX = x;
        lastCloseTapY = y;
        return true;
    }

    /** Clears the close-tap dedupe. Call with the other per-round resets. */
    public static void resetCloseTapDedupe() {
        lastCloseTapAt = 0L;
        lastCloseTapX = 0;
        lastCloseTapY = 0;
    }

    /**
     * True when an ad "ended" too soon for the end to be a genuine return.
     *
     * A creative that never loads leaves TeraBox on the benefits page: the ad
     * "starts" and disappears again within a few hundred milliseconds. Scoring that
     * as a return wasted three rounds in a row on 11-09 08:00 while progress was
     * stuck at 95/100 - the caller checked progress, found no advance, and failed
     * the round, and three of those in a row stopped a run that still owed 294
     * rewards.
     *
     * No arguments on purpose: the call site sits in a method whose register frame
     * cannot reach a long argument (smali rejects registers past v15 for the invoke
     * there), and the ad start time is already tracked here by {@link #markAdStarted}.
     * The caller keeps waiting instead of declaring a return.
     *
     * 2s is far below any real creative (the fastest observed close is ~35s) and far
     * above the load-failure blips (217ms and 337ms in that same log). The watch
     * loop is still bounded by its own budget, so this only delays the verdict.
     */
    public static boolean isOverlayPaused() {
        if (!overlayPauseActive) {
            return false;
        }
        RewardAccessibilityService svc = pausedOverlayService;
        long elapsed = android.os.SystemClock.uptimeMillis() - overlayPauseTappedAt;
        // If 3s passed since the pause tap and our app is NOT in the foreground
        // (or the service reference is missing), auto-clear the stale pause flag
        // so the worker can never freeze on the claim screen.
        if (elapsed > 3000L && (svc == null || !"com.dualcore.teracookie".equals(svc.o))) {
            overlayPauseActive = false;
            pendingOverlayStopPrompt = false;
            return false;
        }
        if (elapsed > 120000L) {
            overlayPauseActive = false;
            pendingOverlayStopPrompt = false;
            return false;
        }
        return true;
    }

    public static boolean isAdTooYoungToReturn() {
        if (isOverlayPaused()) {
            RewardAccessibilityService svc = pausedOverlayService;
            while (isOverlayPaused() && (svc == null || !stopped(svc))) {
                sleepBriefly(200L);
            }
            return true;
        }
        if (android.os.SystemClock.uptimeMillis() < overlayPauseResumeUntil) {
            sleepBriefly(200L);
            return true;
        }
        if (lastAdStartMs <= 0L) {
            android.util.Log.i("TBHelper",
                    "event ad_return_guard {\"verdict\":\"no_start_time\"}");
            return false;
        }
        long now = System.currentTimeMillis();
        long watched = now - lastAdStartMs;
        boolean young = AdTimingPolicy.tooYoungToReturn(lastAdStartMs, now);
        if (young) {
            android.util.Log.i("TBHelper", "event ad_return_guard {\"verdict\":\"young\","
                    + "\"watchedMs\":" + watched + "}");
        }
        return young;
    }

    /**
     * Ad start time captured for the load-failure check.
     *
     * Separate from lastAdStartMs because clearAdStart() zeroes that one when the ad
     * is reported as returned, which is exactly when this check runs. Set from
     * markAdStarted below.
     */
    private static long adStartForLoadCheck = 0L;

    /** Resets the captured ad start. Test-only: production clears it with clearAdStart. */
    static void resetLoadCheckForTest() {
        adStartForLoadCheck = 0L;
    }

    /**
     * Duration of the watch that just ended, in ms, or -1 when unknown.
     *
     * Reads the copy taken at markAdStarted rather than lastAdStartMs, because the
     * caller reaches here after clearAdStart() has zeroed that field.
     */
    public static long lastWatchDurationMs() {
        long start = adStartForLoadCheck;
        if (start <= 0L) {
            return -1L;
        }
        return System.currentTimeMillis() - start;
    }

    /** True once the current ad has been reported returned. Cleared when a new ad starts. */
    /** True when the watch that just ended was too short to be a real creative. */
    public static boolean wasAdLoadFailure(long watchedMs) {
        return AdTimingPolicy.failedLoad(watchedMs);
    }

    /** The load-failure threshold, exposed so tests track the constant instead of hardcoding. */
    public static long loadFailureThresholdMs() {
        return AdTimingPolicy.FAILED_LOAD_MS;
    }

    /**
     * Combines both steps so the smali side needs no arithmetic.
     *
     * Returns true when the just-finished watch was a failed load, and logs the event
     * so a batch can separate no-fill from real failures.
     */
    /**
     * True when the watch that just ended was too short to be a real creative.
     *
     * Called from the smali verdict path as a no-argument check, and only when progress
     * did not advance (blip case). Verified end to end on 11-10 with the threshold
     * temporarily raised: `load_guard_evaluated {"retry":true,"watchedMs":141299}` ->
     * `ad_load_failed_retrying` -> `progress_before attempt:2` -> `ad_started attempt:2`,
     * with no round_failed - so the branch increments the attempt instead of failing.
     */
    public static boolean shouldRetryAsLoadFailure() {
        long watched = lastWatchDurationMs();
        boolean retry = watched >= 0L && wasAdLoadFailure(watched);
        // One decision per ad: drop the start so the next round cannot measure from it.
        clearLoadCheckStart();
        if (!retry) {
            return false;
        }
        loadRetries.incrementAndGet();
        logAdLoadFailedRetry(watched);
        return true;
    }

    /**
     * True when this round may still retry a failed creative load.
     *
     * A load failure no longer spends an attempt, so without a cap a creative that never
     * arrives would loop forever on the same attempt number. Three retries matches the
     * three attempts a round is allowed: run 1120-3 round 5 spent all three on
     * NOT_STARTED, then hit a 2.3s blip on attempt 3 and failed with the load-retry
     * budget already gone (2 of 2 used).
     *
     * Takes no arguments on purpose: invoke-static arguments are limited to v0..v15 and
     * every one of those is live at the call site.
     */
    public static boolean loadRetryAllowedThisRound() {
        if (loadRetryCountThisRound.get() >= 3) {
            return false;
        }
        loadRetryCountThisRound.incrementAndGet();
        return true;
    }

    /** Clears the load-retry allowance. Called when a round starts. */
    public static void resetLoadRetryBudget() {
        loadRetryCountThisRound.set(0);
    }

    private static final java.util.concurrent.atomic.AtomicInteger loadRetryCountThisRound =
            new java.util.concurrent.atomic.AtomicInteger();

    /**
     * Reports the load-failure decision into a shared counter the batch can read.
     *
     * Kept separate from {@link #shouldRetryAsLoadFailure} so the decision itself stays
     * a pure function the tests can pin. Smali cannot build the event JSONObject here
     * without registers that are already live, and the earlier attempt at logging from
     * the call site produced nothing across a whole batch - so this is written from
     * Java, where there is no register pressure.
     */
    private static final java.util.concurrent.atomic.AtomicInteger loadRetries =
            new java.util.concurrent.atomic.AtomicInteger();

    /** Total load-failure retries this process. */
    public static int loadRetryCount() {
        return loadRetries.get();
    }

    /**
     * Promo modals dismissed in the current round.
     *
     * Two promo modals is the signature of a round TeraBox will not pay: measured across
     * 8 such rounds on 11-10, every one had `goldBefore == goldNow` after a full 45s
     * watch. The modal that follows is on the Gold page and has nothing to do with this
     * ad. Abandoning the round at the second modal (instead of waiting ~14s more for a
     * verdict that is already decided) is a time saving, but the reason to do it is that
     * the round cannot pay: freeing the round lets the next ad attempt a fresh reward.
     *
     * The count is per round; {@link #resetPromoCount} is called when a round starts.
     */
    private static final java.util.concurrent.atomic.AtomicInteger promoCount =
            new java.util.concurrent.atomic.AtomicInteger();

    /** Clears the per-round promo count. Called when a round starts. */
    public static void resetPromoCount() {
        promoCount.set(0);
    }

    /**
     * True when a promo modal has already been dismissed in this ATTEMPT.
     *
     * The signature the user wants to inspect is two popups after ONE ad, so the count
     * has to be per attempt. Counting per round (as the old abandon logic did) would
     * treat "attempt 1 had one popup, attempt 2 had one popup" as a 2-promo ad and stop
     * on a perfectly normal round. Measured on 1112-run1: every 2-promo round had both
     * popups inside attempt 1, ~13.8s apart, after a single ~45s watch, while paid
     * rounds had exactly one popup.
     *
     * Keyed on ROUND as well as attempt: the key has to survive across runs too. With
     * the attempt number alone, a new run also starts at attempt 1, so the previous
     * run's count would still read "one popup seen" and the very first popup of the new
     * run would stop it.
     */
    public static boolean promoDismissedThisAttempt(int round, int attempt) {
        if (round != promoRoundSeen || attempt != promoAttemptSeen) {
            promoRoundSeen = round;
            promoAttemptSeen = attempt;
            promoCountThisAttempt.set(0);
        }
        return promoCountThisAttempt.get() >= 1;
    }

    /** Records one dismissed promo modal against the current attempt. */
    public static void notePromoDismissedThisAttempt() {
        promoCountThisAttempt.incrementAndGet();
    }

    /**
     * True when this dismiss button is the promo modal the user wants to inspect.
     *
     * Only "취소" counts. The ad-close matcher (La/m;->i) also matches other dismiss
     * labels - 1112-4 stopped on "나중에", which is an unrelated dialog - so the label has
     * to be checked before the run is stopped.
     */
    /**
     * True when the screen offering a "취소" is the AD's own reward panel.
     *
     * MEASURED 2026-12-09 on the Samsung A55. An MBridge ad was closed at 46.9 s
     * (`approved_ad_close_tapped`), the screen returned, and a "취소" dialog was
     * tapped immediately afterwards (`target_promo_dismissed {"label":"취소"}`),
     * after which the round read `earned:false` even though the ad had run full
     * length. The ad's reward panel carries a "취소" of its own, so tapping every
     * "취소" can cancel the reward the round just earned.
     *
     * The markers are the ones the reward panel genuinely has and a promo does not:
     * a reward counter, a "수령" (claim) control, or an MBridge reward surface.
     */
    public static boolean promoLooksLikeRewardUi(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            // A live reward countdown is the strongest signal: closing now loses it.
            if (AdCountdownProbe.fromSnapshot(nodes) >= 0) {
                return true;
            }
            for (a.A node : nodes) {
                if (node == null) {
                    continue;
                }
                String rid = node.c == null ? "" : node.c;
                if (rid.endsWith("/tv_get_success") || rid.endsWith("/tv_continue")
                        || rid.contains("mbridge_reward")) {
                    return true;
                }
                String label = text(node);
                if (label.contains("\uc218\ub839 \uc131\uacf5")
                        || label.contains("\uc601\uc0c1 \uacc4\uc18d \ubcf4\uae30")
                        || label.contains("\ubcf4\uc0c1 \uc9c0\uae09")) {
                    return true;
                }
            }
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    public static boolean isManualCheckPromoLabel(String label) {
        return "취소".equals(label);
    }

    private static final java.util.concurrent.atomic.AtomicInteger promoCountThisAttempt =
            new java.util.concurrent.atomic.AtomicInteger();

    /** Round/attempt the per-attempt promo counter belongs to; -1 forces a reset. */
    private static volatile int promoRoundSeen = -1;
    private static volatile int promoAttemptSeen = -1;

    /** Internal handling verdict, used only in logs. No badge is drawn. */
    static final int AD_VERDICT_GOOD = 0;
    static final int AD_VERDICT_MISS = 1;
    static final int AD_VERDICT_FAIL = 2;

    /** The three words the badge and the log use. */
    static String adVerdictLabel(int verdict) {
        switch (verdict) {
            case AD_VERDICT_GOOD:
                return "good";
            case AD_VERDICT_MISS:
                return "miss";
            default:
                return "fail";
        }
    }

    /**
     * Whether the ad-family chip may be on screen.
     *
     * AppLovin sometimes renders inside TeraBox's own MainActivity (measured
     * 2026-12-10: windowClass com.dubox.drive.ui.MainActivity with an AppLovin
     * FrameLayout), so the chip only requires an active ad clock plus the
     * launcher/helper exclusion. AdPatternTrace.observe calls it during the ad
     * watch, and a different family replaces the text.
     */
    private static boolean adLabelScreenOn(RewardAccessibilityService s, String family) {
        if (s == null) {
            return false;
        }
        String pkg = s.o;
        if (pkg == null || pkg.isEmpty()) {
            return false;
        }
        if ("com.dualcore.teracookie".equals(pkg) || isHomeLauncherPackage(pkg)) {
            return false;
        }
        if (!"com.dubox.drive".equals(pkg)) {
            // An ad SDK's own activity/package is in front.
            return true;
        }
        String win = s.n == null ? "" : s.n.toLowerCase(java.util.Locale.ROOT);
        if (win.contains("applovin") || win.contains("mbridge") || win.contains("vungle")
                || win.contains("ttfull") || win.contains("pangle")
                || win.contains("playable") || win.contains("video")
                || win.contains("dialog") || win.contains("loading")
                || win.contains("adactivity") || win.contains("reward")
                || win.contains("interstitial") || win.contains("fullscreen")
                || win.contains("unity") || win.contains("bigo")
                || win.contains("moloco") || win.contains("admob")) {
            return true;
        }
        // Some ad SDKs render inside TeraBox's own MainActivity or a custom activity.
        // Whenever the live ad watch clock is running (WATCHING_AD), keep the
        // monitoring bar visible regardless of ad family.
        return currentAdElapsedMs() >= 0L;
    }

    /**
     * Current ad watch age in whole seconds, for the chip's "11s" suffix.
     * Uses the badge's remembered start when the worker has already cleared the
     * live clock on an end card.
     */
    private static int chipElapsedSeconds() {
        long ms = currentAdElapsedMs();
        if (ms < 0L) {
            ms = badgeElapsedMs();
        }
        if (ms < 0L) {
            return -1;
        }
        return (int) (ms / 1000L);
    }

    /**
     * Elapsed time from the close-verdict helper's own ad start, or -1.
     *
     * Capped at three minutes: after that the value can only be a leftover from
     * an older ad and must not be attached to a new close.
     */
    private static long badgeElapsedMs() {
        long started = badgeAdStartMs;
        if (started <= 0L) {
            return -1L;
        }
        long age = System.currentTimeMillis() - started;
        if (age < 0L || age > 180000L) {
            return -1L;
        }
        return age;
    }

    /** The persistent top monitoring bar that names the ad family, creative type, and pause button. */
    private static volatile android.view.View adFamilyLabelView;
    private static volatile android.widget.TextView adFamilyLabelText;
    private static volatile android.view.View adFamilyLabelCard;
    private static volatile android.view.WindowManager adFamilyLabelWindow;
    private static volatile boolean adFamilyLabelRequested;
    private static volatile String adFamilyLabelFamily = "";
    private static volatile String adFamilyLabelType = "";
    private static volatile String adFamilyLabelHint = "";
    private static volatile boolean pendingOverlayStopPrompt;
    private static volatile boolean overlayPauseActive;
    private static volatile long overlayPauseTappedAt;
    private static volatile long overlayPauseResumeUntil;
    private static volatile RewardAccessibilityService pausedOverlayService;
    private static volatile String pausedOverlayFamily = "";
    private static volatile String pausedOverlayType = "";
    private static volatile android.app.Dialog overlayStopDialog;

    private static boolean isOverlayPauseProtected() {
        return overlayPauseActive
                || android.os.SystemClock.uptimeMillis() < overlayPauseResumeUntil;
    }

    /**
     * Shows or updates the ad-family chip.
     *
     * User request, 2026-12-10: show only which network and creative type the
     * ad is, so the ad can be discussed by name. The chip is the only on-screen
     * layer; an empty family or a non-ad screen hides it.
     */
    public static void showAdFamilyLabel(Object service, String family, String type) {
        String safeType = type == null ? "" : type;
        if (family == null || family.isEmpty()) {
            hideAdFamilyLabel();
            return;
        }
        if (overlayPauseActive) {
            return;
        }
        if (family.equals(adFamilyLabelFamily)
                && safeType.equals(adFamilyLabelType)
                && (adFamilyLabelView != null || adFamilyLabelRequested)) {
            return;
        }
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        final RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (!adLabelScreenOn(s, family)) {
            return;
        }
        final String hint = unknownAdHint(s.n, s.o);
        final String display = adFamilyChipText(family, safeType, chipElapsedSeconds(), hint);
        final int color = adFamilyColor(family);
        // A type change (playable -> video -> endcard) must update the existing
        // chip, not remove and re-add it. The remove/add handoff could leave the
        // new view detached (measured 2026-12-10 16:39: the second "shown" log
        // fired but no overlay window existed).
        if (adFamilyLabelText != null) {
            final android.widget.TextView existing = adFamilyLabelText;
            final android.view.View existingCard = adFamilyLabelCard;
            adFamilyLabelFamily = family;
            adFamilyLabelType = safeType;
            adFamilyLabelHint = hint;
            try {
                new android.os.Handler(android.os.Looper.getMainLooper()).post(
                        new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    existing.setText(
                                            adFamilyChipText(family, safeType,
                                                    chipElapsedSeconds(), hint));
                                    if (existingCard != null) {
                                        android.graphics.drawable.Drawable d = existingCard.getBackground();
                                        if (d instanceof android.graphics.drawable.GradientDrawable) {
                                            ((android.graphics.drawable.GradientDrawable) d).setColor(color);
                                        } else {
                                            existingCard.setBackgroundColor(color);
                                        }
                                    }
                                    android.util.Log.i("TBHelper",
                                            "event ad_family_label_updated {\"family\":\""
                                                    + family + "\",\"type\":\"" + safeType + "\"}");
                                } catch (RuntimeException ignored) {
                                    // The bar was removed between the check and this post.
                                }
                            }
                        });
            } catch (RuntimeException ignored) {
                // A missing label must not disturb the ad.
            }
            return;
        }
        if (adFamilyLabelView != null) {
            hideAdFamilyLabel();
        }
        if (adFamilyLabelRequested) {
            return;
        }
        adFamilyLabelRequested = true;
        adFamilyLabelFamily = family;
        adFamilyLabelType = safeType;
        adFamilyLabelHint = hint;
        try {
            final android.view.WindowManager wm = (android.view.WindowManager)
                    s.getSystemService(Context.WINDOW_SERVICE);
            if (wm == null) {
                adFamilyLabelRequested = false;
                adFamilyLabelFamily = "";
                adFamilyLabelType = "";
                return;
            }
            new android.os.Handler(android.os.Looper.getMainLooper()).post(
                    new Runnable() {
                        @Override
                        public void run() {
                            addAdFamilyLabelOnMain(wm, s, family, safeType, display, color);
                        }
                    });
        } catch (RuntimeException e) {
            adFamilyLabelRequested = false;
            adFamilyLabelFamily = "";
            adFamilyLabelType = "";
        }
    }

    /** The network name shown to the user. */
    static String adFamilyDisplayName(String family) {
        if ("applovin".equals(family)) return "AppLovin 광고";
        if ("vungle".equals(family)) return "Vungle 광고";
        if ("mbridge".equals(family)) return "MBridge 광고";
        if ("pangle".equals(family)) return "Pangle 광고";
        if ("unity".equals(family)) return "Unity 광고";
        return "미식별 광고";
    }

    /** Short activity/package identifier appended to "미식별 광고" so unknown ads can be reported. */
    static String unknownAdHint(String windowClass, String pkg) {
        String raw = "";
        if (windowClass != null && !windowClass.trim().isEmpty()) {
            String wc = windowClass.trim();
            int dot = wc.lastIndexOf('.');
            String simple = dot >= 0 ? wc.substring(dot + 1) : wc;
            int dollar = simple.lastIndexOf('$');
            if (dollar >= 0 && dollar + 1 < simple.length()) {
                simple = simple.substring(dollar + 1);
            }
            if ((simple.equalsIgnoreCase("AdActivity") || simple.equalsIgnoreCase("Activity"))
                    && dot > 0) {
                String[] parts = wc.substring(0, dot).split("\\.");
                String vendor = "";
                for (int i = parts.length - 1; i >= 0; i--) {
                    String p = parts[i];
                    if (!p.equals("ads") && !p.equals("ad") && !p.equals("ui")
                            && !p.equals("activity") && !p.equals("interstitial")
                            && !p.equals("reward") && !p.equals("android")
                            && !p.equals("com") && !p.equals("sg") && !p.equals("net")) {
                        vendor = p;
                        break;
                    }
                }
                raw = vendor.isEmpty() ? simple : (vendor + "." + simple);
            } else {
                raw = simple;
            }
        } else if (pkg != null && !pkg.trim().isEmpty() && !"com.dubox.drive".equals(pkg)) {
            String p = pkg.trim();
            int dot = p.lastIndexOf('.');
            raw = dot >= 0 ? p.substring(dot + 1) : p;
        }
        if (raw.length() > 14) {
            raw = raw.substring(0, 14);
        }
        return raw;
    }

    /** The creative format shown after the network name. */
    static String adTypeDisplayName(String type) {
        if ("playable".equals(type)) return "플레이어블";
        if ("endcard".equals(type)) return "엔드카드";
        if ("interstitial".equals(type)) return "인터스티셜";
        if ("video".equals(type)) return "영상";
        return "알 수 없음";
    }

    /** "AppLovin 광고 · 영상 · 11s"; the time is the live ad watch age. */
    static String adFamilyChipText(String family, String type, int seconds) {
        return adFamilyChipText(family, type, seconds, "");
    }

    static String adFamilyChipText(String family, String type, int seconds, String unknownHint) {
        String name = adFamilyDisplayName(family);
        if ("미식별 광고".equals(name) && unknownHint != null && !unknownHint.isEmpty()) {
            name = "미식별(" + unknownHint + ")";
        }
        String typeName = adTypeDisplayName(type);
        String base = "알 수 없음".equals(typeName) ? name : name + " · " + typeName;
        if (seconds >= 0) {
            return base + " · " + seconds + "s";
        }
        return base;
    }

    /** A distinct, fully opaque colour per network; none is a verdict colour. */
    static int adFamilyColor(String family) {
        if ("applovin".equals(family)) return 0xFF0D47A1; // blue
        if ("vungle".equals(family)) return 0xFF4A148C;   // purple
        if ("mbridge".equals(family)) return 0xFF006A6A;  // teal
        if ("pangle".equals(family)) return 0xFFEF6C00;   // orange
        if ("unity".equals(family)) return 0xFF424242;    // gray
        return 0xFF373737;                                  // dark gray
    }

    private static void addAdFamilyLabelOnMain(
            android.view.WindowManager wm, final RewardAccessibilityService ctx,
            String family, String type, String display, int color) {
        if (adFamilyLabelView != null) {
            return;
        }
        if (!adFamilyLabelRequested || overlayPauseActive || stopped(ctx)) {
            adFamilyLabelRequested = false;
            adFamilyLabelFamily = "";
            adFamilyLabelType = "";
            return;
        }
        try {
            float density = ctx.getResources().getDisplayMetrics().density;
            int outerPadH = Math.round(8f * density);

            android.widget.FrameLayout wrapper = new android.widget.FrameLayout(ctx);
            wrapper.setPadding(outerPadH, 0, outerPadH, 0);

            android.widget.LinearLayout bar = new android.widget.LinearLayout(ctx);
            bar.setOrientation(android.widget.LinearLayout.HORIZONTAL);
            bar.setGravity(android.view.Gravity.CENTER_VERTICAL);
            bar.setPadding(Math.round(12f * density), Math.round(6f * density),
                    Math.round(8f * density), Math.round(6f * density));
            android.graphics.drawable.GradientDrawable barBg =
                    new android.graphics.drawable.GradientDrawable();
            barBg.setColor(color);
            barBg.setCornerRadius(10f * density);
            bar.setBackground(barBg);

            android.widget.LinearLayout leftCol = new android.widget.LinearLayout(ctx);
            leftCol.setOrientation(android.widget.LinearLayout.VERTICAL);

            android.widget.TextView header = new android.widget.TextView(ctx);
            header.setText("테라쫀쿠 모니터링");
            header.setTextColor(0xCCFFFFFF);
            header.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, 7f);
            header.setMaxLines(1);
            header.setSingleLine(true);
            header.setEllipsize(android.text.TextUtils.TruncateAt.END);
            header.setIncludeFontPadding(false);

            android.widget.TextView text = new android.widget.TextView(ctx);
            text.setText(display);
            text.setTextColor(0xFFFFFFFF);
            text.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, 12f);
            text.setTypeface(text.getTypeface(), android.graphics.Typeface.BOLD);
            text.setMaxLines(1);
            text.setEllipsize(android.text.TextUtils.TruncateAt.END);
            text.setIncludeFontPadding(false);
            text.setPadding(0, Math.round(2f * density), 0, 0);
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                text.setAutoSizeTextTypeUniformWithConfiguration(
                        8, 12, 1, android.util.TypedValue.COMPLEX_UNIT_SP);
            }

            leftCol.addView(header, new android.widget.LinearLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT));
            leftCol.addView(text, new android.widget.LinearLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

            android.widget.LinearLayout.LayoutParams leftLp =
                    new android.widget.LinearLayout.LayoutParams(
                            0, android.view.ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            bar.addView(leftCol, leftLp);

            android.widget.TextView pauseBtn = new android.widget.TextView(ctx);
            pauseBtn.setText("일시정지");
            pauseBtn.setTextColor(0xFFFFFFFF);
            pauseBtn.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, 11f);
            pauseBtn.setTypeface(pauseBtn.getTypeface(), android.graphics.Typeface.BOLD);
            pauseBtn.setMaxLines(1);
            pauseBtn.setSingleLine(true);
            pauseBtn.setGravity(android.view.Gravity.CENTER);
            pauseBtn.setPadding(Math.round(11f * density), Math.round(5f * density),
                    Math.round(11f * density), Math.round(5f * density));
            android.graphics.drawable.GradientDrawable btnBg =
                    new android.graphics.drawable.GradientDrawable();
            btnBg.setColor(0x38000000);
            btnBg.setCornerRadius(8f * density);
            btnBg.setStroke(Math.max(1, Math.round(1f * density)), 0x55FFFFFF);
            pauseBtn.setBackground(btnBg);
            pauseBtn.setClickable(true);
            pauseBtn.setOnClickListener(new android.view.View.OnClickListener() {
                @Override
                public void onClick(android.view.View v) {
                    onAdOverlayPauseTapped(ctx);
                }
            });

            android.widget.LinearLayout.LayoutParams btnLp =
                    new android.widget.LinearLayout.LayoutParams(
                            android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                            android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            btnLp.setMarginStart(Math.round(8f * density));
            bar.addView(pauseBtn, btnLp);

            wrapper.addView(bar, new android.widget.FrameLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT));

            android.view.WindowManager.LayoutParams lp =
                    new android.view.WindowManager.LayoutParams(
                            android.view.WindowManager.LayoutParams.MATCH_PARENT,
                            android.view.WindowManager.LayoutParams.WRAP_CONTENT,
                            android.view.WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                            android.view.WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                                    | android.view.WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                                    | android.view.WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                            android.graphics.PixelFormat.TRANSLUCENT);
            lp.gravity = android.view.Gravity.TOP | android.view.Gravity.LEFT;
            lp.x = 0;
            // 110 dp below the status bar keeps the bar below top CTA/close buttons.
            lp.y = Math.round(110f * density);

            wm.addView(wrapper, lp);
            adFamilyLabelView = wrapper;
            adFamilyLabelText = text;
            adFamilyLabelCard = bar;
            adFamilyLabelWindow = wm;
            adFamilyLabelFamily = family;
            adFamilyLabelType = type;
            try {
                android.util.Log.i("TBHelper",
                        "event ad_family_label_shown {\"family\":\"" + family
                                + "\",\"type\":\"" + type + "\"}");
            } catch (RuntimeException ignored) {
                // Logging only.
            }
            startAdFamilyLabelLifetime(wm, wrapper, text, ctx);
        } catch (RuntimeException e) {
            adFamilyLabelRequested = false;
            adFamilyLabelFamily = "";
            adFamilyLabelType = "";
        }
    }

    /** Called when the user taps the "일시정지" button on the ad monitoring bar. */
    private static void onAdOverlayPauseTapped(RewardAccessibilityService ctx) {
        try {
            overlayPauseActive = true;
            overlayPauseTappedAt = android.os.SystemClock.uptimeMillis();
            pendingOverlayStopPrompt = true;
            pausedOverlayService = ctx;
            pausedOverlayFamily = adFamilyLabelFamily;
            pausedOverlayType = adFamilyLabelType;
            android.util.Log.i("TBHelper", "event ad_overlay_pause_tapped {}");
            hideAdFamilyLabel();
            Intent intent = new Intent(ctx, MainActivity.class);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                    | Intent.FLAG_ACTIVITY_SINGLE_TOP
                    | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
            ctx.startActivity(intent);
        } catch (RuntimeException ignored) {
            overlayPauseActive = false;
            pendingOverlayStopPrompt = false;
        }
    }

    /** Removes the monitoring bar as soon as the ad screen is gone. */
    private static void startAdFamilyLabelLifetime(
            final android.view.WindowManager wm,
            final android.view.View view,
            final android.widget.TextView labelText,
            final RewardAccessibilityService ctx) {
        final android.os.Handler handler =
                new android.os.Handler(android.os.Looper.getMainLooper());
        final long shownAt = android.os.SystemClock.uptimeMillis();
        final int[] lastSecond = {-1};
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (adFamilyLabelView != view) {
                    return;
                }
                boolean gone;
                try {
                    gone = !adLabelScreenOn(ctx, adFamilyLabelFamily);
                } catch (RuntimeException e) {
                    gone = true;
                }
                long age = android.os.SystemClock.uptimeMillis() - shownAt;
                if (gone || age >= 300000L) {
                    removeAdFamilyLabel(wm, view, gone, age);
                    return;
                }
                int seconds = chipElapsedSeconds();
                if (seconds != lastSecond[0] && labelText != null) {
                    lastSecond[0] = seconds;
                    try {
                        labelText.setText(
                                adFamilyChipText(adFamilyLabelFamily,
                                        adFamilyLabelType, seconds, adFamilyLabelHint));
                        if (seconds > 0 && seconds % 10 == 0) {
                            android.util.Log.i("TBHelper",
                                    "event ad_family_label_tick {\"seconds\":" + seconds + "}");
                        }
                    } catch (RuntimeException ignored) {
                        // The bar was removed between the check and this tick.
                    }
                }
                handler.postDelayed(this, 300L);
            }
        }, 300L);
    }

    private static void removeAdFamilyLabel(
            android.view.WindowManager wm, android.view.View view,
            boolean adGone, long ageMs) {
        try {
            wm.removeViewImmediate(view);
        } catch (RuntimeException ignored) {
            // Already gone.
        }
        if (adFamilyLabelView == view) {
            adFamilyLabelView = null;
            adFamilyLabelText = null;
            adFamilyLabelCard = null;
            adFamilyLabelWindow = null;
            adFamilyLabelRequested = false;
            adFamilyLabelFamily = "";
            adFamilyLabelType = "";
        }
        try {
            android.util.Log.i("TBHelper",
                    "event ad_family_label_hidden {\"adGone\":" + adGone
                            + ",\"ageMs\":" + ageMs + "}");
        } catch (RuntimeException ignored) {
            // Logging only.
        }
    }

    /** Removes the family chip immediately; safe to call from any thread. */
    public static void hideAdFamilyLabel() {
        final android.view.View view = adFamilyLabelView;
        final android.view.WindowManager wm = adFamilyLabelWindow;
        adFamilyLabelView = null;
        adFamilyLabelText = null;
        adFamilyLabelCard = null;
        adFamilyLabelWindow = null;
        adFamilyLabelRequested = false;
        adFamilyLabelFamily = "";
        adFamilyLabelType = "";
        if (view == null || wm == null) {
            return;
        }
        try {
            new android.os.Handler(android.os.Looper.getMainLooper()).post(
                    new Runnable() {
                        @Override
                        public void run() {
                            try {
                                wm.removeViewImmediate(view);
                            } catch (RuntimeException ignored) {
                                // Already gone.
                            }
                        }
                    });
        } catch (RuntimeException ignored) {
            // A missing label must not disturb the ad.
        }
    }

    /**
     * Records the handling verdict for the log only.
     *
     * User request, 2026-12-10:
     *
     *     good fail miss 표기 하지말고 무슨 광고인지만 제대로 표기하면 될거 같아
     *
     * No view is created here; the ad-family chip is separate.
     */
    public static void noteAdCloseDispatched(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        rememberService(s);
        long watched = currentAdElapsedMs();
        if (watched < 0L) {
            // The end-card close often happens after clearAdStart(); use the copy
            // that markAdStarted kept for exactly this moment.
            watched = badgeElapsedMs();
        }
        if (watched < 0L) {
            return;
        }
        int attempts = currentAttemptNumber();
        int verdict = adVerdictForWatch(attempts, watched, usedFallbackCloseLastAd);
        try {
            android.util.Log.i("TBHelper",
                    "event ad_verdict_decided {\"round\":" + lastRound(s)
                            + ",\"attempt\":" + attempts
                            + ",\"watchedMs\":" + watched
                            + ",\"verdict\":\"" + adVerdictLabel(verdict) + "\"}");
        } catch (RuntimeException ignored) {
            // Logging only.
        }
    }

    /**
     * No-argument form for the worker's Vungle branch.
     *
     * The worker has every register live at that point and an earlier two-argument
     * call caused `VerifyError: register v23 has type Integer`, so this reads the
     * remembered service instead. tapVerifiedClose() and tapKnownCloseControl()
     * both remember it before any close can be dispatched.
     */
    public static void noteAdCloseDispatched() {
        Object svc = currentBadgeService();
        if (svc != null) {
            noteAdCloseDispatched(svc);
        }
    }

    /**
     * Records the fail verdict in the log when the worker abandons an ad.
     *
     * No view is created: the user asked for the ad network only on screen.
     */
    public static void noteAdWatchFailed(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        rememberService(s);
        try {
            android.util.Log.i("TBHelper",
                    "event ad_verdict_decided {\"round\":" + lastRound(s)
                            + ",\"attempt\":" + Math.max(1, adsThisRound)
                            + ",\"verdict\":\"fail\"}");
        } catch (RuntimeException ignored) {
            // Logging only.
        }
    }

    /**
     * Verdict for an ad that was watched, judged only by handling quality.
     *
     * The user's definition on 2026-12-10 does not mention payment:
     *
     *     safe는 빠르게 안정적으로 잘 보는거고 miss는 느려도 보긴봐지는거고
     *     fail은 보기 실패해서 넘어가는거야
     *
     * so a first-attempt close inside the healthy window is good; a close that
     * took a retry, a fallback or more than GOOD_WATCH_LIMIT_MS is miss. A missing
     * ad (-1) is fail. Payment is still recorded separately in reward_judged.
     */
    static int adVerdictForWatch(int attempts, long watchedMs, boolean usedFallbackClose) {
        if (watchedMs < 0L) {
            return AD_VERDICT_FAIL;
        }
        if (attempts > 1 || usedFallbackClose || watchedMs >= GOOD_WATCH_LIMIT_MS) {
            return AD_VERDICT_MISS;
        }
        return AD_VERDICT_GOOD;
    }

    /**
     * 60 s is the boundary between a healthy watch and a slow one.
     *
     * The normal close gate is 45 s and Vungle's first accepted close landed at
     * ~47 s, so a first-attempt close under a minute is the fast, stable case.
     * Measured paid MBridge closes reached 66 s, and anything past 60 s needed a
     * second stage or a late retry - the user's "느려도 보긴봐지는" case.
     */
    static final long GOOD_WATCH_LIMIT_MS = 60000L;

    /**
     * Records that this attempt saw a second promo popup, without drawing anything.
     *
     * The screen marker moved to the per-ad verdict badge; this call only keeps the
     * event in the log so the attempt-shape analysis still sees it. Takes no
     * arguments because the smali call site has no spare register pair.
     */
    public static void notePromoBannerOnly() {
        try {
            android.util.Log.i("TBHelper", "event promo_second_popup {}");
        } catch (RuntimeException ignored) {
            // Logging only.
        }
    }

    /** Number of ads started in the current round, for the badge verdict. */
    private static volatile int adsThisRound = 0;

    /** Whether the ad being judged needed a fallback close path. */
    static volatile boolean usedFallbackCloseLastAd = false;

    /**
     * Called when an ad starts.
     *
     * Takes no arguments: the smali worker's registers are all live at that point and
     * threading two ints through it broke verification (`VerifyError: register v23 has
     * type Integer` at 0x5CA, process killed on launch). The badge only needs to know
     * that one more ad began in this round.
     */
    public static void noteAdStarting() {
        overlayPauseActive = false;
        pendingOverlayStopPrompt = false;
        overlayPauseResumeUntil = 0L;
        adsThisRound++;
        // An ad actually started. The handover counts CONSECUTIVE rounds that
        // never entered an ad, so a successful entry breaks the streak even when
        // the ad later pays nothing (2026-12-11).
        consecutiveEntryFailures = 0;
        usedFallbackCloseLastAd = false;
        // A chip from the previous ad must never survive into the next one.
        hideAdFamilyLabel();
        // No verdict is drawn at ad start. The family chip is the only on-screen
        // layer now; the internal good/miss/fail is logged only.
    }

    /**
     * Clears the per-round ad tally.
     *
     * Called when a NEW round begins, not on every attempt. MEASURED 2026-12-09: the
     * reset was placed at the top of `a.t.l()`, which runs once per attempt, so
     * `adsThisRound` went back to 0 between attempt 1 and attempt 2 and the attempt
     * count was always 1. The tally has to survive within a round.
     */
    public static void resetAdsThisRound() {
        adsThisRound = 0;
        usedFallbackCloseLastAd = false;
        // No round counter here any more. MEASURED 2026-12-10: a local counter said
        // round:24 while the worker was on round 3, because the worker restarts its
        // numbering per run. Logs now read the worker's own round via lastRound().
    }

    /** The live accessibility service, remembered when any call receives it. */
    private static volatile Object lastService;

    /** Remembers the service for the badge; called from paths that already have it. */
    public static void rememberService(Object service) {
        if (service instanceof RewardAccessibilityService) {
            lastService = service;
        }
    }

    private static Object currentBadgeService() {
        return lastService;
    }

    /**
     * Hides the touch marker after a short delay.
     *
     * `tapBlind` shows the marker and returns immediately, so without this the mark
     * would stay on screen until something else hid it. MEASURED 2026-12-09: the user
     * wants to see where each tap lands, so the marker stays 0.5 s - long enough to
     * follow, short enough not to obscure the next step.
     */
    public static void hideTouchMarkerAfterDelay() {
        try {
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                    new Runnable() {
                        @Override
                        public void run() {
                            try {
                                TouchMarker.hide();
                            } catch (RuntimeException ignored) {
                                // A missing marker must not disturb the tap.
                            }
                        }
                    }, TOUCH_MARKER_VISIBLE_MS);
        } catch (RuntimeException ignored) {
            // A missing marker must not disturb the tap.
        }
    }

    /** How long the touch marker stays visible: 0.5 s. */
    static final long TOUCH_MARKER_VISIBLE_MS = 500L;

    /** Called when a close went through a non-primary path. */
    public static void noteFallbackCloseUsed() {
        usedFallbackCloseLastAd = true;
    }

    static int currentAttemptNumber() {
        return Math.max(1, adsThisRound);
    }

    /**
     * Final verdict for the log, once the reward is known.
     *
     * The on-screen badge uses {@link #adVerdictForWatch} and is drawn while the ad
     * is still in front. This one is recorded at reward_judged for analysis, where
     * payment is known:
     *   good  - credited on the first attempt, no fallback path used
     *   miss  - credited but needed more than one attempt, or a fallback close
     *   fail  - never credited
     *
     * It is deliberately NOT drawn: the ad is gone by this point, and the user
     * asked for no coloured layer on non-ad screens.
     */
    public static int adVerdictFor(int attempts, boolean credited,
                                   boolean usedFallbackClose) {
        if (!credited) {
            return AD_VERDICT_FAIL;
        }
        if (attempts > 1 || usedFallbackClose) {
            return AD_VERDICT_MISS;
        }
        return AD_VERDICT_GOOD;
    }

    /**
     * Logs a retry caused by a failed creative load, from Java.
     *
     * Kept apart from {@link #wasAdLoadFailure} because that one must stay pure: the
     * standalone tests run it against the android.jar stubs, where Log.i throws
     * "Stub!" and would make an unrelated assertion fail. The smali side cannot build
     * this JSONObject itself - it needed two registers that were already live, and the
     * call silently produced nothing (0 events across a whole batch).
     */
    public static void logAdLoadFailedRetry(long watchedMs) {
        try {
            android.util.Log.i("TBHelper", "event ad_load_failed_retrying {\"watchedMs\":"
                    + watchedMs + "}");
        } catch (RuntimeException ignored) {
            // logging only
        }
    }

    /**
     * Whether a close tap may be attempted yet.
     *
     * Batch data from 11-09 (0.9.70, 34 rounds) shows the reward is not reliably
     * paid at the 33s gate: closing at 33-38s earned only 73% (19 of 26), while
     * every round that ran past 60s earned (3 of 3). The gate is the earliest point
     * TeraBox *offers* the X, not the point it *pays*. Waiting a few more seconds
     * costs ~4s on the fast rounds and recovers the seven unpaid closes seen in a
     * single 40-minute window.
     *
     * @param adStartedAt when the current ad began; 0 when unknown
     */
    public static boolean mayCloseNow(long adStartedAt) {
        return AdTimingPolicy.closeAllowed(adStartedAt, System.currentTimeMillis());
    }

    /**
     * How long the loading loop waits for an ad to appear after tapping watch.
     *
     * Measured on 0.9.291 over 140 real starts (3.3 h live log):
     *     p50 0 s   p90 1 s   max 6 s   starts over 2 s: 0
     * while every NOT_STARTED paid a full 10 s: 29 occurrences, 296 s wasted.
     *
     * A fixed window cannot serve both ends, so this adapts:
     *   - base window, which covers every start observed on this device;
     *   - raised to {@link #SLOW_LOAD_WINDOW_MS} for {@link #SLOW_START_MEMORY_MS}
     *     after a start that actually needed more than the base.
     *
     * This is a CEILING, not a wait: the predicate returns as soon as an ad
     * surface or reward countdown is visible, which is normally under a second.
     *
     * WHY THE BASE IS 6000 ms (0.9.307, 2026-12-05)
     *
     * The 4 s base was cutting off real creatives. Of 37 NOT_STARTED attempts in
     * the 6.4 h run whose ad then appeared from the SAME watch tap (no retry tap
     * in between), the appearance times were:
     *
     *     p50 = 4954 ms   p90 = 5275 ms   p100 = 18002 ms
     *
     * Every one of the seven pure first-tap cases landed at 4978-5275 ms, i.e.
     * 1-1.3 s past the 4 s window. This is not a slow network: Pangle is caught
     * early because `f()` matches its loading container
     * (`tt_full_reward_video_loading_container` + "Loading"), while AppLovin and
     * Vungle have no early marker, so `f()` can only fire when the real activity
     * mounts at ~5 s. The late-ad families were applovin 4, vungle 1, dialog 1.
     *
     * The cost of the extra 2 s is only paid on a genuine no-fill, and the run
     * measured it: 63 NOT_STARTED x 2 s = 126 s over 6.4 h (0.04 % of wall
     * time), while each avoided miss recovers a whole reward.
     *
     * A 6 s base also leaves room for the two cases in that run where the loading
     * phase itself blocked for 12-14 s in `bonus_bag_search_timeout` before the
     * tree was scanned again (round 37: tap 06:56:23, ad evidence 06:56:41). Those
     * are not cured by the window - the loop was not sleeping, it was busy in a
     * bag search - and are recorded in the run report as a separate defect.
     *
     * NOTE ON THE SLOW MEMORY. `noteAdStartLatency` is fed from
     * `markAdStarted` -> `watchRequestedAtMs`, and `watchRequestedAtMs` is
     * overwritten by every watch tap and cleared on NOT_STARTED. So the memory
     * measures the LAST tap, not the first. On this run that anchor never exceeded
     * 6 s in 297 starts (p100 3707 ms), so the wide window did not arm once.
     * It stays as a genuine backstop: a creative that is still not up 6 s after
     * the final retry does arm it. The base value, not the memory, is what fixes
     * the 5 s cluster.
     */
    public static long adLoadingWindowMs() {
        long now = System.currentTimeMillis();
        if (slowStartUntilMs != 0L && now < slowStartUntilMs) {
            return SLOW_LOAD_WINDOW_MS;
        }
        return FAST_LOAD_WINDOW_MS;
    }

    /**
     * Base loading window.
     *
     * Measured p90 = 5275 ms and p100 = 18002 ms for same-tap appearances on
     * 2026-12-05 (37 episodes). 6000 ms clears the p90 cluster by 725 ms and is
     * the smallest round value that does. The old 4000 ms sat inside the cluster
     * and cut off 7 of those ads.
     */
    private static final long FAST_LOAD_WINDOW_MS = 6000L;

    /**
     * Window used while a recent start is known to have needed more than base.
     *
     * Kept at 10 s, not raised with the base. The trade-off was measured over the
     * 6.4 h run (`maintenance/window_tradeoff.py`): a 20 s window recovers the one
     * 18 s outlier but adds 1008 s of waiting across 63 no-fills, which is 12
     * rounds of throughput - a net loss of 5. 10 s costs 4.5 rounds and recovers
     * the same six of seven as 6 s, so the wide window exists only as a backstop
     * for a creative still absent six seconds after the LAST retry, not as a
     * routine setting.
     */
    private static final long SLOW_LOAD_WINDOW_MS = 10000L;

    /** How long a slow start keeps the wider window in force. */
    private static final long SLOW_START_MEMORY_MS = 10L * 60L * 1000L;

    private static long slowStartUntilMs = 0L;

    /**
     * Records how long the ad actually took to appear.
     *
     * A value above the base window means this creative needed more than the
     * default, so the wider window is armed. Values at or below base leave it
     * alone, which keeps the fast path fast after the memory expires.
     *
     * @param elapsedMs measured from the watch tap to the first ad evidence
     */
    public static void noteAdStartLatency(long elapsedMs) {
        if (elapsedMs > FAST_LOAD_WINDOW_MS) {
            slowStartUntilMs = System.currentTimeMillis() + SLOW_START_MEMORY_MS;
        }
    }

    /**
     * Called when the watch button was tapped, so the next ad start can report its
     * real latency without the smali having to thread a timestamp through.
     */
    public static void noteWatchRequested() {
        watchRequestedAtMs = System.currentTimeMillis();
    }

    private static long watchRequestedAtMs = 0L;

    /** Elapsed time since the watch tap, or -1 when no tap is pending. */
    public static long watchRequestedElapsedMs() {
        long at = watchRequestedAtMs;
        if (at == 0L) {
            return -1L;
        }
        return System.currentTimeMillis() - at;
    }

    /** Clears the pending watch timestamp once the outcome is known. */
    public static void clearWatchRequested() {
        watchRequestedAtMs = 0L;
    }

    /** Clears the slow-start memory; used by the per-round reset. */
    public static void resetAdStartLatency() {
        slowStartUntilMs = 0L;
    }

    /**
     * The start time the 45 s close gate should be measured from.
     *
     * Returns the current ad's start, or 0 when no ad is known to be playing, which
     * makes {@link #mayCloseNow(long)} answer false. Exposed so the ad watcher can
     * ask the gate without reaching into a private field.
     */
    public static long adStartForCloseGate() {
        return lastAdStartMs;
    }

    /**
     * The close gate in milliseconds, for smali call sites that have to compare
     * the watched age themselves.
     *
     * `La/t;->tryCloseEndcardImageX()` used to embed 44000 directly. When
     * `AdTimingPolicy.MIN_CLOSE_MS` was raised to 45000 the other paths followed
     * but this one kept closing at 44.0-44.5s - five such taps showed up in the
     * first 0.9.218 live run. Delegating keeps a single source of truth.
     */
    public static long closeGateMs() {
        return AdTimingPolicy.MIN_CLOSE_MS;
    }

    /**
     * Last-resort escapes for an ad that offers no usable close control.
     *
     * The X is not the only way out. In order of cost:
     *  1. the TeraBox "close" control anywhere on screen (id `:id/close`),
     *  2. the player's own skip/next labelled control,
     *  3. system Back once (many players handle it after the reward),
     *  4. leaving via the store link the creative itself provides.
     * Steps 3-4 are only tried once the reward has had its minimum watch time, so
     * this can never cost a payment.
     *
     * @return true when something was dispatched
     */
    public static boolean tryAlternateAdEscape(Object service, long adStartedAt) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        if (!mayCloseNow(adStartedAt)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            // 1/2: any labelled close/skip control, including non-clickable wrappers.
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String id = node.c == null ? "" : node.c.toLowerCase();
                String label = text(node).toLowerCase();
                boolean closeish = id.endsWith(":id/close") || id.contains("close-or-skip")
                        || id.contains("dismiss") || id.contains("skip")
                        || label.equals("close") || label.equals("skip")
                        || label.equals("close button") || label.equals("skip ad")
                        || label.equals("닫기") || label.equals("건너뛰기");
                if (!closeish) {
                    continue;
                }
                if (node.a() <= 0 || node.b() <= 0) {
                    continue;
                }
                boolean ok = s.tapBlind(node.a(), node.b());
                android.util.Log.i("TBHelper", "event alternate_escape_tapped {\"id\":\""
                        + (node.c == null ? "" : node.c) + "\",\"label\":\"" + text(node)
                        + "\",\"centerX\":" + node.a() + ",\"centerY\":" + node.b()
                        + ",\"dispatchAccepted\":" + ok + "}");
                if (ok) {
                    Thread.sleep(1000L);
                    return true;
                }
            }
            // 3: one guarded Back. Only after the minimum watch, so the reward has
            // already been granted if this creative pays at all.
            boolean back = s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            android.util.Log.i("TBHelper", "event alternate_escape_back {\"dispatched\":"
                    + back + "}");
            if (back) {
                Thread.sleep(1200L);
            }
            return back;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Samples the live screen for a reward countdown and marks it when present.
     *
     * Called from the round-deadline check so a healthy Pangle ad that is still
     * ticking down ("13s") is not abandoned at the 120s budget. The deadlines are
     * computed from the round start on every scan, so once this marks a countdown
     * the round gets the extended budget immediately.
     */
    public static void sampleRewardCountdownFromService() {
        try {
            RewardAccessibilityService s = activeService.get();
            if (s == null) {
                return;
            }
            // Round-deadline checks run inside the 250ms cancellable sleep
            // loop. F() walks every accessibility node plus extra windows.
            // On long ads four full traversals per second are unnecessary.
            // A one-second interval still observes live countdowns well
            // before the 120s deadline, while cutting redundant scans 75%.
            long now = System.currentTimeMillis();
            synchronized (Automation.class) {
                if (!shouldSampleRewardCountdown(now, lastRewardCountdownSampleAt)) {
                    return;
                }
                lastRewardCountdownSampleAt = now;
            }
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return;
            }
            hasRewardCountdown(nodes);
        } catch (RuntimeException ignored) {
            // sampling only
        }
    }

    private static volatile long lastRewardCountdownSampleAt = 0L;

    /** Pure sampling gate: never alters the minimum watch or payout deadline. */
    static boolean shouldSampleRewardCountdown(long nowMs, long previousMs) {
        return AdTimingPolicy.shouldSampleCountdown(nowMs, previousMs);
    }

    // The service is owned by Android, not by this static utility. Keep a
    // weak reference to avoid retaining destroyed accessibility-service UI.
    private static final ServiceHandle<RewardAccessibilityService> activeService =
            new ServiceHandle<>();

    /** Remembers the live service so polling helpers can read the screen. */
    public static void registerService(Object service) {
        if (service instanceof RewardAccessibilityService) {
            activeService.register((RewardAccessibilityService) service);
        }
    }

    /** Called during onDestroy; a stale callback must not clear a rebound service. */
    public static void unregisterService(Object service) {
        if (service instanceof RewardAccessibilityService) {
            activeService.unregister((RewardAccessibilityService) service);
        }
    }

    /**
     * True when a Pangle/ByteDance reward ad is still in its loading phase.
     *
     * These creatives render a full-screen "Loading" view inside TeraBox
     * (`tt_full_reward_video_loading_container`, `tt_loading_progressbar`,
     * `tt_loading_icon`) for a few seconds before the video starts. The view has no
     * close control, so the watcher treated it as "the ad is gone", returned, and
     * then failed while the ad was still loading. Counting it as an ad surface
     * keeps the round in the watching state.
     */
    public static boolean isPangleLoadingScreen(List<a.A> nodes) {
        return ScreenClassifier.pangleLoading(nodes);
    }

    /**
     * True when the screen only shows TeraBox's own busy dialog ("로딩중입니다...")
     * with a cancel button. The ad detector used to treat this as an unexpected
     * ad and escape out of TeraBox, which then broke the following rounds.
     */
    /**
     * True when the node tree is TeraBox's HOME dashboard, not a benefit page and
     * not an ad.
     *
     * This exists because `La/t;->h()` falls back to "TeraBox is in front, so this
     * is the benefit page" whenever the active-window class is unknown, and `f()`
     * reads that answer as "an ad is NOT on screen". When TeraBox's home window
     * reports an empty class - which it does on this device right after a clean
     * task launch - `f()` therefore answered TRUE and every round treated the home
     * dashboard as a blocking ad.
     *
     * Measured live on 0.9.261, 2026-12-04 14:30:37-14:31:00:
     *
     *   ad_encountered_while_opening
     *     activeWindowClass=""  firstPackage=com.dubox.drive  nodeCount=155
     *     candidates="ImageView bg_statusbar  ImageView photoDecorate
     *                  FrameLayout rb_trans_btn  TextView search_text_foreground ..."
     *   benefit_dialog_unavailable x3 per round, round_failed NOT_REWARDED
     *   rounds 1-3 all failed in ~13s
     *
     * A device screenshot at 14:37 confirmed the tree is the ordinary TeraBox
     * home: storage ring, mission cards, the gift-card/tab bar, and the "+"
     * button. No ad was ever involved.
     *
     * The marker set is deliberately narrow and host-only. Any single one of these
     * ids is unique to the home dashboard in the samples collected so far, and the
     * caller only consults this AFTER the SDK class-name markers and the reward
     * countdown have both failed, so a real ad can never reach it.
     */
    public static boolean isHostHomeDashboard(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        // Count home-only ids. Written WITHOUT a nested loop or a `matched` flag:
        // the flag version compiled to bytecode that never incremented the counter
        // (verified with dexdump on the installed APK: `found` stayed 0 while the
        // inner marker index advanced), so this predicate silently answered false
        // for four builds. One flat pass, one explicit increment per hit.
        int found = 0;
        for (int i = 0; i < nodes.size(); i++) {
            a.A node = nodes.get(i);
            if (node == null || !node.h) {
                continue;
            }
            String id = node.c;
            if (id == null || id.isEmpty()) {
                continue;
            }
            if (id.contains("bg_statusbar")) {
                found = found + 1;
            } else if (id.contains("search_text_foreground")) {
                found = found + 1;
            } else if (id.contains("photoDecorate")) {
                found = found + 1;
            } else if (id.contains("rb_trans_btn")) {
                found = found + 1;
            } else if (id.contains("ivPremiumDiscount")) {
                found = found + 1;
            } else if (id.contains("layout_search")) {
                found = found + 1;
            } else if (id.contains("search_background_id")) {
                found = found + 1;
            }
        }
        // Two independent home controls, so a single reused id in an ad cannot
        // trip it. The measured home screen had eight.
        boolean home = found >= 2;
        android.util.Log.i("TBHelper", "event home_probe {\"markers\":" + found
                + ",\"nodes\":" + nodes.size() + ",\"home\":" + home + "}");
        return home;
    }
    /**
     * Closes an ad landing page (Play Store, Samsung Store, Samsung Internet,
     * Chrome) and brings TeraBox back to the front.
     *
     * Called when the benefits scan finds an ad on screen instead of the benefits
     * page. Without it the scan waited the full 60s window on a page that has no
     * ad close control, and on 11-08 three rounds failed in a row that way.
     * Safe to call when TeraBox is already in front: it then does nothing.
     */
    public static void closeAdLandingPage(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        // Defect 3 has never fired live since the check was written, so record the
        // call itself: without this line a zero `hosted_store_page_escape` count
        // cannot be told apart from "the landing path never ran".
        android.util.Log.i("TBHelper", "event landing_page_check {\"foreground\":\""
                + (s.o == null ? "" : s.o) + "\",\"window\":\""
                + (s.n == null ? "" : s.n) + "\",\"storeKilledRecently\":"
                + storeWasJustKilled() + "}");
        try {
            boolean storeWasForeground = s.closeStoreIfForeground();
            if (!storeWasForeground) {
                // The store may be rendered INSIDE TeraBox's WebView, where there is
                // no separate process to kill (measured 18:39:53 on 0.9.291: nodes
                // carried com.android.vending while the window was
                // com.dubox.drive.ui.Navigate). Press Back for that case.
                escapeHostedStorePage(s);
                return;
            }
            Thread.sleep(Automation.storeSettleMs());
            android.util.Log.i("TBHelper",
                    "event ad_landing_page_closed {\"foreground\":\""
                            + (s.o == null ? "" : s.o) + "\"}");
            // The kill succeeded, but the store's PAGE can survive inside TeraBox's
            // WebView and take the foreground seconds later - that is exactly the
            // 18:39 sequence (kill at :49, TeraBox front at :50, store page again at
            // :53). The old code returned here, so the hosted-page check never ran
            // on the one shape it was written for.
            if (isHostedStorePage(s)) {
                escapeHostedStorePage(s);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort cleanup
        }
    }

    /**
     * True when the screen is a Play Store page rendered INSIDE TeraBox.
     *
     * Force-stopping com.android.vending does not remove this: the page lives in
     * TeraBox's own WebView, so the store process dying changes nothing. Measured
     * on 0.9.291, 2026-12-04:
     *
     *   18:39:49  store_force_stopped stopped:true     <- store process killed
     *   18:39:50  store_close_returned  TeraBox front  <- confirmed back in TeraBox
     *   18:39:53  ad_encountered  firstPackage=com.android.vending
     *             activeWindowClass=com.dubox.drive.ui.Navigate  nodeCount=18
     *
     * The window class is TeraBox's Navigator while the nodes carry the store's
     * package: that combination can only be a WebView-hosted store page, and it is
     * why the round then failed three attempts in a row (18:40:10-18:40:25).
     *
     * IMPORTANT correction (0.9.297): the inspected tree at 18:39:53 held only three
     * nodes - `0_resource_name_obfuscated` and `statusBarBackground`, i.e. shell
     * chrome - with NO com.dubox.drive node at all. The first version of this
     * predicate required both packages, so it could never fire on the one live
     * occurrence. A store WebView supplies no node of its own, so the node test is
     * kept only as a secondary signal; the primary test uses the window owner plus
     * a recent store kill (see the Object overload).
     *
     * @return true when a store page is hosted by the host app itself
     */
    public static boolean isStorePageInsideHost(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        boolean sawStoreNode = false;
        boolean sawHostNode = false;
        for (a.A node : nodes) {
            if (node == null || !node.h || node.a == null) {
                continue;
            }
            if ("com.android.vending".equals(node.a)) {
                sawStoreNode = true;
            } else if ("com.dubox.drive".equals(node.a)) {
                sawHostNode = true;
            }
        }
        // Both packages in one tree means the store page is drawn inside the host.
        // A genuinely foregrounded Play Store window has only store nodes.
        return sawStoreNode && sawHostNode;
    }

    /**
     * True when the current screen is a store page hosted by TeraBox.
     *
     * Uses what the service already knows rather than the node packages, because a
     * WebView-hosted page exposes no store nodes (measured 18:39:53: three shell
     * nodes only). A real foregrounded store is excluded because it owns the
     * window itself.
     */
    public static boolean isHostedStorePage(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        // A genuinely foregrounded store owns its own window; nothing to do.
        if ("com.android.vending".equals(s.o)) {
            return false;
        }
        String cls = s.n == null ? "" : s.n;
        if (!cls.startsWith("com.dubox.drive.")) {
            return false;
        }
        boolean killed = storeWasJustKilled();
        // Diagnostic: records the inputs so the first real occurrence is provable.
        // Deliberately conservative - only a recent store kill qualifies. An attempt
        // to also treat "host WebView without TeraBox chrome" as evidence was
        // rejected: the normal benefit page renders in a WebView too and its tree
        // goes empty for a moment during navigation, which would have escaped a
        // healthy page. Verified 0.9.301, 2026-12-05 00:52: MainActivity with 0
        // nodes right after launch.
        android.util.Log.i("TBHelper", "event hosted_store_probe {\"foreground\":\""
                + (s.o == null ? "" : s.o) + "\",\"window\":\"" + cls
                + "\",\"storeKilledRecently\":" + killed + "}");
        return killed;
    }

    /** Set right after a successful Play Store force stop. */
    private static long storeKilledAtMs = 0L;

    /** A store kill counts as "just" for this long; the re-entry was seen at +4 s. */
    private static final long STORE_KILL_RECENT_MS = 20000L;

    /** Records that the store process was force-stopped, for the hosted-page check. */
    public static void noteStoreForceStopped() {
        storeKilledAtMs = System.currentTimeMillis();
    }

    /** Clears the recent-kill memory; called when a round starts clean. */
    public static void clearStoreForceStopped() {
        storeKilledAtMs = 0L;
    }

    /** True when a store kill happened recently enough to explain a WebView page. */
    public static boolean storeWasJustKilled() {
        long at = storeKilledAtMs;
        return at != 0L && System.currentTimeMillis() - at < STORE_KILL_RECENT_MS;
    }

    /**
     * Leaves a store page that is hosted inside TeraBox's own WebView.
     *
     * Uses Back, because there is no separate process to kill. Guarded by the 45 s
     * reward gate and a cooldown so a live ad cannot be interrupted and a page that
     * refuses Back is not hammered.
     */
    public static boolean escapeHostedStorePage(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        if (!mayCloseNow(lastAdStartMs)) {
            return false;
        }
        long now = System.currentTimeMillis();
        if (now - lastHostedStoreEscapeAt < HOSTED_STORE_ESCAPE_COOLDOWN_MS) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            // Primary check uses the window owner + a recent store kill, because a
            // WebView-hosted store page exposes no store nodes (18:39:53 had three
            // shell nodes only, so the package-pair test could never fire). Keep
            // the node test as a secondary signal for a tree that does show both.
            boolean hosted = isHostedStorePage(s)
                    || isStorePageInsideHost(nodes);
            if (!hosted) {
                return false;
            }
            lastHostedStoreEscapeAt = now;
            boolean back = s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            android.util.Log.i("TBHelper",
                    "event hosted_store_page_escape {\"backDispatched\":" + back
                            + ",\"nodes\":" + (nodes == null ? 0 : nodes.size()) + "}");
            if (back) {
                // The page is gone once Back returns; do not keep the kill memory
                // alive or the next scan would fire again for an unrelated screen.
                storeKilledAtMs = 0L;
                Thread.sleep(1200L);
            }
            return back;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * True when the tree is an AppLovin HTML stage that has nothing to dismiss.
     *
     * Measured on 0.9.294-0.295, 2026-12-04 22:42-23:14. Two different 25-30 node
     * stages were seen:
     *
     *   a) id=interactive-html-stage, every node clickable=false, no text, and a
     *      screenshot showed TeraBox's benefits page already restored with a
     *      "load failed, try again" toast - a dead creative;
     *   b) the same stage plus `View [940,151][1033,249]` in the top-right corner,
     *      which is NOT marked clickable but IS the ad's X: tapping (986,200)
     *      dismissed AppLovin and moved to the next creative (verified live 23:15).
     *
     * So "no clickable node" alone cannot mean dead, or case (b) is skipped and the
     * round times out. A top-right control of plausible close size counts as
     * something to dismiss even when the WebView does not mark it clickable.
     *
     * @return true only when the stage offers neither a close-sized top-right node
     *         nor any clickable/labelled node
     */
    public static boolean isDeadHtmlStage(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        boolean sawStage = false;
        boolean sawTopRightClose = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String id = node.c == null ? "" : node.c;
            if (id.contains("interactive-html-stage")) {
                sawStage = true;
            }
            if (node.f || !text(node).trim().isEmpty()) {
                return false;
            }
            // A close-sized control in the top-right corner, clickable or not.
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w >= 40 && w <= 200 && h >= 40 && h <= 200
                    && node.a() > 800 && node.b() < 400) {
                sawTopRightClose = true;
            }
        }
        return sawStage && !sawTopRightClose;
    }

    /**
     * Brings TeraBox back to the front without restarting it.
     *
     * Used when an ad has ended but another app (measured: the Motorola launcher,
     * 0.9.293 22:31-22:34) is in front while dumpsys still reports the ad activity.
     * A plain launch of the existing task is enough and costs far less than the
     * force-restart recovery.
     *
     * @return true when the launch intent was dispatched
     */
    /**
     * True when the foreground package is a home launcher, not a store or browser.
     *
     * MEASURED 2026-12-09 on the Samsung A55: an AppLovin creative dropped the phone
     * to `com.sec.android.app.launcher` 11.6 s into the watch. The external-return
     * path only knew about stores and browsers, so it never fired: the round sat
     * with `home_probe home:false` until it was cancelled, losing the reward.
     *
     * Launchers differ per OEM (Samsung, Pixel, Motorola, Xiaomi, ...), so this
     * matches by shape instead of naming one package: a well-known launcher package,
     * or a package that ends in `launcher`/`.launcher3`, or a known OEM home.
     */
    public static boolean isHomeLauncherPackage(String pkg) {
        if (pkg == null) {
            return false;
        }
        String p = pkg.trim().toLowerCase(java.util.Locale.ROOT);
        if (p.isEmpty()) {
            return false;
        }
        if (p.endsWith("launcher") || p.contains(".launcher3")
                || p.endsWith("launcher3")) {
            return true;
        }
        // Explicit homes that do not carry "launcher" in the package name.
        switch (p) {
            case "com.sec.android.app.launcher":
            case "com.android.launcher":
            case "com.android.launcher2":
            case "com.google.android.apps.nexuslauncher":
            case "com.android.launcher3":
            case "com.miui.home":
            case "com.mi.android.globallauncher":
            case "com.huawei.android.launcher":
            case "com.hihonor.android.launcher":
            case "com.bbk.launcher2":
            case "com.oppo.launcher":
            case "net.oneplus.launcher":
            case "com.transsion.XOSLauncher":
                return true;
            default:
                return false;
        }
    }

    public static boolean bringHostToFront(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            Intent intent = s.getPackageManager()
                    .getLaunchIntentForPackage("com.dubox.drive");
            if (intent == null) {
                return false;
            }
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            intent.addFlags(Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            s.startActivity(intent);
            Thread.sleep(900L);
            return true;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static long lastHostedStoreEscapeAt = 0L;

    /** One Back attempt per 4 s; a page that refuses Back must not be hammered. */
    private static final long HOSTED_STORE_ESCAPE_COOLDOWN_MS = 4000L;

    /**
     * Restarts TeraBox when the screen is a blank WebView with no usable content.
     *
     * Observed twice on 11-09: the tree held 10 nodes - two FrameLayouts, a
     * RelativeLayout and two WebViews - with no resource id, no text and no
     * clickable control. The benefits entry can never be found there, so each
     * round burned its step budget and three rounds failed in a row. Relaunching
     * with a cleared task is the only way out; it is cheap compared with scanning
     * a dead page.
     *
     * Only fires for that exact shape: every visible node must be a layout or a
     * WebView, with no id, no text and nothing clickable.
     */
    public static void restartIfBlankWebView(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            boolean blank = isBlankWebView(nodes);
            // The "no close control" verdict is only safe once the reward gate has
            // passed: before 33s the creative may simply still be loading.
            boolean noClose = lastAdStartMs > 0L
                    && System.currentTimeMillis() - lastAdStartMs > 45000L
                    && ScreenClassifier.noCloseAdSurface(nodes, deviceScreenWidth(s),
                            deviceScreenHeight(s));
            if (!blank && !noClose) {
                return;
            }
            android.util.Log.i("TBHelper", "event blank_webview_restarting {\"noClose\":"
                    + noClose + "}");
            launchHostCleanTask(s);
            Thread.sleep(2500L);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort
        }
    }

    /** When the current ad started, or 0. Set by the worker through markAdStarted. */
    private static long lastAdStartMs = 0L;

    /**
     * Ad start used by the verdict badge; survives clearAdStart().
     *
     * The end-card X is tapped after the worker has already decided the ad is over,
     * so currentAdElapsedMs() is often -1 at the exact moment a close is dispatched.
     * This copy keeps the true watch time for the badge and is refreshed by the next
     * markAdStarted().
     */
    private static volatile long badgeAdStartMs = 0L;


    





    /** Read-only watch age for pattern diagnostics; never changes ad gates. */
    public static long currentAdElapsedMs() {
        long at = lastAdStartMs;
        return at <= 0L ? -1L : Math.max(0L, System.currentTimeMillis() - at);
    }

    /** Records the current ad's start time so surface verdicts can respect the gate. */
    public static void markAdStarted() {
        // Record how long this ad took to appear, using the tap timestamp that
        // noteWatchRequested() stored. Done here so no smali caller has to borrow a
        // wide register for the comparison.
        long pending = watchRequestedAtMs;
        if (pending != 0L) {
            noteAdStartLatency(System.currentTimeMillis() - pending);
            watchRequestedAtMs = 0L;
        }
        lastAdStartMs = System.currentTimeMillis();
        adStartForLoadCheck = lastAdStartMs;
        // Kept separately from lastAdStartMs: clearAdStart() zeroes that field when
        // the worker decides the ad is over, but the close X is often tapped just
        // after that on the end card. The badge still needs the real watch time
        // there, or the verdict is silently skipped (measured 2026-12-10: rounds 5
        // and 7 credited `good` with no badge drawn at all).
        badgeAdStartMs = lastAdStartMs;
        mbridgePlayableSkipSeenThisAd = false;
    }

    /**
     * Clears the ad-start time once an ad is over.
     *
     * Without this, lastAdStartMs kept the timestamp of the first ad of the run and
     * every later "is this an ad with no close control?" check saw an ad that had
     * been over for minutes. On 11-09 08:24 that made restartIfBlankWebView relaunch
     * TeraBox straight after a Temu/Vungle ad had already paid: the reward was
     * credited, but the page was replaced before the helper could read the new
     * progress, so the round was scored NOT_REWARDED and four minutes were spent
     * re-opening the benefits page. Clearing here keeps the verdict tied to the ad
     * that is actually on screen.
     */
    public static void clearAdStart() {
        // The chip must go the moment the worker accepts that the ad is over.
        // MBridge left MBRewardVideoActivity in the window stack, so the chip's
        // window-class lifetime check kept it visible for ~20 s after
        // ad_returned_naturally (measured 2026-12-10 19:08:33-19:08:53).
        hideAdFamilyLabel();
        lastAdStartMs = 0L;
        mbridgePlayableSkipSeenThisAd = false;
        // adStartForLoadCheck is deliberately NOT cleared here. This runs at
        // ad_returned_naturally, which is before the verdict path reads it; clearing it
        // made lastWatchDurationMs() return -1 and the load-failure guard could never
        // fire (measured in the 0.9.131 probe: watchedMs -1 on every evaluation).
        // It is refreshed by markAdStarted for each new ad, and cleared by
        // clearLoadCheckStart once the guard has decided.
    }

    /** Drops the load-check start after the guard has used it. */
    public static void clearLoadCheckStart() {
        adStartForLoadCheck = 0L;
    }

    /** True for the blank-WebView screen described in {@link #restartIfBlankWebView}. */
    static boolean isBlankWebView(List<a.A> nodes) {
        return ScreenClassifier.blankWebView(nodes);
    }

    /**
     * Finds an unlabelled small clickable control in the top-right corner.
     *
     * AppLovin playables put their X in a bare FrameLayout: no resource id, no
     * text, clickable, about 75x75 px at roughly (950..1030, 200..285). Named
     * matchers all reject it, which is why three rounds failed on 11-09 while the X
     * was plainly on screen. Position and size are the only usable signals.
     */
    private static a.A findAnonymousTopRightClose(List<a.A> nodes, Context c) {
        if (nodes == null || nodes.isEmpty()) {
            return null;
        }
        int w = deviceScreenWidth(c);
        int h = deviceScreenHeight(c);
        int minX = w * 80 / 100;
        int maxY = h * 20 / 100;
        // A WebView-hosted creative (AppLovin `interactive-html-stage`) draws its X
        // without exposing clickable=true. Measured 0.9.295, 2026-12-04 23:15: the
        // stage held only `View [940,151][1033,249]` with clickable=false, and
        // tapping (986,200) did dismiss it. Accept a non-clickable candidate ONLY
        // when the HTML stage is present, so a native ad still needs a real
        // clickable control.
        boolean htmlStage = false;
        for (a.A node : nodes) {
            if (node != null && node.h && node.c != null
                    && node.c.contains("interactive-html-stage")) {
                htmlStage = true;
                break;
            }
        }
        a.A best = null;
        int bestArea = Integer.MAX_VALUE;
        // Whether ANY node in this tree reports visible-to-user. When the flag works,
        // a hidden node is genuinely not drawn and must never be tapped: tapping its
        // centre hits whatever is actually on screen there, which for an ad is the
        // artwork or a CTA. MEASURED 2026-12-10 by the user watching a Temu/Vungle ad:
        // the helper tapped (998,170) at 59 s while the X only became visible at 88 s,
        // because a hidden-but-clickable node passed the old test.
        boolean anyVisible = false;
        for (a.A node : nodes) {
            if (node != null && node.h) {
                anyVisible = true;
                break;
            }
        }
        for (a.A node : nodes) {
            if (node == null) {
                continue;
            }
            // Require visible-to-user whenever the tree reports it at all. Only when
            // no node carries the flag - a surface whose accessibility data is broken -
            // fall back to enabled+clickable, which is what the 180 s AppLovin case
            // needed. The end-card path covers that case too, with a watch-time guard.
            if (anyVisible && !node.h) {
                continue;
            }
            if (!anyVisible && (!node.g || !node.f)) {
                continue;
            }
            if (!node.f && !htmlStage) {
                continue;
            }
            String id = node.c == null ? "" : node.c.trim();
            // Reject named controls: the named pass above owns those, and tapping a
            // store CTA because it happened to be small and top-right would lose the
            // reward. A bare "close" is the one exception - some creatives register the
            // X without a package prefix, and it is unambiguously a close control.
            if (!id.isEmpty() && !id.equalsIgnoreCase("close")) {
                continue;
            }
            if (!text(node).trim().isEmpty()) {
                continue;
            }
            int nw = node.k - node.i;
            int nh = node.l - node.j;
            if (nw < 20 || nh < 20 || nw > w / 5 || nh > h / 10) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            if (cx < minX || cy > maxY || cx <= 0 || cy <= 0) {
                continue;
            }
            int area = nw * nh;
            if (area < bestArea) {
                best = node;
                bestArea = area;
            }
        }
        return best;
    }

    /**
     * Taps a known close control on the current screen, if one is present.
     *
     * The benefit scan can run into an ad that is already finished: on 11-09 the
     * tree held "close-or-skip-button" at [970,142]-[1026,198] (clickable, enabled,
     * visible) while the scan waited its full 60s window and then failed three
     * rounds in a row on the same leftover screen. Tapping it ends the ad at once.
     *
     * Recognises the explicit close ids and labels only - this never taps an
     * install/open CTA.
     */
    /**
     * True when the screen is an ad end card: a clickable-free product grid.
     *
     * MEASURED 2026-12-09 on a 1080x2340 Samsung, right after a playable ended. The
     * tree held only:
     *
     *   adxBox-qsqul06148j     bounds=[559,1413][900,1464]
     *   adxImage-<id> x6       (2x2 product tiles)
     *   one obfuscated root id EBFF5253-...
     *
     * No `close`, no clickable node, no visible-to-user flag anywhere - the X the
     * screen actually draws is not in the tree at all. Two independent markers are
     * required so ordinary ad artwork cannot match: at least two `adx` ids AND no
     * node that could serve as a close control.
     */
    static boolean isAdEndCard(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        int adxIds = 0;
        for (a.A node : nodes) {
            if (node == null || node.c == null) {
                continue;
            }
            String rid = node.c;
            if (rid.contains("adxBox") || rid.contains("adxImage")
                    || rid.contains("adxButton")) {
                adxIds++;
            }
            // A real close control means this is not the tree-less end card.
            String tail = rid.substring(rid.lastIndexOf('/') + 1).toLowerCase(java.util.Locale.ROOT);
            if (tail.equals("close") || tail.endsWith("close_button")
                    || tail.contains("skip") || tail.contains("dismiss")) {
                return false;
            }
        }
        return adxIds >= 2;
    }

    /**
     * The end card's X, in PERMILLE of the screen.
     *
     * The X is drawn but absent from the accessibility tree, so a position is the
     * only handle. Measured on 1080x2340: the glyph centre was (978, 244), i.e.
     * x = 906/1000 and y = 104/1000. It sits in the top-right corner of the ad
     * container, which starts below the status bar, so the ratio holds on other
     * screens.
     */
    private static final int END_CARD_X_PERMILLE = 906;
    private static final int END_CARD_Y_PERMILLE = 104;

    /**
     * Minimum watch time before an end card may be dismissed.
     *
     * The reward is only paid once the creative has finished. Measured 2026-12-09:
     * the playable ran `playable` countdown 34 -> 28 -> end card, and the tab that
     * closed the end card credited the round. 30s is a floor well below every
     * observed reward gate (the established minimum watch is 44-45s), so it cannot
     * shorten a healthy watch - it only stops the same tile ids being mistaken for
     * an end card in the first seconds of a load.
     */
    private static final long END_CARD_MIN_WATCH_MS = 30000L;

    public static boolean tapKnownCloseControl(Object service) {
        if (overlayPauseActive) {
            return false;
        }
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        rememberService(service);
        try {
            // Refresh first: the tree can be a stale capture from before the X
            // appeared. On 11-09 a Vungle "close-or-skip-button" at
            // [970,142]-[1026,198] was on screen while F() still returned the
            // pre-X tree, so every close attempt found nothing.
            s.F();
            Thread.sleep(300L);
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                android.util.Log.i("TBHelper", "event known_close_scan {\"nodes\":0}");
                return false;
            }

            // A live reward countdown means the ad has NOT paid yet. Closing now
            // would lose the reward, which is the one failure this project must
            // never cause. AdCountdownProbe accepts only text that names the
            // reward, so a CTA timer cannot block a legitimate close.
            //
            // This guard became necessary when `f()` learned to recognise the
            // countdown as an ad: that routes the `ad_encountered_while_opening`
            // path (which calls this method every scan for up to 60s) into ads it
            // previously never saw. Measured live on 0.9.259, 2026-12-04
            // 13:58:05-13:58:18: the countdown fell 19s -> 6s while the worker
            // re-opened benefits over it.
            int liveCountdown = AdCountdownProbe.fromSnapshot(nodes);
            if (liveCountdown >= 0) {
                android.util.Log.i("TBHelper",
                        "event close_refused_countdown {\"remainingSeconds\":"
                                + liveCountdown + "}");
                return false;
            }

            // End card: the ad is over and this surface has no close node at all.
            //
            // MEASURED 2026-12-09 on the Samsung A55, live screen + tree capture after
            // a Pangle/MBridge playable finished:
            //   the screen showed a 2x2 product grid with an X at the top right
            //   the tree exposed only adxBox-*/adxImage-* tiles, no close node,
            //   `ad_no_visible_close_60s` fired and the round was counted failed
            //   tapping the visible X by position closed it and the round CREDITED
            //     status ROUND_COMPLETE  progress advanced (1/1)
            // So the reward is already earned at end-card time; only the exit is
            // missing. Identify the surface by its own ids rather than by a timeout,
            // and tap the corner it renders its X in.
            if (isAdEndCard(nodes)) {
                // Only after the creative has had time to reach its end card. Before
                // that the same tile ids can appear mid-ad, and tapping the corner
                // then would close a healthy ad early.
                long watched = currentAdElapsedMs();
                if (watched < END_CARD_MIN_WATCH_MS) {
                    android.util.Log.i("TBHelper",
                            "event ad_end_card_waiting {\"watchedMs\":" + watched + "}");
                    return false;
                }
                int w = deviceScreenWidth(s);
                int h = deviceScreenHeight(s);
                int x = w * END_CARD_X_PERMILLE / 1000;
                int y = h * END_CARD_Y_PERMILLE / 1000;
                boolean tapped = s.tapBlind(x, y);
                if (tapped) {
                    // The end card had no close node, so this ad needed a fallback:
                    // it can be credited but it is not a clean `good` verdict.
                    noteFallbackCloseUsed();
                    noteAdCloseDispatched(s);
                }
                android.util.Log.i("TBHelper",
                        "event ad_end_card_closed {\"x\":" + x + ",\"y\":" + y
                                + ",\"accepted\":" + tapped
                                + ",\"watchedMs\":" + watched
                                + ",\"screen\":\"" + w + "x" + h + "\"}");
                if (tapped) {
                    Thread.sleep(1200L);
                    return true;
                }
                // The tap was accepted but nothing changed: fall through to the normal
                // matchers instead of ending the attempt. MEASURED 2026-12-09: a
                // 28-node AppLovin surface carried adx-like ids and no close node, the
                // end-card tap did nothing, and returning false here left the ad up
                // until round_timeout (180 s).
            }

            a.A target = null;

            // A reward-abandon confirmation needs care: MBridge shows
            // "Confirm to close? / Close it / Continue", and pressing Continue keeps
            // watching.
            //
            // MEASURED LIVE, 0.9.311, 2026-12-07 08:59 on the Motorola Edge 30, by
            // watching the screen during a 108 s MBridge creative (round 51):
            //
            //   08:58:45  explicit_close appears at ageMs=29914 (the X)
            //   08:59:09  control=resume_dialog   <- the confirm popup
            //   08:59:10  ad_close_confirmation_declined declined=1
            //             resourceId=mbridge_video_common_alertview_cancel
            //   08:59:16  a SECOND X appears (resourceId=close)
            //   08:59:32  approved_ad_close_tapped
            //   08:59:36  ad_returned_naturally watchedMs=80399
            //
            // So declining costs the whole remaining countdown: the helper tapped
            // the X at 54 s, refused the dialog, and the round only ended at 80 s.
            // The user describes the same thing from the screen: "X -> popup ->
            // Close it -> another screen -> X again".
            //
            // Payout evidence for that round (round_outcome.py): the 80 s attempt did
            // NOT credit (18/70 before and after), and the round only completed on
            // attempt 3 with a different creative. The reward had already been
            // missed by the time the dialog appeared, so refusing it protected
            // nothing - it only added 26 s.
            //
            // The gate decides WHEN the dialog may be accepted, but it is not enough on
            // its own: MBridge shows a live reward countdown ("108" ... "59") and
            // measured on 2026-12-07 08:59:04 round 51 attempt 2 the dialog appeared at
            // ageMs=48919 with remainingSeconds=59 still on screen. Accepting there
            // abandons 49 s of a 108 s creative.
            //
            // Payout record for the 16 MBridge attempts in that run
            // (mbridge_cd_paid.py):
            //
            //   paid   13/16, all closed at watch 49.9-66.0 s with the countdown at
            //          6-9 s remaining
            //   unpaid  3/16: round 10 (cd 27->9), round 42 (cd 55->8), round 51
            //          attempt 2 (cd 108->59, the only declined dialog)
            //
            // So no paid MBridge close ever happened with a large countdown still
            // running, and the one attempt that reached the dialog early had 59 s
            // left. The countdown must be clear before accepting.
            //
            // This is the same rule `tapKnownCloseControl` already applies
            // (close_refused_countdown). It never fired for round 51 because that
            // close went through the confirmation path instead, which is the gap
            // this closes.
            int dialogCountdown = AdCountdownProbe.fromSnapshot(nodes);
            boolean countdownClear = dialogCountdown < 0;
            boolean gatePassed = mayCloseNow(lastAdStartMs)
                    && countdownClear;
            boolean confirmDialogVisible = false;
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String cid = node.c == null ? "" : node.c.toLowerCase();
                String clabel = text(node).toLowerCase();
                if (cid.contains("alertview") || cid.contains("video_common_alert")
                        || clabel.contains("confirm to close")
                        || clabel.contains("확인 후 닫")
                        || clabel.contains("보상을 포기")) {
                    confirmDialogVisible = true;
                    break;
                }
            }
            for (a.A node : nodes) {
                if (node == null || !node.h || !node.f) {
                    continue;
                }
                String id = node.c == null ? "" : node.c.toLowerCase();
                String label = text(node).toLowerCase();
                // "Close it" / the confirm button, ONLY inside the abandon dialog.
                boolean confirmClose = id.contains("alertview_confirm")
                        || id.contains("alertview_ok")
                        || label.equals("close it")
                        || label.equals("광고 닫기");
                if (gatePassed && confirmDialogVisible && confirmClose) {
                    if (node.a() > 0 && node.b() > 0) {
                        boolean ok = s.tapBlind(node.a(), node.b());
                        android.util.Log.i("TBHelper",
                                "event close_confirmation_accepted {\"id\":\""
                                        + (node.c == null ? "" : node.c) + "\",\"centerX\":"
                                        + node.a() + ",\"centerY\":" + node.b()
                                        + ",\"ageMs\":" + currentAdElapsedMs()
                                        + ",\"dispatchAccepted\":" + ok + "}");
                        return ok;
                    }
                }
                if (id.contains("alertview_cancel") || label.equals("continue")
                        || label.equals("resume") || label.equals("계속")
                        || label.equals("이어 보기") || label.equals("다시 시작")) {
                    if (node.a() > 0 && node.b() > 0) {
                        boolean ok = s.tapBlind(node.a(), node.b());
                        android.util.Log.i("TBHelper",
                                "event close_confirmation_declined {\"id\":\""
                                        + (node.c == null ? "" : node.c) + "\",\"centerX\":"
                                        + node.a() + ",\"centerY\":" + node.b()
                                        + ",\"dispatchAccepted\":" + ok + "}");
                        if (ok) {
                            // The ad keeps playing after "Continue". Waiting here is
                            // what makes the round still count: on 11-09 the dialog
                            // was declined and the round failed 0.8s later because
                            // the caller immediately looked for the benefits page.
                            long until = System.currentTimeMillis() + 45000L;
                            while (System.currentTimeMillis() < until) {
                                Thread.sleep(1500L);
                                List<a.A> cur = s.F();
                                if (cur == null || cur.isEmpty()) {
                                    return true;
                                }
                                boolean stillDialog = false;
                                boolean adVisible = false;
                                for (a.A c : cur) {
                                    if (c == null || !c.h) {
                                        continue;
                                    }
                                    String cid = c.c == null ? "" : c.c.toLowerCase();
                                    if (cid.contains("alertview")) {
                                        stillDialog = true;
                                    }
                                    if (cid.contains("mbridge_vfpv")
                                            || cid.contains("tt_video_reward_container")) {
                                        adVisible = true;
                                    }
                                }
                                if (!stillDialog && !adVisible) {
                                    return true;
                                }
                            }
                        }
                        // Declined and waited: if the ad is still up, report "no
                        // close tap" so the watch loop keeps going.
                        return false;
                    }
                }
            }

            int screenW = deviceScreenWidth(s);
            int screenH = deviceScreenHeight(s);
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String id = node.c == null ? "" : node.c.toLowerCase();
                boolean bareWebClose = id.equals("close")
                        && AdCloseController.isVerifiedTopRightClose(node, screenW, screenH);
                if (!node.f && !bareWebClose) {
                    continue;
                }
                String label = text(node).toLowerCase();
                // The literal m-playable-skip id is MBridge's own skip control, and
                // MBridge often renders it without a label. Accept the exact id, but
                // ONLY when no reward countdown is live: while a countdown runs the ad
                // has not paid yet, and closing it early loses the reward.
                //
                // Measured 2026-12-04 09:36: after an ad returned, MBridge left its
                // whole reward player on screen with no countdown, and the next three
                // rounds refused to touch it because lastAdStartMs was still set - the
                // run then aborted at "3회 연속 보상 진행이 없어 중단".
                boolean mbridgeLeftoverSkip =
                        !rewardCountdownActive()
                                && (id.equals("m-playable-skip")
                                || id.equals("com.dubox.drive:id/m-playable-skip"));
                boolean namedClose = id.contains("close-or-skip")
                        || id.contains("close_or_skip")
                        || mbridgeLeftoverSkip
                        || id.endsWith(":id/close")
                        // A bare "close" id: some creatives register the button without a
                        // package prefix, so endsWith(":id/close") misses it. Seen on
                        // 11-09 in 28 losing rounds - the tree held
                        // TextView id=close 90x87 at (995,172), a legitimate X that
                        // nothing matched, so the round timed out and failed unpaid.
                        // Guarded by the same clickable+visible filter as every other
                        // candidate, and only acted on when an ad is on screen.
                        || id.equals("close")
                        || id.endsWith(":id/ivclose")
                        || id.contains("closebutton")
                        || id.contains("tt_video_ad_close_layout")
                        || label.equals("close button")
                        || label.equals("close");
                // A skip control is just as valid an exit as an X, but unlike the X it
                // can appear at second 0 on a live creative ("건너뛰기 5초"). Tapping it
                // then would end the ad before it pays, so the skip labels are honoured
                // ONLY when no ad is known to be playing (lastAdStartMs == 0). That is
                // exactly the leftover-overlay case: a "2단계 미션 ... / 건너뛰기" tutorial
                // sat on top of the benefits page on 11-09 09:07, matched nothing, and
                // three rounds failed in ~2s each, stopping a run with 300 owed. A live
                // ad keeps using its own X path, which is what every paying round uses.
                //
                // EXCEPTION, measured 2026-12-04 09:36 on the Motorola device: after an
                // ad returned, MBridge left its whole reward player on screen and the
                // next three rounds called this method from
                // `ad_encountered_while_opening` with `lastAdStartMs` still set from the
                // previous round. The skip label was therefore refused every time, the
                // ad stayed, and the run aborted at "3회 연속 보상 진행이 없어 중단".
                //
                // The exception is deliberately narrow: it needs the EXACT
                // m-playable-skip id, which MBridge only renders on its own reward
                // player, and it needs no live reward countdown. A creative that is
                // still counting down is never cut short, and no other ad family
                // becomes skippable early. `mbridgeLeftoverSkip` is computed above
                // with that countdown guard.
                boolean skipLabel = (lastAdStartMs == 0L || mbridgeLeftoverSkip)
                        && (label.equals("skip")
                        || label.equals("skip ad")
                        || label.equals("건너뛰기")
                        || label.equals("광고 건너뛰기"));
                if (namedClose || skipLabel) {
                    if (node.a() > 0 && node.b() > 0) {
                        target = node;
                        break;
                    }
                }
            }
            if (target == null) {
                // Last resort: an anonymous small clickable control in the
                // top-right corner. AppLovin's playable X is a bare FrameLayout
                // with no id and no text ([949,207]-[1024,282], centre 986,244 on
                // 11-09); every named filter misses it. The corner position and
                // small size are the identifying features, and this only runs when
                // an ad is known to be on screen.
                target = findAnonymousTopRightClose(nodes, s);
            }
            if (target == null) {
                // An untagged top-right X exists on some Pangle creatives, but tapping its
                // centre blindly made things worse: 0.9.179 fired 6 times with plausible
                // coordinates (982,235 / 982,296 / 982,324) and no_approved_ad_close rose
                // from 3-6 to 10 in a single run, because most of the time the tap lands
                // on the artwork instead of a real control. It is left out of this scan;
                // the timeout path already tries it once the ad is being abandoned, where
                // a wrong tap costs nothing.
                return false;
            }
            if (!shouldSendCloseTap(target.a(), target.b())) {
                return false;
            }
            boolean tapped = s.tapBlind(target.a(), target.b());
            android.util.Log.i("TBHelper", "event known_close_tapped {\"id\":\""
                    + (target.c == null ? "" : target.c) + "\",\"centerX\":" + target.a()
                    + ",\"centerY\":" + target.b() + ",\"dispatchAccepted\":" + tapped + "}");
            if (tapped) {
                // Record the handling verdict for the log. Nothing is drawn.
                noteAdCloseDispatched(s);
                Thread.sleep(1200L);
            }
            return tapped;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Taps a Pangle reward ad's close X when it is on screen.
     *
     * Pangle renders the X as an unlabeled, non-clickable view in the top-right
     * (tt_video_ad_close_layout wraps it). The generic close scan refuses
     * non-clickable nodes, so a Pangle ad that is already past its reward stayed in
     * front and the benefit scan failed three rounds in a row on 11-08. Tap the
     * observed top-right control directly; the reward is already granted by then.
     *
     * Does nothing when no Pangle container is present.
     */
    public static void tapPangleCloseIfPresent(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty() || !hasPangleContainer(nodes)) {
                return;
            }
            a.A close = findTopRightClose(nodes, deviceScreenWidth(s), deviceScreenHeight(s));
            if (close == null) {
                return;
            }
            boolean tapped = s.m(close.a(), close.b(), "com.dubox.drive");
            android.util.Log.i("TBHelper", "event pangle_close_tapped {\"centerX\":"
                    + close.a() + ",\"centerY\":" + close.b()
                    + ",\"dispatchAccepted\":" + tapped + "}");
            if (tapped) {
                noteAdCloseDispatched(s);
                Thread.sleep(1200L);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort
        }
    }

    /**
     * Returns the exact Pangle close node (tt_video_ad_close_layout), if present.
     *
     * The generic close matcher sometimes picks a neighbouring control first and
     * only reaches the real X on a second pass, which is visible on the device as
     * "the X is pressed twice, once below and then in place". Preferring this node
     * keeps it to a single tap.
     */
    public static a.A findPangleCloseNode(List<a.A> nodes) {
        if (nodes == null) {
            return null;
        }
        a.A fallback = null;
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (!node.c.contains("tt_video_ad_close_layout")) {
                continue;
            }
            // Prefer the tappable wrapper, but accept the inner image as a
            // fallback so a creative that marks only the child still closes.
            if (node.f) {
                return node;
            }
            if (fallback == null && node.a() > 0 && node.b() > 0) {
                fallback = node;
            }
        }
        return fallback;
    }

    /**
     * Screen width in the same coordinate space taps use.
     *
     * `Resources.getDisplayMetrics()` is not enough on its own: it reports the APP
     * area, which some devices shrink for a navigation bar or a taskbar. A tap
     * position computed from that would be short by the inset height, and the helper
     * runs on many phones - 3-button, 2-button and gesture navigation all exist.
     *
     * MEASURED 2026-12-09 on the two test devices:
     *   Motorola Edge 30  physical 1080x2400, gesture navigation
     *   Samsung A55       physical 1080x2340, 3-button navigation (app area equal)
     *
     * `WindowManager.getMaximumWindowMetrics()` returns the full display on all of
     * them, which is what `input tap` and `dispatchGesture` address. Fall back to the
     * resources metrics only when that API is unavailable.
     */
    private static int deviceScreenWidth(Context c) {
        int[] full = displaySize(c);
        if (full[0] > 0) {
            return full[0];
        }
        try {
            a.d d = a.d.b(c);
            if (d != null && d.e > 0) {
                return d.e;
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        // Last resort: the app area from the live resources. It can be shorter
        // than the full display, but it is this phone's real width, so scaled
        // anchors stay on the right axis. The old literal 1080 put every tap
        // in the wrong place on a 720- or 1440-wide phone.
        try {
            android.util.DisplayMetrics dm = c.getResources().getDisplayMetrics();
            if (dm != null && dm.widthPixels > 0) {
                return dm.widthPixels;
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        return 1;
    }

    /** Screen height in the tap coordinate space. See {@link #deviceScreenWidth}. */
    private static int deviceScreenHeight(Context c) {
        int[] full = displaySize(c);
        if (full[1] > 0) {
            return full[1];
        }
        try {
            a.d d = a.d.b(c);
            if (d != null && d.f > 0) {
                return d.f;
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        try {
            android.util.DisplayMetrics dm = c.getResources().getDisplayMetrics();
            if (dm != null && dm.heightPixels > 0) {
                return dm.heightPixels;
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        return 1;
    }

    /**
     * Full display size via WindowManager, or {0,0} when it cannot be read.
     *
     * Bounds are intersected across every metric source that works, so a device
     * reporting a smaller app area through one API still yields the full size when
     * another API knows it. Navigation mode does not matter here: the maximum
     * metrics exclude only real hardware cutouts, never the navigation bar.
     *
     * The result is normalised to PORTRAIT (width < height), because every measured
     * anchor in this file was taken on a portrait screen. TeraBox itself is portrait
     * locked, but a phone that reports the metrics rotated - or a foldable mid-fold -
     * would otherwise scale the chest position onto the wrong axis.
     */
    private static int[] displaySize(Context c) {
        int w = 0;
        int h = 0;
        try {
            android.view.WindowManager wm =
                    (android.view.WindowManager) c.getSystemService(Context.WINDOW_SERVICE);
            if (wm != null) {
                if (android.os.Build.VERSION.SDK_INT >= 30) {
                    android.view.WindowMetrics m = wm.getMaximumWindowMetrics();
                    if (m != null) {
                        android.graphics.Rect b = m.getBounds();
                        if (b != null && b.width() > 0 && b.height() > 0) {
                            w = b.width();
                            h = b.height();
                        }
                    }
                }
                if (w <= 0 || h <= 0) {
                    android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
                    android.view.Display d = wm.getDefaultDisplay();
                    if (d != null) {
                        d.getRealMetrics(dm);
                        if (dm.widthPixels > 0 && dm.heightPixels > 0) {
                            w = dm.widthPixels;
                            h = dm.heightPixels;
                        }
                    }
                }
            }
        } catch (RuntimeException ignored) {
            // fall through to {0,0}
        }
        if (w > 0 && h > 0 && w > h) {
            int t = w;
            w = h;
            h = t;
        }
        return new int[]{w, h};
    }

    public static boolean isHostLoadingDialog(List<a.A> nodes) {
        return ScreenClassifier.hostLoadingDialog(nodes);
    }

    /**
     * True when the helper has scanned for the benefits entry this many times
     * without finding it, which happens when TeraBox is parked on another page
     * (the Gold centre or a web view). The caller then restarts TeraBox instead of
     * burning the round.
     *
     * Two chances rather than one: a live batch showed the first restart firing at
     * step 12 and still failing, because the relaunch restored the same web view.
     * That relaunch now clears the task, but a second attempt costs nothing and
     * reliability matters more than the few seconds it takes.
     *
     * Exact comparisons, not >=, so each restart fires once instead of repeating
     * on every later step.
     *
     * @param step how many scan steps have already failed in this attempt
     */
    public static boolean shouldRestartHostForBenefits(int step) {
        return step == 12 || step == 20;
    }

    /**
     * Extra budget granted while a Pangle/ByteDance reward ad is openly counting
     * down toward its reward.
     *
     * Those creatives show a ticker that starts above two minutes ("242s" was seen
     * on 11-08). The 120s budget expired mid-countdown, the round was declared
     * timed out, and the still-playing ad then failed the next two rounds because
     * every benefit-open attempt ran into it. Waiting is the correct answer: the
     * ad is healthy, it simply has not reached the reward yet.
     */
    private static final long COUNTDOWN_BUDGET_EXTRA_MS = 180000L;

    private static long countdownSeenAt = 0L;

    /** Records that a live reward countdown is on screen for this round. */
    public static void markRewardCountdownSeen() {
        countdownSeenAt = System.currentTimeMillis();
    }

    /** Clears the countdown marker. Call once per round. */
    public static void resetRewardCountdown() {
        countdownSeenAt = 0L;
        // A new ad must be sampled immediately, even if another ad just ended.
        lastRewardCountdownSampleAt = 0L;
    }

    /**
     * True when the snapshot itself carries a live reward countdown.
     *
     * This is the missing half of `ad_encountered_while_opening`. The worker's ad
     * predicate in smali only matches SDK class-name markers
     * (`video-container`, `playable`, `adview`, `tt_video_reward`, ...). A creative
     * that draws its countdown in an ordinary `Navigate` activity has none of
     * those, so the predicate said "no ad" while the ad was visibly playing.
     *
     * Measured live on 0.9.259, 2026-12-04 13:58:05-13:58:18, sampling the device:
     *
     *   ad_encountered_while_opening  activeWindowClass=com.dubox.drive.ui.Navigate
     *     firstPackage=com.dubox.drive  nodeCount=38
     *     candidates="... TextView '19s left to be rewarded' ..."
     *   (six consecutive scans, countdown 19s -> 17s -> 14s -> 11s -> 9s -> 6s)
     *
     * The same window was scored as `benefit_dialog_unavailable` three times and
     * failed rounds 1, 2 and 3, while the ad counted down toward a real reward.
     * `AdPatternTrace` already reads this text, but the ad-open path never called
     * it, so `rewardCountdownActive()` stayed false.
     *
     * Only text that explicitly mentions the reward is accepted, via
     * {@link AdCountdownProbe}, so a CTA timer can never be mistaken for one.
     *
     * @return the remaining seconds, or -1 when the snapshot has no countdown
     */
    public static int rewardCountdownInSnapshot(List<a.A> nodes) {
        int remaining = AdCountdownProbe.fromSnapshot(nodes);
        if (remaining >= 0) {
            markRewardCountdownSeen();
        }
        return remaining;
    }

    /**
     * True when the snapshot carries a live reward countdown.
     *
     * Expressed as a boolean so the smali call site uses `if-eqz`, which reads
     * unambiguously, instead of a zero-comparison on the raw seconds.
     *
     * Why that matters, and the corrected history: an earlier revision wrote
     * `if-gez v0, :ad_check_not_countdown` to mean "no countdown (-1) -> skip
     * this block". `if-gez` means "if GREATER OR EQUAL to zero", so that branch
     * was taken only when a countdown WAS present - the exact opposite. On a real
     * ad-free screen `v0` is -1, the branch was not taken, and the caller scored
     * the screen as an ad, which is what produced the "home dashboard is an ad"
     * and "ad does not progress" failures.
     *
     * Verified on 0.9.290, 2026-12-04 17:51:45, by running all four zero
     * comparisons on -1 in an isolated class with no accessibility data:
     *
     *   cmp_probe {"value":-1,"ltz":true,"gez":false,"gtz":false,"lez":true}
     *
     * which matches the Dalvik reference exactly (if-ltz: v < 0, if-gez: v >= 0,
     * if-gtz: v > 0, if-lez: v <= 0). There is no compiler defect to work around;
     * the opcode was simply misread.
     *
     * @return true when any visible node names the reward and a countdown
     */
    public static boolean rewardCountdownOnScreen(List<a.A> nodes) {
        int remaining = AdCountdownProbe.fromSnapshot(nodes);
        if (remaining < 0) {
            return false;
        }
        markRewardCountdownSeen();
        return true;
    }

    /** True when a countdown was seen in this round and it is still recent. */
    public static boolean rewardCountdownActive() {
        return countdownSeenAt != 0L
                && System.currentTimeMillis() - countdownSeenAt < COUNTDOWN_BUDGET_EXTRA_MS;
    }

    /**
     * True when the current ad started too recently for a timeout to be meaningful.
     *
     * The round deadline is set once per round, but a round may take a second
     * attempt, and that attempt inherits whatever budget the first one left behind.
     * When the first attempt used it all, the retry was declared timed out 0.04
     * seconds after its ad began and the round failed with the retry never actually
     * running - a guaranteed failure, which is the one thing that must not happen.
     *
     * The attempt count is bounded elsewhere, so granting this room cannot stretch a
     * round indefinitely.
     *
     * @param adStartedAt when the current ad began; 0 when none is playing
     */
    public static boolean adTooYoungToTimeOut(long adStartedAt) {
        return AdTimingPolicy.tooYoungForTimeout(adStartedAt, System.currentTimeMillis());
    }

    /**
     * How long a round may run before it is declared timed out.
     *
     * A shorter budget was trialled to cut the ~118s that timed-out rounds take,
     * but it was removed: shortening this can only help speed, and it risks
     * cutting a round off before the reward lands. The batch data says the full
     * budget already protects the reward - run4 and run5 had 11 timed-out rounds
     * between them and **zero** failures. Trading that for a few seconds is not
     * worth it.
     *
     * Left as a helper rather than an inline constant so the value stays in one
     * readable place if it ever needs revisiting.
     */
    public static long roundDeadlineMs(int round) {
        // A Pangle/ByteDance reward creative can keep the screen on a plain
        // countdown and reveal its X well past two minutes: on 11-08 one showed
        // "13s" at the 33s gate, then only exposed tt_video_ad_close_layout at
        // 184s. The 120s budget cut that healthy ad off, and the ad then caused
        // three failed rounds in a row. Extend the budget whenever a Pangle reward
        // container or a live countdown is on screen.
        return AdTimingPolicy.roundDeadlineMs(
                rewardCountdownActive(), isPangleAdRecent(), isVungleCloseRecent());
    }

    /**
     * Upper bound for a single ad-watch sleep.
     *
     * This used to be a flat 120s (plus a 15s end-card grace), which silently
     * capped the watch loop below the round budget: a Pangle ad that shows its X
     * at 184s was abandoned at 120s no matter what roundDeadlineMs returned, and
     * the still-playing ad then failed the next rounds. The cap now follows the
     * same rule, so only a live Pangle/countdown ad gets the longer window;
     * ordinary ads keep the original 120s/135s limits.
     */
    public static long adWatchCapMs(int round) {
        // Upper bound for one watch-loop sleep. A long bound made the loop sleep
        // through most of the ad: the 23:00 r5 log shows a scan at 46s and then
        // nothing until no_approved_ad_close at 136s, so the X was never looked
        // for in a ~90s window. Keeping the slice short only changes how often the
        // screen is re-read; the round budget still decides when to give up.
        return AdTimingPolicy.watchPollSliceMs();
    }

    /**
     * Smallest wait the ad-watch loop may hand to its cancellable sleep.
     *
     * `La/t;->o(J)` waits at most one poll slice, but the subtraction can land at
     * or below zero: no ad start time yet, or a loop that has already spent the
     * slice scanning. It used to pass that zero straight to `m(J)`, which then
     * returned without sleeping. Measured 2026-12-03 on the Motorola device, the
     * ad_loading phase of one attempt reported scanCount=1264 and scanNodes=95928
     * in 6.0s - about 200 accessibility scans per second on the worker thread while
     * the creative was still loading. Ad-watch scanning is paced in
     * PerfProfiler, but only in the "ad_watch" phase, so the loading phase was an
     * unpaced busy loop.
     *
     * Flooring at 250ms matches the sleep granularity `m(J)` already uses.
     */
    public static final long WATCH_WAIT_FLOOR_MS = 250L;

    /** Single source for the floor hard-coded at `La/t;->o(J)` call site. */
    public static long watchWaitFloorMs() {
        return WATCH_WAIT_FLOOR_MS;
    }

    /**
     * Restarts TeraBox from a clean home screen.
     *
     * Killing it and relaunching through the launcher is not enough: Android
     * restores the last task, so if TeraBox was parked in a web view (the gift
     * card page, for example) it comes straight back to that page and the benefits
     * entry still cannot be found. Observed in a live batch - the restart fired at
     * step 12 exactly as intended, yet the scan kept failing all the way to step
     * 26 because the web view was restored each time.
     *
     * So the relaunch uses an explicit intent with CLEAR_TASK, which drops the
     * restored back stack and lands on TeraBox's own main screen.
     */
    public static void restartHost(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        android.util.Log.i("TBHelper", "event benefit_entry_host_restarting {}");
        try {
            s.t(2); // HOME, because a foreground app cannot be killed
            Thread.sleep(800L);
            android.app.ActivityManager am = (android.app.ActivityManager)
                    s.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                am.killBackgroundProcesses("com.dubox.drive");
            }
            Thread.sleep(500L);
            if (!launchHostCleanTask(s)) {
                RewardAccessibilityService.s(s); // fall back to the normal launch
            }
            Thread.sleep(2500L);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort
        }
    }

    /*
     * There is deliberately no "kill the store" helper here.
     *
     * Android 14 made ActivityManager.killBackgroundProcesses a no-op for any package
     * other than the caller's own, and this app targets SDK 35. Measured on 09-30: the
     * store sat on 197MB after roughly twenty store-close attempts during the morning
     * batch, and a kill issued from the helper left TeraBox's pid untouched while the
     * same call from adb shell (which is exempt) ended it immediately. The store visit
     * ends because of the launch intent that brings TeraBox back, not because of the
     * kill that the existing code still asks for.
     *
     * Nothing is lost by leaving the store running: it is a cached process, so it is
     * first in line when Android needs the memory back.
     */

    /**
     * Ends the TeraBox process through Settings' own force-stop button.
     *
     * This is the only way an app can actually stop another app on Android 14+, where
     * killBackgroundProcesses became a no-op for other packages. Verified by hand on
     * 09-30 14:5x: TeraBox's pid went from 15206 to gone, and the force-stop button
     * turned disabled - which is the signal used here to confirm it worked.
     *
     * The deep link goes straight to TeraBox's own App info page, so no app list is
     * ever navigated.
     *
     * <p><b>Uninstall safety.</b> On this page the uninstall button sits directly
     * beside force-stop ({@code button3} at [378,2125][701,2287], {@code button4} at
     * [729,2125][1052,2287]), so a coordinate guess or a loose text match could
     * uninstall TeraBox. Nothing here guesses: a button is only tapped when its
     * resource id and its visible label agree with each other, and any node whose
     * label looks like uninstall is refused outright regardless of its id.
     *
     * @return true when TeraBox was confirmed stopped and relaunched
     */
    /**
     * Force-stops the Play Store through Settings, the only way that works.
     *
     * `ActivityManager.killBackgroundProcesses` is a no-op since Android 14 (see the note
     * on restartHost), so the store close in RewardAccessibilityService never actually
     * killed anything - it logged `killed:"true"` while the store stayed in front. That is
     * why rounds that landed on the store kept timing out: the ad only reveals its X after
     * the store is gone, so a store that never closed left the round with no control at
     * all. run1-5 had 25 store entries and 35 timeouts.
     *
     * Same mechanism as forceStopHost, pointed at com.android.vending. Returns true only
     * when the button went disabled, which is the real "it is stopped" signal.
     */
    public static boolean forceStopPlayStore(Object service) {
        return forceStopPackage(service, "com.android.vending");
    }

    /**
     * Force-stops any package through Settings, the only way that works.
     *
     * The store path was hardcoded to com.android.vending while the caller
     * (closeStoreIfForeground) also accepts Samsung Internet and Chrome for "Shop Now"
     * landing pages. Those matched, went to the same :close_store_confirmed label, and
     * then this only killed the Play Store - so the browser stayed in front and the round
     * sat there until no_approved_ad_close at 135s and a TeraBox force restart
     * (1113-run8 round 1: sbrowser opened 0.7s after the X was accepted, then 96s of
     * silence).
     */
    public static boolean forceStopPackage(Object service, String pkg) {
        if (!(service instanceof RewardAccessibilityService) || pkg == null || pkg.isEmpty()) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            Intent info = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS",
                    android.net.Uri.parse("package:" + pkg));
            info.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            info.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TASK);
            s.startActivity(info);
            if (!awaitSettingsOpen(s, 12000L)) {
                log("store_force_stop_failed", "app info did not open");
                return false;
            }
            // Condition-based waits, same reasoning as forceStopHost: the fixed
            // delays always cost the worst case even on a fast redraw.
            final RewardAccessibilityService svc = s;
            awaitCondition(1200L, 150L, new Condition() {
                public boolean holds() {
                    return findForceStopButton(svc) != null;
                }
            });
            a.A button = findForceStopButton(s);
            if (button == null) {
                log("store_force_stop_failed", "force stop button not found");
                leaveSettings(s);
                return false;
            }
            if (!button.g) {
                android.util.Log.i("TBHelper", "event store_force_stop_not_needed {}");
                leaveSettings(s);
                return true;
            }
            tapNodeOrBlind(s, button);
            awaitCondition(1200L, 150L, new Condition() {
                public boolean holds() {
                    return findForceStopConfirm(svc) != null;
                }
            });
            a.A confirm = findForceStopConfirm(s);
            if (confirm != null) {
                tapNodeOrBlind(s, confirm);
                awaitCondition(1500L, 150L, new Condition() {
                    public boolean holds() {
                        a.A b = findForceStopButton(svc);
                        return b != null && !b.g;
                    }
                });
            }
            a.A after = findForceStopButton(s);
            boolean stopped = after != null && !after.g;
            android.util.Log.i("TBHelper",
                    "event store_force_stopped {\"stopped\":" + stopped
                            + ",\"package\":\"" + pkg + "\"}");
            if (stopped && "com.android.vending".equals(pkg)) {
                // Arm the hosted-page check: the store's page can survive the kill
                // inside TeraBox's WebView and reappear within seconds.
                noteStoreForceStopped();
            }
            leaveSettings(s);
            return stopped;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    public static boolean forceStopHost(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (stopped(s)) {
            return false;
        }
        try {
            Intent info = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS",
                    android.net.Uri.parse("package:com.dubox.drive"));
            info.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            info.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TASK);
            s.startActivity(info);
            if (!awaitSettingsOpen(s, 15000L)) {
                if (stopped(s)) {
                    return false;
                }
                log("host_force_stop_failed", "app info did not open");
                return false;
            }
            if (stopped(s)) {
                return false;
            }
            // Wait for Settings to draw the button instead of padding a fixed
            // 1.5s. The timeout is the old delay, so a slow redraw behaves the
            // same; a fast one returns immediately.
            final RewardAccessibilityService svc = s;
            awaitCondition(1500L, 150L, new Condition() {
                public boolean holds() {
                    return findForceStopButton(svc) != null;
                }
            });

            a.A button = findForceStopButton(s);
            if (button == null) {
                log("host_force_stop_failed", "force stop button not found");
                leaveSettings(s);
                return false;
            }
            // Already stopped: Settings disables the button when nothing is running.
            if (!button.g) {
                android.util.Log.i("TBHelper", "event host_force_stop_not_needed {}");
                leaveSettings(s);
                return true;
            }
            tapNodeOrBlind(s, button);
            android.util.Log.i("TBHelper", "event host_force_stop_tapped {\"x\":"
                    + button.a() + ",\"y\":" + button.b() + "}");
            // Same for the confirmation dialog. Motorola's dialog can take
            // longer than the old fixed 1.5s to appear, so allow 4s here while
            // still returning as soon as it is there.
            awaitCondition(4000L, 150L, new Condition() {
                public boolean holds() {
                    return findForceStopConfirm(svc) != null;
                }
            });

            a.A confirm = findForceStopConfirm(s);
            if (confirm == null) {
                log("host_force_stop_failed", "confirm button not found");
                leaveSettings(s);
                return false;
            }
            tapNodeOrBlind(s, confirm);
            // Confirmed by the button going disabled, not by the tap being
            // accepted, so poll for that exact state.
            awaitCondition(2500L, 150L, new Condition() {
                public boolean holds() {
                    a.A b = findForceStopButton(svc);
                    return b != null && !b.g;
                }
            });

            // Confirmed by the button going disabled, not by the tap being accepted.
            a.A after = findForceStopButton(s);
            boolean stopped = after != null && !after.g;
            android.util.Log.i("TBHelper",
                    "event host_force_stopped {\"stopped\":" + stopped + "}");
            leaveSettings(s);
            if (!launchHostCleanTask(s)) {
                RewardAccessibilityService.s(s);
            }
            // The relaunch always needs a moment before the home screen exists;
            // awaiting the account line below already covers readiness, so keep
            // only a short settle instead of a blind 3.5s.
            awaitCondition(1200L, 150L, new Condition() {
                public boolean holds() {
                    return !accountIdFromNodes(svc.F()).isEmpty();
                }
            });
            boolean ready = awaitAccountLine(s, 25000L);
            android.util.Log.i("TBHelper",
                    "event host_force_stop_relaunched {\"ready\":" + ready + "}");
            return stopped && ready;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            log("host_force_stop_failed", "exception");
            return false;
        }
    }

    private static final String SETTINGS_PKG = "com.android.settings";

    /** Known OEM packages that host the App info / Force stop screen. */
    static final String[] SETTINGS_PACKAGES = {
        "com.android.settings",
        "com.miui.securitycenter",
        "com.oplus.battery",
        "com.coloros.safecenter",
        "com.vivo.permissionmanager",
        "com.iqoo.secure"
    };

    static boolean isSettingsPackage(String pkg) {
        if (pkg == null || pkg.isEmpty()) {
            return false;
        }
        for (String known : SETTINGS_PACKAGES) {
            if (known.equals(pkg)) {
                return true;
            }
        }
        return false;
    }

    /** Prefers native accessibility node click when clickable, falling back to coordinate tap. */
    private static boolean tapNodeOrBlind(RewardAccessibilityService s, a.A node) {
        if (s == null || node == null) {
            return false;
        }
        if (node.f && s.J(node)) {
            return true;
        }
        int x = node.a();
        int y = node.b();
        return x > 0 && y > 0 && s.tapBlind(x, y);
    }

    /** Waits until any OEM App info screen is open or the force-stop button appears. */
    private static boolean awaitSettingsOpen(final RewardAccessibilityService s,
                                             long timeoutMs) throws InterruptedException {
        return awaitCondition(timeoutMs, 150L, new Condition() {
            public boolean holds() {
                return stopped(s) || isSettingsPackage(s.o) || findForceStopButton(s) != null;
            }
        }) && !stopped(s);
    }

    /**
     * Waits for a condition to hold, polling at {@code intervalMs}.
     *
     * Replaces the fixed sleeps that used to pad {@link #forceStopHost}. Each
     * one waited the worst case even when Settings had already redrawn, which
     * cost nine seconds on every one of the 126 host restarts measured across
     * the 2026-11-24/25 captures. The timeout is kept at the old fixed value so
     * a slow device behaves exactly as before.
     *
     * @return true as soon as the condition holds, false on timeout
     */
    private static boolean awaitCondition(long timeoutMs, long intervalMs,
                                          Condition condition) throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (true) {
            if (condition.holds()) {
                return true;
            }
            if (System.currentTimeMillis() >= deadline) {
                return false;
            }
            Thread.sleep(intervalMs);
        }
    }

    /** A no-argument boolean test used by {@link #awaitCondition}. */
    private interface Condition {
        boolean holds();
    }

    /**
     * Labels of the force-stop button.
     *
     * 두 표기가 기기에 따라 다르다. 삼성/AOSP 는 "강제 중지", 모토로라
     * (Android 14, spa.SpaActivity) 는 "강제 종료" 다. 2026-11-25 Edge 30 에서
     * "강제 종료" 만 보여 버튼을 못 찾고 host_force_stop_failed 로 재시작을
     * 건너뛰었다.
     */
    static final String[] FORCE_STOP_LABELS = {
        "\uac15\uc81c \uc911\uc9c0", "\uac15\uc81c\uc911\uc9c0",
        "\uac15\uc81c \uc885\ub8cc", "\uac15\uc81c\uc885\ub8cc",
        "force stop", "force-stop"
    };

    /** Labels of the confirmation dialog's accept button. */
    static final String[] CONFIRM_LABELS = {
        "\ud655\uc778", "ok",
        "\uac15\uc81c \uc911\uc9c0", "\uac15\uc81c\uc911\uc9c0",
        "\uac15\uc81c \uc885\ub8cc", "\uac15\uc81c\uc885\ub8cc",
        "force stop"
    };

    /**
     * Labels that must never be tapped on the App info page.
     *
     * Uninstall sits next to force-stop in the same row, so it is named explicitly and
     * refused before any id is even considered.
     */
    static final String[] FORBIDDEN_LABELS = {
        "\uc0ad\uc81c", "\uc81c\uac70", "uninstall", "\uc5ec\uc5d0\uc11c \uc0ad\uc81c",
        "\uc5f0\uacb0 \ud574\uc81c", "disable", "\uc0ac\uc6a9 \uc911\uc9c0", "\uc0ac\uc6a9\uc911\uc9c0"
    };

    /**
     * Whether a label may be tapped on the App info page.
     *
     * Deliberately a separate, testable check: getting this wrong uninstalls TeraBox.
     */
    static boolean isForbiddenAppInfoLabel(String label) {
        if (label == null) {
            return false;
        }
        String t = label.trim().toLowerCase();
        for (String bad : FORBIDDEN_LABELS) {
            if (t.equals(bad.toLowerCase())) {
                return true;
            }
        }
        return false;
    }

    /**
     * Whether this is the force-stop button.
     *
     * Requires the resource id and the label to agree. Either one alone is not enough:
     * the ids on this page are button1/button3/button4 for open/uninstall/force-stop,
     * which are easy to confuse, and the labels alone would be at the mercy of
     * wording.
     */
    static boolean isForceStopButton(String resourceId, String label) {
        if (resourceId == null || !resourceId.endsWith("/button4")) {
            return false;
        }
        if (isForbiddenAppInfoLabel(label)) {
            return false;
        }
        return matchesDialogRow(label, FORCE_STOP_LABELS);
    }

    /**
     * The force-stop control on the App info page, or null when it is not there.
     *
     * Two Settings layouts exist in the fleet:
     *
     *  - AOSP/Samsung: the row carries {@code android:id/button4} and the id
     *    alone identifies the control.
     *  - Motorola (spa.SpaActivity, Android 14): the three actions (Open /
     *    Uninstall / Force stop) are anonymous {@code android.view.View}s with
     *    NO resource id at all, and the label nodes ("강제 종료") are
     *    {@code clickable=false} siblings drawn inside them. Verified on the
     *    Edge 30:
     *
     *        View     clickable=true  enabled=true  [706,1104][1031,1406]
     *        TextView clickable=false enabled=true  [739,1252][998,1344]  "강제 종료"
     *
     *    Matching on the id can never find it there, which is why 2026-11-25
     *    logged {@code host_force_stop_failed detail="force stop button not
     *    found"} and skipped the restart.
     *
     * So when the id lookup fails, find the force-stop label and return the
     * smallest clickable node that contains it — that is the real button on
     * Motorola, while on AOSP it simply returns the label again.
     * Forbidden labels ("제거"/uninstall) are checked first so the adjacent
     * Uninstall action can never be chosen.
     */
    private static a.A findForceStopButton(RewardAccessibilityService s) {
        List<a.A> nodes = settingsNodes(s);
        for (a.A node : nodes) {
            if (node == null || !node.h || node.a() <= 0 || node.b() <= 0) {
                continue;
            }
            if (isForceStopButton(node.c, text(node))) {
                return node;
            }
        }
        // Label fallback for layouts without resource ids.
        a.A label = null;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String text = text(node);
            if (isForbiddenAppInfoLabel(text)) {
                continue;
            }
            if (matchesDialogRow(text, FORCE_STOP_LABELS)) {
                label = node;
                break;
            }
        }
        if (label == null) {
            return null;
        }
        a.A container = smallestClickableContainer(nodes, label);
        return container != null ? container : label;
    }

    /**
     * The smallest clickable node whose bounds contain {@code inner}, or null.
     *
     * Motorola's App info page puts each action's label in a non-clickable
     * TextView and the tap target in an anonymous sibling View that encloses
     * it. Choosing the tightest container avoids returning a whole-row or
     * whole-screen clickable when a closer one exists.
     */
    static a.A smallestClickableContainer(List<a.A> nodes, a.A inner) {
        if (nodes == null || inner == null) {
            return null;
        }
        a.A best = null;
        long bestArea = Long.MAX_VALUE;
        for (a.A n : nodes) {
            if (n == null || !n.h || !n.f) {
                continue;
            }
            if (n.i > inner.i || n.j > inner.j || n.k < inner.k || n.l < inner.l) {
                continue;
            }
            long area = (long) (n.k - n.i) * (n.l - n.j);
            if (area > 0 && area < bestArea) {
                bestArea = area;
                best = n;
            }
        }
        return best;
    }

    /**
     * The accept button of the force-stop confirmation dialog, or null.
     *
     * The dialog must identify itself first. Its accept button is android:id/button1,
     * and on the page underneath button1 is "Open" - so tapping on the id alone could
     * press the wrong control if the dialog never appeared.
     */
    private static a.A findForceStopConfirm(RewardAccessibilityService s) {
        List<a.A> nodes = settingsNodes(s);
        boolean isDialog = false;
        for (a.A node : nodes) {
            if (node == null || node.c == null) {
                continue;
            }
            if (node.c.endsWith("/alertTitle")
                    && matchesDialogRow(text(node), FORCE_STOP_LABELS)) {
                isDialog = true;
                break;
            }
        }
        // Motorola (spa.SpaActivity) has no alertTitle/button1 ids at all. Its
        // dialog is titled "강제로 종료하시겠습니까?" with "취소"/"확인" buttons,
        // verified on the Edge 30. Detect it by that title fragment and accept
        // only a confirm label, never 취소.
        if (!isDialog) {
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String t = text(node);
                String lower = t.toLowerCase(java.util.Locale.ROOT);
                boolean koConfirm = t.contains("\uac15\uc81c")
                        && (t.contains("\uc885\ub8cc") || t.contains("\uc911\uc9c0"))
                        && (t.contains("?") || t.contains("\uae4c") || t.contains("\uc624\ub958"));
                boolean enConfirm = lower.contains("force stop")
                        && (lower.contains("?") || lower.contains("misbehave"));
                if (koConfirm || enConfirm) {
                    isDialog = true;
                    break;
                }
            }
        }
        if (!isDialog) {
            return null;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || node.a() <= 0 || node.b() <= 0) {
                continue;
            }
            String label = text(node);
            // Id path (AOSP). The id alone is not trusted: on the page
            // underneath button1 is "Open".
            if (node.c != null && node.c.endsWith("/button1")
                    && !isForbiddenAppInfoLabel(label)
                    && matchesDialogRow(label, CONFIRM_LABELS)) {
                return node;
            }
            // Label path (Motorola): the confirm button has no id. "취소" is
            // excluded by only accepting CONFIRM_LABELS.
            if (matchesDialogRow(label, CONFIRM_LABELS)
                    && !isForbiddenAppInfoLabel(label)) {
                return smallestClickableContainer(nodes, node) != null
                        ? smallestClickableContainer(nodes, node) : node;
            }
        }
        return null;
    }

    /** Settings nodes, from the active window or as a foreign window across OEMs. */
    private static List<a.A> settingsNodes(RewardAccessibilityService s) {
        List<a.A> nodes = s.F();
        if (nodes != null && !nodes.isEmpty() && hasSettingsNode(nodes)) {
            return nodes;
        }
        String fg = s.o;
        if (fg != null && !fg.isEmpty()
                && !"com.dubox.drive".equals(fg)
                && !"com.dualcore.teracookie".equals(fg)) {
            List<a.A> active = s.readForeignWindow(fg);
            if (active != null && !active.isEmpty()) {
                return active;
            }
        }
        for (String pkg : SETTINGS_PACKAGES) {
            List<a.A> foreign = s.readForeignWindow(pkg);
            if (foreign != null && !foreign.isEmpty()) {
                return foreign;
            }
        }
        return nodes != null ? nodes : java.util.Collections.<a.A>emptyList();
    }

    private static boolean hasSettingsNode(List<a.A> nodes) {
        for (a.A node : nodes) {
            if (node != null && isSettingsPackage(node.a)) {
                return true;
            }
        }
        return false;
    }

    /** Leaves the Settings page so the phone is not left sitting in Settings. */
    private static void leaveSettings(RewardAccessibilityService s)
            throws InterruptedException {
        s.performGlobalAction(
                android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
        Thread.sleep(1200L);
    }

    /** Rewarded rounds between forced TeraBox task resets. */
    private static final int ROUNDS_PER_HOST_RESTART = 50;
    private static final String KEY_SINCE_RESTART = "rounds_since_host_restart";

    /**
     * Restarts TeraBox every {@link #ROUNDS_PER_HOST_RESTART} credited rounds as
     * preventive maintenance. This is based on a persisted round counter, NOT
     * an observed low-memory threshold in the running process.
     *
     * TeraBox does not release what a long batch builds up. Measured on 09-30 after
     * about nine hours of rounds: 755MB in use with 280MB of it native, and 22
     * Activity objects still on its heap while only one screen was actually open.
     * Three times that day Android killed the helper for memory, and the
     * not-responding dialog that stopped the account switch came out of the same
     * pressure.
     *
     * Called at the end of a round, which is the one point where no ad is on screen
     * and the next thing to happen is opening the benefits page from home anyway.
     */
    private static void maybeRestartHostForMemory(RewardAccessibilityService s) {
        try {
            SharedPreferences p = a.g.s(s);
            if (p == null) {
                return;
            }
            int since = p.getInt(KEY_SINCE_RESTART, 0) + 1;
            if (since < ROUNDS_PER_HOST_RESTART) {
                p.edit().putInt(KEY_SINCE_RESTART, since).apply();
                return;
            }
            p.edit().putInt(KEY_SINCE_RESTART, 0).apply();
            android.util.Log.i("TBHelper",
                    "event host_periodic_reset {\"rounds\":" + since
                            + ",\"reason\":\"round_count_threshold\",\"memoryMeasured\":false}");
            // Force stop first: it is the only thing that actually gives the process
            // back. If Settings does not cooperate, clearing the task still releases
            // the screens TeraBox is holding.
            if (!forceStopHost(s)) {
                resetHostTask(s);
            }
        } catch (RuntimeException ignored) {
            // housekeeping only; never break a run over this
        }
    }

    /**
     * Drops everything TeraBox is holding on screen and starts it again from home.
     *
     * This is as far as an app can go. Ending another app's process is not available:
     * Android 14 turned killBackgroundProcesses into a no-op for other packages, and
     * measured on 09-30 the call left TeraBox's pid unchanged while the same request
     * from adb shell ended it at once. What remains is clearing the task, which does
     * release real memory - the same 09-30 measurement went from 22 live Activity
     * objects to 13 and gave back 46MB.
     *
     * Home first, because a task reset while TeraBox is in front only reshuffles what
     * is on screen.
     *
     * @return true when TeraBox came back and its home screen is readable
     */
    public static boolean resetHostTask(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            s.t(2); // HOME
            Thread.sleep(1200L);
            if (!launchHostCleanTask(s)) {
                RewardAccessibilityService.s(s);
            }
            // awaitAccountLine checks the actual home screen in a bounded
            // loop; waiting a fixed 3s before checking wasted recovery time.
            Thread.sleep(600L);
            // The storage line is the last thing the home screen draws, so it standing
            // in for "ready" also proves the relaunch reached the right screen.
            boolean ready = awaitAccountLine(s, 20000L);
            android.util.Log.i("TBHelper",
                    "event host_task_reset {\"ready\":" + ready + "}");
            return ready;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            android.util.Log.i("TBHelper", "event host_task_reset_failed {}");
            return false;
        }
    }

    /**
     * Recovery for a genuinely expired ad only, never the normal reward path.
     *
     * On Android 14+ the old fallback's killBackgroundProcesses is a no-op for
     * other packages. A plain launcher intent then restores the stuck Vungle
     * WebView, and 0.9.198 showed the same X being tapped twice again during
     * this recovery. Prefer a clean task plus the actual home-screen check.
     */
    public static boolean recoverTimedOutAd(Object service) {
        if (service instanceof RewardAccessibilityService
                && stopped((RewardAccessibilityService) service)) {
            return false;
        }
        boolean homeReady = resetHostTask(service);
        if (service instanceof RewardAccessibilityService
                && stopped((RewardAccessibilityService) service)) {
            return false;
        }
        // A real 0.9.202 Vungle ad reappeared after CLEAR_TASK returned
        // homeReady=false. The old smali fallback tries
        // killBackgroundProcesses(), which is ineffective against another
        // app on Android 14+. Escalate ONLY on an expired, unverified
        // home recovery, and only once, to the existing identity-checked
        // Android Settings Force Stop implementation. It does not clear
        // TeraBox user data. Ordinary ads/credit settlement never call this.
        if (TimeoutRecoveryPolicy.shouldEscalateAfterCleanHome(true, homeReady, false)) {
            android.util.Log.i("TBHelper",
                    "event timeout_recovery_force_stop_started {"
                    + "\"reason\":\"home_not_confirmed\",\"expiredAd\":true}");
            boolean restored = forceStopHost(service);
            homeReady = restored;
            android.util.Log.i("TBHelper",
                    "event timeout_recovery_force_stop_result {\"homeReady\":"
                    + homeReady + ",\"alreadyEscalated\":true}");
        }
        android.util.Log.i("TBHelper", "event timeout_clean_task_recovery {\"homeReady\":"
                + homeReady + "}");
        return homeReady;
    }

    /**
     * Starts TeraBox with its task cleared so any restored web view or sub-page is
     * discarded.
     *
     * Uses the launcher intent the package manager supplies rather than a hand-built
     * explicit one: the explicit intent was rejected outright (logged as
     * host_clean_task_failed) while this is the form the app's own working launch
     * path uses. CLEAR_TASK is added on top of that path's flags so the restored
     * back stack is dropped, which a plain relaunch does not do.
     *
     * @return true when the intent was accepted
     */
    private static boolean launchHostCleanTask(Context context) {
        if (context instanceof RewardAccessibilityService && stopped((RewardAccessibilityService) context)) return false;
        try {
            Intent intent = context.getPackageManager()
                    .getLaunchIntentForPackage("com.dubox.drive");
            if (intent == null) {
                android.util.Log.i("TBHelper", "event host_clean_task_failed {\"detail\":\"no launch intent\"}");
                return false;
            }
            // 0x14200000 is what the existing launch path uses (NEW_TASK |
            // RESET_TASK_IF_NEEDED | CLEAR_WHEN_TASK_RESET).
            intent.addFlags(0x14200000);
            intent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TASK);
            context.startActivity(intent);
            android.util.Log.i("TBHelper", "event host_relaunched_clean_task {}");
            return true;
        } catch (RuntimeException e) {
            android.util.Log.i("TBHelper", "event host_clean_task_failed {\"detail\":\"rejected\"}");
            return false;
        }
    }

    /**
     * Records the run as having reached the full goal.
     *
     * TeraBox stops showing the "N/M" counter once the daily allowance is gone,
     * so the dashboard used to freeze at the last number it managed to read - 199
     * of 200, even though the allowance really was finished. Writing the full
     * count here makes the dashboard show 200/200 when the day is actually done.
     */
    public static void markDailyRewardComplete(Object service) {
        if (!(service instanceof Context)) {
            return;
        }
        try {
            SharedPreferences prefs = a.g.s((Context) service);
            prefs.edit()
                 .putString("reward_progress", "200/200")
                 .putLong("reward_progress_at", System.currentTimeMillis())
                 .putString(KEY_ALLOWANCE_DAY, today())
                 .apply();
        } catch (RuntimeException ignored) {
            // Display only: never let this break the run.
        }
    }

    /**
     * Whether TeraBox's own "allowance used up" ending was recorded today.
     *
     * Written only by {@link #markDailyRewardComplete}, which the worker calls on
     * the daily-done branch. It is therefore a direct observation, not an
     * inference from a missing counter: the counter also disappears at a stage
     * boundary mid-run, and no follow-up booking should ever be suppressed on
     * that alone.
     *
     * The 2026-12-03 Motorola run needed this because the single-account path
     * never marks the account spent, so {@link #bookOwedRounds} kept re-booking
     * empty follow-up runs after the day was already finished.
     */
    private static boolean allowanceDoneToday(Context context) {
        try {
            return today().equals(a.g.s(context).getString(KEY_ALLOWANCE_DAY, ""));
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static final String KEY_ALLOWANCE_DAY = "allowance_done_day";

    /**
     * How long to keep confirming the store stayed in the foreground before
     * killing it and going back to TeraBox.
     *
     * This wait exists to filter a transient foreground change: re-checking the
     * same package after a pause proves the store really opened. It was 10
     * seconds, which is far longer than that check needs and it landed on the
     * critical path - measured across 45 rounds, ads that route through the store
     * closed at a median of 47.3s while ads that close directly finished at 38.7s.
     *
     * The store visit is not what earns the reward: direct-close rounds collect it
     * at 38.7s without ever opening the store. The store tap is only how these
     * particular ads can be dismissed. So the confirmation only has to be long
     * enough to rule out a flicker, and 3s does that.
     *
     * Watch `progress_after advanced` if this is tuned further: a round that does
     * not advance retries rather than failing outright, so a regression shows up
     * as extra attempts before it ever shows up as a failed round.
     */
    public static long storeSettleMs() {
        return 3000L;
    }

    /**
     * How long to wait before retrying a benefits-page open that found an empty tree.
     *
     * Measured live on the device 2026-12-04 12:20:19-12:20:26 (0.9.252), watching
     * the screen every 1.5s rather than reading a finished log:
     *
     *   12:20:19.381 ad_encountered_while_opening nodeCount=0 firstPackage=""
     *   12:20:21.703 benefit_dialog_unavailable round=1 attempt=1
     *   12:20:22.063 ad_encountered_while_opening nodeCount=0
     *   12:20:24.087 benefit_dialog_unavailable round=1 attempt=2
     *   12:20:24.422 ad_encountered_while_opening nodeCount=0
     *   12:20:26.460 benefit_dialog_unavailable round=1 attempt=3
     *   12:20:26.484 round_failed round=1
     *
     * `nodeCount=0` with an empty `firstPackage` means the accessibility tree had
     * not been re-read yet - TeraBox was still painting. The three attempts were
     * 2.4s apart, so all three hit the same unfilled tree and the round failed
     * without a single real look at the page. The next round (12:20:41) found the
     * page immediately once the tree existed.
     *
     * A bounded wait before the retry fixes that without slowing the normal path:
     * only an EMPTY tree waits.
     */
    /**
     * Waits briefly before retrying a round whose benefits page was not readable.
     *
     * MEASURED LIVE, 0.9.310, 2026-12-07 04:19:43 on the Motorola Edge 30. Round
     * 201 completed at 04:19:43.361 and the next round decided it could not read
     * the page at 04:19:43.434 - 73 ms later. Rounds 202, 203 and 204 then failed
     * in 152, 163 and 145 ms, each with three attempts that never reached
     * `resource_clicked watch`:
     *
     *   04:19:43.469 prepare_ad round=202 attempt=1 wallMs=42 scanNodes=308
     *   04:19:43.514 prepare_ad round=202 attempt=2 wallMs=45 scanNodes=308
     *   04:19:43.548 prepare_ad round=202 attempt=3 wallMs=33 scanNodes=154
     *   04:19:43.557 round_failed round=202
     *
     * `scanNodes=308` is two scans of a 154-node tree, so the tree was NOT empty -
     * the empty-tree wait in the caller therefore does not fire. The tree was the
     * post-claim screen: TeraBox had cleared the benefits page to redraw it after
     * the reward, and the helper read that transient state three times without a
     * single pause. Three consecutive failures then ended the run and handed the
     * account over ("reason":"not_spent", account_spent_snapshot progress="")
     * although the account had 101 rounds of allowance left.
     *
     * Of 262 round transitions in that run this shape occurred once, so it is rare
     * but fatal: it costs a whole account, not one round.
     *
     * Why a pause and not a longer attempt budget: the page does come back on its
     * own - round 205 onwards reads it normally in the same run - so the helper does
     * not need another attempt, it needs to stop hammering a screen that is mid
     * redraw. 1200 ms is longer than the 414-457 ms gap that every healthy
     * transition shows and shorter than the 2.5 s the empty-tree case already pays.
     *
     * Only the "tree was non-empty but not the benefits page" branch calls this, so
     * a genuine no-fill or a real ad still fails at full speed.
     */
    public static void pauseBeforeBenefitsRetry() {
        try {
            Thread.sleep(1200L);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    public static long emptyTreeRetryMs() {
        return 2500L;
    }

    /**
     * True when the last benefits open saw no accessibility nodes at all.
     *
     * The caller uses this to wait {@link #emptyTreeRetryMs()} and re-scan once
     * instead of spending an attempt on a tree the framework had not filled yet.
     * It never delays a real page: a readable tree returns false.
     */
    /**
     * True when an "ad-like" surface is really the helper's OWN window.
     *
     * Measured live on 0.9.255, 2026-12-04 13:13:40, by sampling the device:
     *
     *   ad_encountered_while_opening
     *     firstPackage=com.dualcore.teracookie  firstClass=android.widget.FrameLayout
     *     nodeCount=52  candidates="... ringGauge ... rewardProgressCurrent=96 ...
     *                              round1 round5 round100 round300 ..."
     *
     * The helper's own dashboard was still in front because TeraBox had not
     * finished launching. The worker treated it as an ad blocking the benefits
     * page, three attempts 2.4s apart each logged `benefit_dialog_unavailable`,
     * and the round failed. The empty-tree wait cannot help: the tree was not
     * empty, it was the wrong window.
     *
     * `ScreenClassifier.bonusBagStopReason` already ignores the self package, but
     * the `ad_encountered_while_opening` decision had no such check.
     */
    public static boolean isOwnWindowOnly(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        boolean sawSelf = false;
        for (a.A node : nodes) {
            if (node == null || !node.h || node.a == null) {
                continue;
            }
            if ("com.dualcore.teracookie".equals(node.a)) {
                sawSelf = true;
                continue;
            }
            // One visible node from another package proves the screen is not ours.
            return false;
        }
        if (sawSelf) {
            // Rate-limited: a mis-wired caller must never be able to flood the
            // log. 0.9.256 emitted 267,435 of these in ~4 minutes because the
            // smali branch jumped back into the scan instead of returning.
            long now = System.currentTimeMillis();
            if (now - lastOwnWindowLogAt >= OWN_WINDOW_LOG_INTERVAL_MS) {
                lastOwnWindowLogAt = now;
                try {
                    android.util.Log.i("TBHelper",
                            "event own_window_ignored {}");
                } catch (RuntimeException ignored) {
                    // logging only
                }
            }
            // Returning false is not enough on its own. Measured on 0.9.257 at
            // 13:36:03: the caller took the false to mean "no benefits dialog"
            // and burned all three attempts in 60ms - three
            // benefit_dialog_unavailable lines in the same millisecond block -
            // because TeraBox had simply not come to the front yet.
            //
            // So wait here for a window that is NOT ours before letting the scan
            // decide. The budget matches the existing empty-tree wait and only
            // ever costs time when our own dashboard is on screen, which is a
            // transient launch state.
            waitForForeignWindow(OWN_WINDOW_WAIT_MS);
        }
        return sawSelf;
    }

    /** Waits until any visible node belongs to a package other than ours. */
    private static void waitForForeignWindow(long budgetMs) {
        long deadline = System.currentTimeMillis() + Math.max(0L, budgetMs);
        while (System.currentTimeMillis() < deadline) {
            List<a.A> nodes = currentNodes();
            if (nodes != null) {
                for (a.A node : nodes) {
                    if (node != null && node.h && node.a != null
                            && !"com.dualcore.teracookie".equals(node.a)) {
                        return;
                    }
                }
            }
            try {
                Thread.sleep(250L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            }
        }
    }

    private static long lastOwnWindowLogAt = 0L;
    private static final long OWN_WINDOW_LOG_INTERVAL_MS = 3000L;
    private static final long OWN_WINDOW_WAIT_MS = 6000L;

    public static boolean lastBenefitsTreeWasEmpty() {
        List<a.A> nodes = currentNodes();
        return nodes == null || nodes.isEmpty();
    }

    private static List<a.A> currentNodes() {
        RewardAccessibilityService s = activeService.get();
        if (s == null) {
            return null;
        }
        try {
            return s.F();
        } catch (RuntimeException e) {
            return null;
        }
    }

    /**
     * Waits for the accessibility tree to become non-empty after an empty read.
     *
     * @return true when a tree appeared inside the budget
     */
    public static boolean awaitBenefitsTree(long budgetMs) {
        long deadline = System.currentTimeMillis() + Math.max(0L, budgetMs);
        while (System.currentTimeMillis() < deadline) {
            List<a.A> nodes = currentNodes();
            if (nodes != null && !nodes.isEmpty()) {
                android.util.Log.i("TBHelper",
                        "event benefits_tree_recovered {}");
                return true;
            }
            try {
                Thread.sleep(250L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
        }
        android.util.Log.i("TBHelper", "event benefits_tree_still_empty {}");
        return false;
    }


    // ---- observation only: when does a close control actually appear? ----

    // Retired after 120 + 1019 + 2587 samples: a close control existed before the
    // 33s gate in 0.8% of samples. The probe costs ~6 close-candidate scans per
    // round during the gate, so leave it off unless ad behaviour changes.
    private static final boolean EARLY_CLOSE_PROBE_ENABLED = false;
    private static final long PROBE_FROM_MS = 8000L;
    private static final long PROBE_EVERY_MS = 4000L;
    private static long lastProbeAt = 0L;

    /** Clears the probe rate limiter. Call once per round. */
    public static void resetEarlyCloseProbe() {
        lastProbeAt = 0L;
    }

    /**
     * Whether to take an observation sample now.
     *
     * The helper refuses to touch an ad for the first 33 seconds, so nothing in
     * the logs says whether a close control exists before then - no round has ever
     * looked. That 33s is the single largest remaining block of time in a round
     * (median close is now 40.2s, so the gate is most of it), but lowering it
     * blind could cost the reward.
     *
     * This samples the screen during the gate and only writes to the log. Behaviour
     * is unchanged: the caller still refuses to act. After a batch the log shows
     * the earliest elapsed time a close control was present, which turns the gate
     * question into a data question.
     */
    public static boolean shouldProbeEarlyClose(long elapsedMs) {
        if (!EARLY_CLOSE_PROBE_ENABLED || elapsedMs < PROBE_FROM_MS) {
            return false;
        }
        long now = System.currentTimeMillis();
        if (lastProbeAt != 0L && now - lastProbeAt < PROBE_EVERY_MS) {
            return false;
        }
        lastProbeAt = now;
        return true;
    }

    /** Records one observation sample. */
    public static void logEarlyCloseProbe(long elapsedMs, boolean closeFound) {
        android.util.Log.i("TBHelper", "event ad_early_close_probe {\"elapsedMs\":"
                + elapsedMs + ",\"closeFound\":" + closeFound + "}");
    }

    // ---- Gold-centre check-in screen recovery ----

    private static boolean goldCentreTried = false;

    /** Clears the once-per-round guard for the check-in recovery. */
    public static void resetGoldCentreRecovery() {
        goldCentreTried = false;
        goldMenuOpenedThisRound = false;
        goldCatalogueSeenThisRound = false;
        chestTappedThisRound = false;
    }

    private static boolean goldMenuOpenedThisRound = false;

    /**
     * Opens the Gold Centre from the TeraBox home screen.
     *
     * MEASURED 2026-12-08 on the Motorola Edge 30: this build's home screen has no
     * benefits entry. The daily-benefits page is only reachable through the avatar
     * menu:
     *
     *   avatar (top-left, ~85,150) -> panel opens
     *   "Gold 센터" row            -> the daily-benefits page
     *     (동영상 시청 / Claimed tier rows / 나의 Gold)
     *
     * Tapping "기프트카드" instead goes to
     * `com.dubox.drive.module.sharelink.ChainVerifyActivity` ("클릭하여 인증 완료"),
     * which is why the old candidate list sent every round to the wrong page:
     *
     *   12:52:52  benefit_entry_not_visible {"step":1,"windowClass":""}
     *   ... step 2..13, once per second, round never started an ad
     *
     * This runs once per round and only when the tree looks like the home screen
     * (avatar/닉네임 markers present) and the benefits panel is not already up.
     *
     * @return true when the Gold Centre row was tapped
     */
    public static boolean openGoldCentreFromHome(Object service) {
        if (goldMenuOpenedThisRound || !(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            if (benefitsPanelVisible(nodes)) {
                return false;
            }
            if (!homeMarkersVisible(nodes)) {
                return false;
            }
            goldMenuOpenedThisRound = true;
            // The avatar sits at the top-left of the home header. Its node carries no
            // id or label, so a position is the only handle. Given in permille so the
            // same code works on any screen size:
            //   measured 2026-12-09 on 1080x2400: (85, 150)
            //   -> x = 79/1000, y = 62/1000
            int sw = deviceScreenWidth(s);
            int sh = deviceScreenHeight(s);
            boolean avatar = s.tapBlind(sw * AVATAR_X_PERMILLE / 1000,
                    sh * AVATAR_Y_PERMILLE / 1000);
            android.util.Log.i("TBHelper",
                    "event gold_centre_avatar_tapped {\"dispatchAccepted\":" + avatar
                            + ",\"screen\":\"" + sw + "x" + sh + "\"}");
            if (!avatar) {
                return false;
            }
            Thread.sleep(1800L);
            // Prefer the real node. The avatar panel usually does not appear in the
            // accessibility tree, but when it does, tapping the label is exact and
            // needs no layout assumption at all.
            boolean opened = tapLabel(s, "Gold \uc13c\ud130", 0);
            if (!opened) {
                // Not readable: fall back to the row's relative position. The "Gold
                // 센터" row is the fourth entry; measured at y≈1718 on 1080x2400
                // (below 비밀공간, above 기프트카드).
                opened = s.tapBlind(sw * GOLD_CENTRE_ROW_X_PERMILLE / 1000,
                        sh * GOLD_CENTRE_ROW_Y_PERMILLE / 1000);
            }
            android.util.Log.i("TBHelper",
                    "event gold_centre_menu_opened {\"dispatchAccepted\":" + opened + "}");
            if (opened) {
                Thread.sleep(3000L);
            }
            return opened;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Opens the "일일 혜택 제공" panel by tapping the reward chest on the home screen.
     *
     * MEASURED 2026-12-09 on the Motorola Edge 30 with a fresh TeraBox install:
     * the rewarded-video entry is NOT behind the avatar menu on this build - that
     * only opens the Gold exchange catalogue. It is behind the floating treasure
     * chest on the home screen:
     *
     *   home -> chest (no accessibility id, ~930,1585 on 1080x2400)
     *        -> "일일 혜택 제공" panel
     *        -> id=watch "영상 시청 (0/5)"      <- the real entry
     *
     * Verified node dump of that panel:
     *
     *   id=close            bounds=[969,377][1031,439]
     *   id=gold_click_area  bounds=[74,629][476,741]
     *   id=watch            bounds=[98,1759][982,1882]  '영상 시청 (0/ 5)'
     *
     * One tap per round, only from a confirmed home screen, and only when no
     * benefits panel is already up.
     *
     * @return true when the chest was tapped
     */
    public static boolean openDailyBenefitPanelFromHome(Object service) {
        if (chestTappedThisRound || !(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            if (isDailyBenefitPanel(nodes) || benefitsPanelVisible(nodes)) {
                return false;
            }
            if (!homeMarkersVisible(nodes)) {
                return false;
            }
            chestTappedThisRound = true;
            // Prefer the real node. Some builds expose the chest as
            // `com.dubox.drive:id/bonus_bag` (measured on a 1080x2340 Samsung,
            // 2026-12-09: bonus_bag at 601,797), and tapping a node by id needs no
            // layout assumption at all. Only when the build hides it - as the
            // 1080x2400 Motorola does - fall back to a relative position, which is
            // still scaled to this device rather than fixed to one screen.
            boolean tapped = false;
            String how = "none";
            for (a.A node : nodes) {
                if (node == null || node.c == null) {
                    continue;
                }
                String rid = node.c;
                if (rid.endsWith("/bonus_bag") || rid.endsWith("/treasure_chest")) {
                    // The id names a small badge on the chest, not the chest itself.
                    // Tapping the badge centre opens SafeBox ("비밀공간") instead of the
                    // panel - measured 11-09 - so aim up-left of it by a multiple of
                    // its own size, which is resolution independent. This is the same
                    // offset the established tapBonusBag path uses.
                    int x = node.a();
                    int y = node.b();
                    if (x <= 0 || y <= 0) {
                        break;
                    }
                    // MEASURED 2026-12-09 on a 1080x2340 Samsung:
                    //   bonus_bag bounds=[798,1361][1080,1699]  (the WHOLE chest)
                    //   close     bounds=[1015,1445][1054,1484] (the X inside it)
                    // The node spans the chest, so its centre is already the chest
                    // centre; the old up-left offset of 1.2x/2.6x its own size pushed
                    // the tap to (601,797) - far outside the chest - and nothing
                    // opened. Tapping the centre works, so only nudge away from the X
                    // when the X sits near that centre on this build.
                    int side = Math.max(1, Math.min(node.k - node.i, node.l - node.j));
                    int tx = x;
                    int ty = y;
                    if (closeSitsNear(nodes, x, y, side)) {
                        // Aim at the lower-left of the chest instead of its middle.
                        tx = x - side / 4;
                        ty = y + side / 6;
                    }
                    if (tx <= 0 || ty <= 0) {
                        tx = x;
                        ty = y;
                    }
                    tapped = s.tapBlind(tx, ty);
                    how = "resource_id";
                    break;
                }
            }
            if (!tapped) {
                // Relative fallback: measured (930,1585) on 1080x2400.
                int w = deviceScreenWidth(s);
                int h = deviceScreenHeight(s);
                tapped = s.tapBlind(w * CHEST_X_PERMILLE / 1000,
                        h * CHEST_Y_PERMILLE / 1000);
                how = "permille";
            }
            android.util.Log.i("TBHelper",
                    "event daily_benefit_chest_tapped {\"accepted\":" + tapped
                            + ",\"how\":\"" + how + "\",\"screen\":\""
                            + deviceScreenWidth(s) + "x" + deviceScreenHeight(s) + "\"}");
            if (tapped) {
                Thread.sleep(2500L);
            }
            return tapped;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static boolean chestTappedThisRound = false;

    /**
     * True when a `/close` node sits close to the given point.
     *
     * On the build measured 2026-12-09 the chest carries a real close X:
     *   bonus_bag [798,1361][1080,1699]  centre (939,1530)
     *   close     [1015,1445][1054,1484] centre (1034,1464)
     * The two centres are ~104 px apart on a 282 px wide node, i.e. 37% of it, so a
     * plain centre tap is safe. A build that places the X nearer the middle would
     * want the nudge, which is what this checks for.
     */
    private static boolean closeSitsNear(List<a.A> nodes, int x, int y, int side) {
        if (nodes == null) {
            return false;
        }
        int limit = side * 3 / 10;
        for (a.A node : nodes) {
            if (node == null || node.c == null) {
                continue;
            }
            if (!node.c.endsWith("/close")) {
                continue;
            }
            int dx = Math.abs(node.a() - x);
            int dy = Math.abs(node.b() - y);
            if (dx <= limit && dy <= limit) {
                return true;
            }
        }
        return false;
    }

    /** Clears the once-per-round guard for the home chest tap. */
    public static void resetChestTap() {
        chestTappedThisRound = false;
    }

    /**
     * Centre of the floating treasure chest, in PERMILLE of the screen (not pixels).
     *
     * The chest is an overlay image with no accessibility node of its own, so a
     * position is the only handle - and a fixed pixel pair would only work on the
     * one phone it was measured on. This helper runs on many devices:
     *
     *   measured 2026-12-09 on 1080x2400: (930, 1585)
     *   -> x = 861/1000 of width, y = 660/1000 of height
     *
     * Verified to land on the chest on a 1080x2340 Samsung as well, because the
     * panel is anchored to the same layout region (above 기프트카드).
     */
    private static final int CHEST_X_PERMILLE = 861;
    private static final int CHEST_Y_PERMILLE = 660;

    /**
     * The "Gold 센터" row inside the avatar panel, in PERMILLE of the screen.
     *
     * Used only when the panel's labels are unreadable; the label lookup runs first.
     * The panel rows, top to bottom: 자동 백업, 공간 분석기, 비밀공간, Gold 센터,
     * 기프트카드, 설정, 웹마스터 센터.
     *
     * Verified 2026-12-08 by tapping each candidate and reading the resulting window:
     *   y=1386 -> StorageAnalyzerActivity   (공간 분석기)
     *   y=1624 -> SafeBoxIntroduceActivity  (비밀공간)
     *   y=1700/1718/1740/1780 -> CommonWebViewActivity (Gold 센터)
     *
     * 1718 on a 2400-tall screen is 716/1000, which is what this uses.
     */
    private static final int GOLD_CENTRE_ROW_X_PERMILLE = 282;
    private static final int GOLD_CENTRE_ROW_Y_PERMILLE = 716;

    /** Top-left corner X on an inert WebView surface, in permille. (77,174) / 1080x2400. */
    private static final int CORNER_X_PERMILLE = 71;
    private static final int CORNER_Y_PERMILLE = 73;

    /** Home header avatar centre, in permille. Measured (85,150) on 1080x2400. */
    private static final int AVATAR_X_PERMILLE = 79;
    private static final int AVATAR_Y_PERMILLE = 62;

    /**
     * True when the tree carries the daily-benefits panel.
     *
     * Anchored on text that only that page has: the reward counter, the watch
     * button, or the daily-benefit heading. Used to avoid tapping the avatar when
     * the page is already correct.
     */
    public static boolean benefitsPanelVisible(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label.contains("\uc601\uc0c1 \uc2dc\uccad")
                    || label.contains("\uc601\uc0c1\uc2dc\uccad")
                    || label.contains("\uc77c\uc77c \ud61c\ud0dd")
                    || label.contains("Claimed")) {
                return true;
            }
            if (node.c != null && (node.c.endsWith("/watch")
                    || node.c.contains("watch_process"))) {
                return true;
            }
        }
        return false;
    }

    /**
     * True when the tree looks like the TeraBox home screen.
     *
     * The home header carries "TeraBox 내" (the storage card) plus the tab bar
     * entries; the benefits and ad pages do not. Kept loose on purpose: this only
     * gates an avatar tap, and a wrong answer just means one wasted tap.
     */
    private static boolean homeMarkersVisible(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            if (node.c != null && (node.c.endsWith("/llTabHome")
                    || node.c.endsWith("/tv_search_bar"))) {
                return true;
            }
            String label = text(node);
            if (label.contains("TeraBox \ub0b4") || label.contains("\uc0ac\uc6a9\ub41c \uacf5\uac04")) {
                return true;
            }
        }
        return false;
    }

    /**
     * True when the benefits page opened on the Gold centre (daily check-in)
     * instead of the daily-benefit panel the helper needs.
     *
     * A newly added TeraBox account lands here: its benefits page is the check-in
     * page, and the rewarded-video panel is only reachable by tapping the "영상 시청"
     * icon on it. Older accounts open straight onto the panel, which is why this
     * never showed up before a third account was added.
     */
    public static boolean isGoldCentreCheckIn(List<a.A> nodes) {
        return ScreenClassifier.goldCentreCheckIn(nodes);
    }

    /**
     * Walks the Gold centre page through to the rewarded-video panel.
     *
     * Steps, each skipped when its target is absent so a partly-completed state
     * still makes progress:
     *   1. tap the check-in claim button ("수령") to collect the daily Gold
     *   2. dismiss the confirmation dialog it raises ("알겠습니다"), which
     *      otherwise swallows every later tap
     *   3. tap the "영상 시청" entry, which opens the daily-benefit panel
     *
     * The entry is an image with the label drawn underneath, and only the label
     * reaches the accessibility tree, so the tap goes above the label's centre to
     * land on the icon itself.
     *
     * Runs once per round: if the page still is not right afterwards, the existing
     * host-restart path takes over.
     *
     * @return true when the video entry was tapped
     */
    public static boolean enterBenefitFromGoldCentre(Object service) {
        if (goldCentreTried || !(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (!isGoldCentreCheckIn(s.F())) {
            return false;
        }
        goldCentreTried = true;
        android.util.Log.i("TBHelper", "event gold_centre_recovery_start {}");
        try {
            if (tapLabel(s, "수령", 0)) {
                android.util.Log.i("TBHelper", "event gold_centre_checkin_claimed {}");
                Thread.sleep(2500L);
                if (tapLabel(s, "알겠습니다", 0)) {
                    android.util.Log.i("TBHelper", "event gold_centre_dialog_dismissed {}");
                    Thread.sleep(1500L);
                }
            }
            // The icon sits about 80px above its label.
            boolean opened = tapLabel(s, "영상 시청", -80);
            android.util.Log.i("TBHelper",
                    "event gold_centre_video_entry_tapped {\"dispatchAccepted\":" + opened + "}");
            if (opened) {
                Thread.sleep(3000L);
            }
            return opened;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException ignored) {
            return false;
        }
    }

    /**
     * Taps the first visible node whose label contains {@code needle}.
     *
     * @param yOffset added to the tap point, for controls drawn above their label
     */
    private static boolean tapLabel(RewardAccessibilityService s, String needle, int yOffset) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            if (!text(node).contains(needle)) {
                continue;
            }
            int x = node.a();
            int y = node.b() + yOffset;
            if (x <= 0 || y <= 0) {
                continue;
            }
            return s.m(x, y, "com.dubox.drive");
        }
        return false;
    }

    /**
     * Taps the first visible node whose label contains both needles.
     *
     * Two needles because the login page offers "Google를 통해 계속하기",
     * "Kakao를 통해 계속하기" and "Facebook를 통해 계속하기": matching only the
     * shared part would depend on their order.
     */
    private static boolean tapLabelBlind(RewardAccessibilityService s, String needle, String also) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (!label.contains(needle)) {
                continue;
            }
            if (also != null && !label.contains(also)) {
                continue;
            }
            if (node.a() <= 0 || node.b() <= 0) {
                continue;
            }
            return s.tapBlind(node.a(), node.b());
        }
        return false;
    }

    /** Label of a node, preferring its text over its description. */
    private static String text(a.A node) {
        if (node.d != null && !node.d.isEmpty()) {
            return node.d;
        }
        if (node.e != null) {
            return node.e;
        }
        return "";
    }

    // ---- multi-account support ----

    private static final String KEY_MULTI_ACCOUNT = "multi_account";
    private static final String KEY_ACCOUNT_ID = "account_id";
    private static final String KEY_ACCOUNTS_DONE = "accounts_done_today";
    private static final String KEY_ACCOUNTS_DAY = "accounts_done_day";

    /** Whether the user asked for accounts to be cycled. */
    public static boolean isMultiAccountEnabled(Context context) {
        try {
            return a.g.s(context).getBoolean(KEY_MULTI_ACCOUNT, false);
        } catch (RuntimeException e) {
            return false;
        }
    }

    public static void setMultiAccountEnabled(Context context, boolean on) {
        try {
            a.g.s(context).edit().putBoolean(KEY_MULTI_ACCOUNT, on).apply();
        } catch (RuntimeException ignored) {
            // setting only
        }
    }

    /**
     * Identifies the signed-in TeraBox account from its storage line.
     *
     * Display names are not usable: two of the accounts on this device are both
     * called "Account Holder", and TeraBox's login history shows only the name, never the
     * email. Used/total storage differs per account (7684GB/8024GB vs
     * 4090GB/accountB-storage vs 5MB/accountD-storage), so the storage line is the identifier that
     * actually distinguishes them.
     *
     * The used figure creeps as files are added, so only the total is kept plus a
     * coarse bucket of the used figure - enough to tell accounts apart without
     * changing every time a file is uploaded.
     *
     * @return an id like "8024GB/7xxx" or "" when no storage line is on screen
     */
    public static String accountIdFromNodes(List<a.A> nodes) {
        if (nodes == null) {
            return "";
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label.isEmpty() || !label.contains("/")) {
                continue;
            }
            Matcher m = STORAGE.matcher(label);
            if (m.find()) {
                // Total capacity alone, not the used figure. The three accounts hold
                // 8024GB, accountB-storage and accountD-storage, so the total tells them apart on its own,
                // and unlike the used figure it does not move: an earlier version
                // bucketed the used space and the same account came back as GB76 one
                // day and GB44 the next, splitting its round count in two.
                return m.group(3) + m.group(4);
            }
        }
        return "";
    }

    /** "사용된 공간 7684GB/8024GB" or "5MB/accountD-storage". */
    private static final Pattern STORAGE =
            Pattern.compile("(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)\\s*/\\s*(\\d+(?:\\.\\d+)?)\\s*(MB|GB|TB)");

    /** Remembers which account the current run belongs to. */
    public static void rememberAccount(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            SharedPreferences p = a.g.s(context);
            String prev = p.getString(KEY_ACCOUNT_ID, "");
            SharedPreferences.Editor e = p.edit().putString(KEY_ACCOUNT_ID, accountId);
            if (!prev.equals(accountId)) {
                // The stored "N/M" progress belongs to the previous account: leaving
                // it lets a fresh account's ring parse a full 200/200 it never earned.
                e.remove("reward_progress").remove("reward_progress_at");
            }
            e.apply();
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    public static String rememberedAccount(Context context) {
        try {
            return a.g.s(context).getString(KEY_ACCOUNT_ID, "");
        } catch (RuntimeException e) {
            return "";
        }
    }

    /**
     * Records that an account has spent its allowance today, and reports whether
     * this is new information.
     *
     * The list resets when the date changes so a new day starts clean.
     *
     * @return true when the account had not already been marked today
     */
    public static boolean markAccountDone(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return false;
        }
        try {
            SharedPreferences prefs = a.g.s(context);
            String today = today();
            if (!today.equals(prefs.getString(KEY_ACCOUNTS_DAY, ""))) {
                prefs.edit().putString(KEY_ACCOUNTS_DAY, today)
                            .putString(KEY_ACCOUNTS_DONE, "").apply();
            }
            String done = prefs.getString(KEY_ACCOUNTS_DONE, "");
            if (done.contains("|" + accountId + "|")) {
                return false;
            }
            prefs.edit().putString(KEY_ACCOUNTS_DONE,
                    (done.isEmpty() ? "|" : done) + accountId + "|").apply();
            // TeraBox hides the N/M counter on the 200th closing reward, often leaving
            // the tally at 199. Once the account is provably done, close that 1-round gap
            // regardless of whether every earlier stage was captured in the stage ledger.
            if (accountRounds(context, accountId) == DAILY_TARGET - 1) {
                setAccountRounds(context, accountId, DAILY_TARGET);
            }
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Whether this account has already finished its allowance today. */
    public static boolean accountDoneToday(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return false;
        }
        try {
            SharedPreferences prefs = a.g.s(context);
            if (!today().equals(prefs.getString(KEY_ACCOUNTS_DAY, ""))) {
                return false;
            }
            return prefs.getString(KEY_ACCOUNTS_DONE, "").contains("|" + accountId + "|");
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Drops the "done today" mark for one account.
     *
     * Needed because `markAccountDone` used to be called whenever a handover
     * happened, including handovers taken on the failure budget with
     * `reason="not_spent"` - i.e. with no evidence the account was finished.
     *
     * MEASURED 2026-12-08 on the Motorola Edge 30: three accounts were marked done
     * while the home screen still read
     *
     *   acco***tB@example.com   200 / 200
     *   accountA@example.com      0 / 200     <- untouched
     *   accountC@example.com   200 / 200
     *
     * and from then on the picker reported `alreadyUsed:3, spent:3`, so every
     * handover ended in `account_cycle_no_switch` and the remaining 300 rounds
     * were booked as `allowance spent`.
     *
     * The 0.9.316 change stops NEW bad marks; this lets the switch path repair the
     * ones already written, by un-marking the account that is about to be resumed.
     */
    public static void clearAccountDone(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            SharedPreferences prefs = a.g.s(context);
            String done = prefs.getString(KEY_ACCOUNTS_DONE, "");
            String token = "|" + accountId + "|";
            if (!done.contains(token)) {
                return;
            }
            String cleaned = done.replace(token, "|");
            prefs.edit().putString(KEY_ACCOUNTS_DONE, cleaned).apply();
            android.util.Log.i("TBHelper",
                    "event account_done_cleared {\"account\":\"" + accountId + "\"}");
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static final String KEY_ALL_SPENT_DAY = "all_accounts_spent_day";

    /**
     * Notes that no account has any allowance left today.
     *
     * Set only when the Google picker listed addresses and every one of them was
     * already spent, so an unreadable picker cannot trigger it.
     *
     * Also requires at least one round to have been earned today. Without that check
     * the conclusion is unsafe at the start of the day: the 01:11 run can arrive before
     * TeraBox has actually reset, in which case every account reads as claimed and
     * would be written off for the whole day - suppressing the very hourly retry that
     * exists to wait the reset out. Nothing earned yet means "too early", not "spent".
     */
    private static void markAllAccountsSpent(Context context) {
        int rounds = roundsToday(context);
        if (rounds <= 0) {
            android.util.Log.i("TBHelper", "event all_accounts_spent_not_recorded "
                    + "{\"reason\":\"no rounds yet today\"}");
            return;
        }
        try {
            a.g.s(context).edit().putString(KEY_ALL_SPENT_DAY, today()).apply();
            android.util.Log.i("TBHelper",
                    "event all_accounts_spent {\"roundsToday\":" + rounds + "}");
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    // The dashboard prunes accounts with zero rounds. Keep the picker roster
    // separately, in memory only. A restart requires a fresh picker read.
    private static String pickerDay = "";
    private static final java.util.Set<String> pickerRoster = new java.util.HashSet<>();

    private static synchronized void rememberPickerRoster(List<a.A> nodes) {
        String day = today();
        if (!day.equals(pickerDay)) {
            pickerRoster.clear();
            pickerDay = day;
        }
        if (nodes == null) return;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            String label = text(node);
            if (label.contains("@") && !label.contains(" ")) pickerRoster.add(label);
        }
    }

    static boolean completeRoster(boolean sameDay, int expected, int distinct, int[] counts) {
        if (!sameDay || expected == 0 || distinct != expected || counts.length != expected) return false;
        for (int count : counts) {
            if (count < DAILY_TARGET) return false;
        }
        return true;
    }

    public static synchronized boolean dailyGoalsMet(Context context) {
        String current = rememberedAccount(context);
        if (!isMultiAccountEnabled(context)) {
            return allowanceDoneToday(context) || accountRounds(context, current) >= DAILY_TARGET;
        }
        if (!today().equals(pickerDay) || pickerRoster.isEmpty()) return false;
        java.util.Set<String> ids = new java.util.HashSet<>();
        for (String email : pickerRoster) {
            String id = accountOfEmail(context, email);
            if (id.isEmpty() || !ids.add(id)) return false;
        }
        if (!ids.contains(current)) return false;
        for (String id : knownAccounts(context)) {
            if (!ids.contains(id)) return false;
        }
        int[] counts = new int[ids.size()];
        int i = 0;
        for (String id : ids) counts[i++] = accountRounds(context, id);
        return completeRoster(today().equals(pickerDay), pickerRoster.size(), ids.size(), counts);
    }

    /** Rewarded rounds counted today across every account seen on this device. */
    public static int roundsToday(Context context) {
        int total = 0;
        for (String id : knownAccounts(context)) {
            total += accountRounds(context, id);
        }
        return total;
    }

    /**
     * Whether every account was found spent earlier today. Resets with the reward day.
     *
     * The flag is only ever a hint. MEASURED 2026-12-08 08:07:40 and again at
     * 11:01:40 on the Motorola Edge 30: it was set while accountA@example.com stood
     * at 0 / 200, and from then on every run refused to switch
     * (`account_handover_skipped reason="not_spent" cycles=2`) and booked the
     * remaining 300 rounds as `allowance spent`. One wrong flag silenced a whole
     * account for the day.
     *
     * The picker is the authority, and the switch path already re-reads it
     * (`tapUntriedEmail` -> `account_picker_scan`). So this only suppresses
     * switching when a probe has actually confirmed it today; when the stored flag
     * says spent but nothing proves it, the flag is cleared so the next handover
     * can check the picker again. Clearing is cheap - one picker read - while
     * trusting it wrongly costs every remaining round of the day.
     */
    public static boolean allAccountsSpentToday(Context context) {
        try {
            if (isMultiAccountEnabled(context) && dailyGoalsMet(context)) return true;
            if (!today().equals(a.g.s(context).getString(KEY_ALL_SPENT_DAY, ""))) {
                return false;
            }
            // A stored "all spent" verdict has proven unsafe to trust. MEASURED
            // 2026-12-08 08:07:40 and 11:01:40 on the Motorola Edge 30: the flag was
            // written while accountA@example.com stood at 0 / 200, and afterwards every
            // run stopped with
            //
            //   account_handover_skipped {"reason":"not_spent","failures":3,
            //                             "entryFailures":1,"cycles":2}
            //   owed_rounds_not_booked  {"owed":300,"reason":"allowance spent"}
            //
            // i.e. 300 rounds were written off for the day on the strength of one
            // flag. The roster check added for it could not help because the same
            // mis-marking that produced the flag had also marked those accounts done.
            //
            // The picker is authoritative and the switch path re-reads it every time
            // (`tapUntriedEmail` -> `account_picker_scan`), so the flag is no longer
            // allowed to block a handover. It is cleared here and reported, which
            // costs one picker read per run instead of a whole account's allowance.
            a.g.s(context).edit().remove(KEY_ALL_SPENT_DAY).apply();
            android.util.Log.i("TBHelper",
                    "event all_accounts_spent_cleared {\"reason\":\"never trusted\"}");
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * The reward day, which turns over at 01:00 rather than at midnight.
     *
     * TeraBox resets its daily reward allowance at 01:00 local time. Counting by
     * calendar date would treat 00:00-00:59 as a fresh day while the allowance is
     * still yesterday's, so every per-day record - accounts done, emails tried,
     * rounds counted - would reset an hour early and the run would chase rewards
     * that are not there yet. Shifting the clock back an hour puts the boundary
     * where TeraBox actually has it.
     */
    private static String today() {
        return dayKeyAt(System.currentTimeMillis());
    }

    /**
     * The reward day a given moment belongs to.
     *
     * Same boundary as {@link #today()}, but for a stored timestamp, so a value written
     * yesterday can be told apart from one written today.
     */
    private static String dayKeyAt(long ms) {
        java.util.Calendar c = java.util.Calendar.getInstance();
        c.setTimeInMillis(ms);
        c.add(java.util.Calendar.HOUR_OF_DAY, -REWARD_RESET_HOUR);
        return c.get(java.util.Calendar.YEAR) + "-" + c.get(java.util.Calendar.DAY_OF_YEAR);
    }

    /**
     * The progress TeraBox last showed, but only if it was read today.
     *
     * The stored value used to be trusted for 24 hours, which is longer than a reward
     * day: at 01:06 on 10-01 the home screen still showed the ring full at 200/200 and
     * "오늘 보상 완료" from the previous night, while the per-account list underneath
     * correctly showed 0/200 for the new day. The same stale value also feeds the
     * scheduled round count, where "196/200" from yesterday would have asked the new
     * day's run for four rounds instead of the full preset.
     *
     * @return the "current/target" string, or "" when it does not belong to today
     */
    static String progressForToday(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return "";
            }
            String progress = p.getString("reward_progress", "");
            if (progress == null || progress.isEmpty()) {
                return "";
            }
            long at = p.getLong("reward_progress_at", 0L);
            if (at <= 0L || !today().equals(dayKeyAt(at))) {
                return "";
            }
            return progress;
        } catch (RuntimeException e) {
            return "";
        }
    }

    /** Hour of day when TeraBox resets the daily reward allowance. */
    private static final int REWARD_RESET_HOUR = 1;

    // ---- counting rounds by Gold ----

    /** "2,246" as shown next to the Gold icon. */
    private static final Pattern GOLD_NUM = Pattern.compile("^\\s*([\\d,]{1,9})\\s*$");

    private static final String KEY_GOLD_SEEN = "gold_seen";
    private static final String KEY_GOLD_DAY = "gold_seen_day";

    /** Preference key holding the Gold figure for the account signed in now. */
    private static String goldKey(Context context) {
        String id = rememberedAccount(context);
        return id.isEmpty() ? KEY_GOLD_SEEN : KEY_GOLD_SEEN + "_" + id;
    }

    /**
     * Whether the round earned a reward, judged by Gold instead of progress text.
     *
     * The progress string ("99/100") cannot be trusted on its own: TeraBox splits the
     * daily 200 into stages, and at a stage boundary the string resets or disappears
     * altogether. A round that crossed such a boundary looked like a failure even
     * though it paid out - that is how a run ended at 8 rounds with 192 still owed.
     *
     * Gold is the one figure that moves on every rewarded round regardless of stage,
     * so a rise in Gold is taken as proof of payment. The comparison value is kept
     * here rather than passed in, so the caller needs no extra registers.
     *
     * @param progressAdvanced what the progress comparison concluded
     * @return true when the round should count as rewarded
     */
    public static boolean rewardEarned(Object service, boolean progressAdvanced) {
        if (!(service instanceof RewardAccessibilityService)) {
            return progressAdvanced;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        registerService(s);
        // The ad is over by the time the reward is judged; never leave the chip
        // on the benefits page.
        hideAdFamilyLabel();
        List<a.A> nodes = s.F();
        long now = goldFromNodes(nodes);
        long before = storedGold(s);
        boolean byGold = now > 0L && before > 0L && now > before;
        if (now > 0L) {
            storeGold(s, now);
        }
        boolean earned = progressAdvanced || byGold;
        AdCloseController.onRewardVerdict(earned);
        // Record whether TeraBox's "보상 완료" panel was on screen. That panel is a
        // confirmation the ad paid, and it appears ~3.4s after the ad closes while the
        // round takes 13.7s to get here - so it is the safe early signal the next
        // optimisation can key on. Logged so a batch can show how often the panel and
        // the verdict disagree before anything acts on it.
        boolean confirmed = isRewardConfirmedScreen(nodes);
        android.util.Log.i("TBHelper", "event reward_judged {\"byProgress\":" + progressAdvanced
                + ",\"byGold\":" + byGold + ",\"goldBefore\":" + before
                + ",\"goldNow\":" + now + ",\"earned\":" + earned
                + ",\"confirmedPanel\":" + confirmed + "}");
        // The badge was already shown while the ad was in front. Here only the
        // final, payment-aware verdict is recorded: drawing now would put the
        // coloured layer over the benefits page (광고 아닌 화면에서 색깔 레이어가
        // 안뜨게).
        try {
            int attempts = currentAttemptNumber();
            int finalVerdict = adVerdictFor(attempts, earned, usedFallbackCloseLastAd);
            android.util.Log.i("TBHelper",
                    "event ad_verdict_final {\"earned\":" + earned
                            + ",\"attempts\":" + attempts
                            + ",\"verdict\":\"" + adVerdictLabel(finalVerdict) + "\"}");
        } catch (RuntimeException ignored) {
            // Logging only.
        }
        if (earned) {
            countRound(s);
        }
        // End of a round: no ad is up and the next round opens the benefits page from
        // home, so this is where TeraBox can be restarted without disturbing anything.
        maybeRestartHostForMemory(s);
        rememberService(s);
        return earned;
    }

    /** Rounds that failed to start any ad, so a wedged ad SDK can be cleared. */
    private static int adStartFailures = 0;

    /** Consecutive benefit scans that found the same unhelpful screen. */
    private static String lastStuckSignature = "";
    private static int stuckRepeats = 0;

    /**
     * Tells the caller that the same non-benefits screen keeps coming back.
     *
     * On 11-09 a "Confirm to close?" dialog sat across rounds 20-22; every scan
     * returned the same tree, and three failures in a row ended the batch with 283
     * rewards still owed. Recognising the repeat lets the caller reset the host
     * once instead of failing again.
     *
     * @return true when the same screen has been seen 3 times in a row
     */
    public static boolean isStuckOnSameScreen(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            StringBuilder sb = new StringBuilder();
            if (nodes != null) {
                for (a.A n : nodes) {
                    if (n == null) {
                        continue;
                    }
                    sb.append(n.i).append(',').append(n.j).append(',')
                      .append(n.k).append(',').append(n.l)
                      .append(n.c == null ? "" : n.c).append(';');
                }
            }
            String sig = sb.toString();
            if (sig.isEmpty()) {
                return false;
            }
            if (sig.equals(lastStuckSignature)) {
                stuckRepeats++;
            } else {
                lastStuckSignature = sig;
                stuckRepeats = 1;
            }
            return stuckRepeats >= 3;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Clears the stuck-screen tracker. Call with the other per-round resets. */
    public static void resetStuckScreen() {
        lastStuckSignature = "";
        stuckRepeats = 0;
    }

    /**
     * Clears TeraBox's task after repeated failures to start an ad.
     *
     * On 11-09 AppLovin logged "Attempting to show ad when another fullscreen ad is
     * already showing" and refused every request, so 23 attempts in a row returned
     * NOT_STARTED. The SDK had kept state from a previously closed creative; only a
     * fresh task clears it. Two consecutive start failures are enough evidence, and
     * resetting then is still cheaper than dozens of dead attempts.
     *
     * @return true when the host was restarted
     */
    public static boolean clearHostAfterAdStartFailures(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        adStartFailures++;
        if (adStartFailures < 2) {
            return false;
        }
        adStartFailures = 0;
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            android.util.Log.i("TBHelper", "event ad_start_failures_reset_host {}");
            if (!forceStopHost(s)) {
                resetHostTask(s);
            }
            Thread.sleep(2500L);
            return true;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Clears the ad-start failure streak; call when an ad actually starts. */
    public static void resetAdStartFailures() {
        adStartFailures = 0;
    }

    /**
     * Gold figure currently on screen, or 0 when it is not visible.
     *
     * Read from the my_gold_num view rather than by scanning for numbers, because
     * the benefits page is full of counts that look alike.
     */
    private static long goldFromNodes(List<a.A> nodes) {
        if (nodes == null) {
            return 0L;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            if (!node.g("my_gold_num")) {
                continue;
            }
            Matcher m = GOLD_NUM.matcher(text(node));
            if (m.find()) {
                try {
                    return Long.parseLong(m.group(1).replace(",", ""));
                } catch (NumberFormatException ignored) {
                    return 0L;
                }
            }
        }
        return 0L;
    }

    /**
     * The Gold figure last recorded for the account signed in now.
     *
     * Kept per account, not one shared value. Each account has its own Gold - 46,096,
     * 16,662 and 4,471 on this device - so a shared figure turns every account switch
     * into an enormous apparent gain. That is not hypothetical: with one shared value a
     * switch from the 4,471 account to the 46,096 one was read as a reward and credited a
     * round that never happened.
     *
     * Deliberately NOT gated by reward day. Gold is a lifetime balance that never
     * resets, so a rise across the 01:00 boundary is still proof of payment - while
     * discarding the baseline blinded the first round of every day, which then had to
     * rely on the progress string alone, exactly where stage boundaries make it
     * unreliable.
     */
    private static long storedGold(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return 0L;
            }
            return p.getLong(goldKey(context), 0L);
        } catch (RuntimeException e) {
            return 0L;
        }
    }

    private static void storeGold(Context context, long gold) {
        try {
            String id = rememberedAccount(context);
            SharedPreferences.Editor e = a.g.s(context).edit().putString(KEY_GOLD_DAY, today());
            e.putLong(id.isEmpty() ? KEY_GOLD_SEEN : KEY_GOLD_SEEN + "_" + id, gold);
            if (!id.isEmpty()) e.putString("gold_" + id, Long.toString(gold));
            e.apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Adds one to the rewarded-round count for the account signed in now.
     *
     * This count, not the progress string, is what the home screen shows: it keeps
     * adding up across stage boundaries and across the app being restarted, and it
     * is per account so cycling does not mix two tallies together.
     */
    private static void countRound(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            String id = p.getString(KEY_ACCOUNT_ID, "");
            if (id.isEmpty()) {
                return;
            }
            String key = "rounds_" + id;
            String dayKey = "rounds_day_" + id;
            int n = today().equals(p.getString(dayKey, "")) ? p.getInt(key, 0) : 0;
            int next = Math.min(DAILY_TARGET, Math.max(0, n) + 1);
            p.edit().putString(dayKey, today()).putInt(key, next).apply();
            // Fold the latest stage reading into the ledger and pull a lagging
            // count up to its floor. Top-up only; see calibrateCountToStages.
            recordStageProgress(context, id, progressForToday(context));
            calibrateCountToStages(context, id);
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /** Rewarded rounds counted today for an account, or 0. */
    public static int accountRounds(Context context, String accountId) {
        if (context == null || accountId == null || accountId.isEmpty()) {
            return 0;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (!today().equals(p.getString("rounds_day_" + accountId, ""))) {
                return 0;
            }
            int n = p.getInt("rounds_" + accountId, 0);
            if (n < 0) {
                return 0;
            }
            return Math.min(DAILY_TARGET, n);
        } catch (RuntimeException e) {
            return 0;
        }
    }

    private static void setAccountRounds(Context context, String accountId, int rounds) {
        if (context == null || accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            int clamped = Math.max(0, Math.min(DAILY_TARGET, rounds));
            a.g.s(context).edit()
                    .putString("rounds_day_" + accountId, today())
                    .putInt("rounds_" + accountId, clamped)
                    .apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /** Daily reward allowance per account, as observed on this TeraBox build. */
    public static final int DAILY_TARGET = 200;

    /**
     * Stage ledger: the highest stage progress TeraBox itself showed, per account
     * and day ("total:max|..."). This is the ground truth counted rounds are
     * calibrated against - Gold has confounds (tier bonuses, check-ins) while a
     * shown "76/100" unambiguously means 76 rewards in that stage. Entries come
     * from the persisted progress readings, so no worker changes are needed.
     */
    private static String stageLedgerKey(String accountId) {
        return "stages_" + accountId + "_" + today();
    }

    /**
     * Top-up sync called as soon as TeraBox's live "current/total" stage reading
     * is observed at the start of a round. Pulls a lagging local counter up to
     * TeraBox's true cumulative progress (5 -> 10 -> 15 -> 70 -> 100 = 200)
     * whenever TeraBox already credited rounds this app missed.
     */
    public static void syncProgressOnStart(Object service, String progress) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            String current = rememberedAccount(s);
            if (current == null || current.isEmpty()) {
                String raw = accountIdFromNodes(s.F());
                if (!raw.isEmpty()) {
                    current = resolveAccountKey(s, raw);
                }
            }
            if (current == null || current.isEmpty()) {
                return;
            }
            if (progress == null || progress.isEmpty()) {
                // Finished page has no N/M counter and shows all 5 tiers Claimed.
                // Immediately sync the counter to 200/200 and mark done at start.
                int claimed = countClaimedTiersOnScreen(s);
                if (claimed >= 5 && !hasLiveProgressCounterOnScreen(s)) {
                    int before = accountRounds(s, current);
                    if (before < DAILY_TARGET) {
                        setAccountRounds(s, current, DAILY_TARGET);
                    }
                    markAccountDone(s, current);
                    android.util.Log.i("TBHelper",
                            "event round_count_synced_on_start {\"account\":\"" + current
                                    + "\",\"progress\":\"claimed_5\",\"from\":" + before
                                    + ",\"to\":" + DAILY_TARGET + "}");
                } else {
                    // On large-font / high-density devices, 혜택 5's id/watch button can be
                    // pushed completely below the ScrollView fold so progress reads empty.
                    ensureDailyBenefitWatchVisible(s);
                }
                return;
            }
            Matcher m = PROGRESS.matcher(progress);
            if (!m.find()) {
                return;
            }
            int value = Integer.parseInt(m.group(1));
            int total = Integer.parseInt(m.group(2));
            int floor = StageLedger.cumulativeFloorFromReading(value, total);
            int beforeRaw = accountRounds(s, current);
            if (StageLedger.isKnownStageTotal(total) && value >= 0 && value < total
                    && floor >= 0 && floor < DAILY_TARGET && beforeRaw >= DAILY_TARGET) {
                // TeraBox's live UI explicitly shows an active unspent stage (e.g. 17/70 = 47/200),
                // so a stored 200/200 + done flag is provably stale/mis-attributed. Reset ledger
                // first so calibrateCountToStages does not pull it back up to 200.
                SharedPreferences prefs = a.g.s(s);
                if (prefs != null) {
                    prefs.edit().remove(stageLedgerKey(current)).apply();
                }
                setAccountRounds(s, current, floor);
                clearAccountDone(s, current);
                android.util.Log.i("TBHelper",
                        "event round_count_corrected_on_start {\"account\":\"" + current
                                + "\",\"progress\":\"" + progress
                                + "\",\"from\":" + beforeRaw
                                + ",\"to\":" + floor + "}");
            }
            recordStageProgress(s, current, progress);
            calibrateCountToStages(s, current);
            int before = accountRounds(s, current);
            if (floor > before) {
                setAccountRounds(s, current, floor);
                android.util.Log.i("TBHelper",
                        "event round_count_synced_on_start {\"account\":\"" + current
                                + "\",\"progress\":\"" + progress
                                + "\",\"from\":" + before
                                + ",\"to\":" + floor + "}");
            }
            ensureDailyBenefitWatchVisible(s);
        } catch (RuntimeException ignored) {
            // Bookkeeping only; never disturb the run.
        }
    }

    /**
     * Pure check: returns true when TeraBox's "일일 혜택 제공" dialog is open with
     * remaining unspent rewards, and its id/watch button is either pushed completely
     * below the ScrollView fold (absent) or clipped to a thin sliver at the bottom
     * edge (common on large-font / enlarged-display devices like Motorola Edge 30).
     */
    static boolean needsDailyBenefitScroll(
            List<a.A> nodes, int screenH, int minButtonHeightPx) {
        if (nodes == null || nodes.isEmpty() || screenH <= 0) {
            return false;
        }
        boolean hasDailyTitle = false;
        a.A watch = null;
        for (a.A node : nodes) {
            if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                continue;
            }
            String rid = node.c == null ? "" : node.c;
            String label = text(node);
            if (label.contains("\uc77c\uc77c \ud61c\ud0dd \uc81c\uacf5")) {
                hasDailyTitle = true;
            }
            if (rid.endsWith("/watch") || rid.endsWith(":id/watch")
                    || rid.contains("watch_process")) {
                watch = node;
            }
        }
        if (!hasDailyTitle && !isDailyBenefitPanel(nodes)) {
            return false;
        }
        if (dailyRewardUsedUp(nodes)) {
            return false;
        }
        if (watch == null) {
            return true;
        }
        int height = watch.l - watch.j;
        int centerY = watch.b();
        return height < Math.max(1, minButtonHeightPx) || centerY >= screenH * 92 / 100;
    }

    /**
     * Scrolls TeraBox's "일일 혜택 제공" ScrollView down once when id/watch is
     * missing or clipped at the bottom edge of the screen.
     */
    private static void ensureDailyBenefitWatchVisible(RewardAccessibilityService s) {
        if (s == null) {
            return;
        }
        android.util.DisplayMetrics dm = s.getResources().getDisplayMetrics();
        int screenW = Math.max(1, dm.widthPixels);
        int screenH = Math.max(1, dm.heightPixels);
        List<a.A> nodes = s.F();
        if (needsDailyBenefitScroll(nodes, screenH, dp(s, 28))) {
            scrollDailyBenefitDown(s, screenW, screenH);
        }
    }

    private static boolean scrollDailyBenefitDown(
            RewardAccessibilityService s, int screenW, int screenH) {
        if (s == null || Build.VERSION.SDK_INT < 24) {
            return false;
        }
        int x = screenW / 2;
        int startY = screenH * 72 / 100;
        int endY = screenH * 36 / 100;
        boolean dispatched = false;
        try {
            android.graphics.Path path = new android.graphics.Path();
            path.moveTo(x, startY);
            path.lineTo(x, endY);
            android.accessibilityservice.GestureDescription.StrokeDescription stroke =
                    new android.accessibilityservice.GestureDescription.StrokeDescription(
                            path, 0L, 260L);
            android.accessibilityservice.GestureDescription gesture =
                    new android.accessibilityservice.GestureDescription.Builder()
                            .addStroke(stroke)
                            .build();
            dispatched = s.dispatchGesture(gesture, null, null);
        } catch (RuntimeException ignored) {
            dispatched = false;
        }
        android.util.Log.i("TBHelper",
                "event daily_benefit_scrolled {\"x\":" + x
                        + ",\"startY\":" + startY
                        + ",\"endY\":" + endY
                        + ",\"dispatched\":" + dispatched + "}");
        if (dispatched) {
            sleepBriefly(450L);
        }
        return dispatched;
    }

    /** Records an observed "current/total" reading into today's ledger. */
    private static void recordStageProgress(Context context, String accountId, String progress) {
        if (accountId == null || accountId.isEmpty() || progress == null) {
            return;
        }
        Matcher m = PROGRESS.matcher(progress);
        if (!m.find()) {
            return;
        }
        int cur;
        int tot;
        try {
            cur = Integer.parseInt(m.group(1));
            tot = Integer.parseInt(m.group(2));
        } catch (NumberFormatException ignored) {
            return;
        }
        if (tot <= 0 || tot >= DAILY_TARGET || cur < 0 || cur > tot) {
            // DAILY_TARGET (200) is the sum of all stages, never a single stage.
            // Recording "159/200" or "159/300" into the stage ledger caused
            // StageLedger.floor() to add 200 + 159 = 359 (measured 2026-12-11 on 0.9.402).
            return;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return;
            }
            String key = stageLedgerKey(accountId);
            String ledger = p.getString(key, "");
            int best = cur;
            StringBuilder sb = new StringBuilder();
            if (!ledger.isEmpty()) {
                for (String part : ledger.split("\\|")) {
                    String[] kv = part.split(":");
                    if (kv.length != 2) {
                        continue;
                    }
                    int t;
                    int v;
                    try {
                        t = Integer.parseInt(kv[0]);
                        v = Integer.parseInt(kv[1]);
                    } catch (NumberFormatException ignored2) {
                        continue;
                    }
                    if (t == tot) {
                        if (v > best) {
                            best = v;
                        }
                        continue;
                    }
                    if (sb.length() > 0) {
                        sb.append('|');
                    }
                    sb.append(t).append(':').append(v);
                }
            }
            if (sb.length() > 0) {
                sb.append('|');
            }
            sb.append(tot).append(':').append(best);
            p.edit().putString(key, sb.toString()).apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Floor of truly received rewards implied by the ledger: the highest
     * (active) stage contributes its observed max, every smaller total is a
     * completed stage and contributes its full total. Stages unlock strictly in
     * order, so a larger total on screen proves the smaller ones all paid out.
     */
    private static int stageImpliedTotal(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return 0;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return 0;
            }
            return stageFloorFromLedger(p.getString(stageLedgerKey(accountId), ""));
        } catch (RuntimeException e) {
            return 0;
        }
    }

    /**
     * Floor implied by a stage ledger ("5:4|10:9|15:14|70:69|100:99").
     *
     * The ledger is in ascending stage order, so a single-pass "replace top" loses
     * every earlier completed stage. Collect every total first, then sum the
     * completed smaller stages plus the largest stage's max. Pure so it can be
     * tested without Android.
     */
    static int stageFloorFromLedger(String ledger) {
        return StageLedger.floor(ledger);
    }

    /** True when the largest stage stalled exactly one reward short of its target. */
    static boolean stageTopOneShort(String ledger) {
        return StageLedger.topOneShort(ledger);
    }

    /**
     * Raises the counted rounds toward the stage-implied floor. Only ever tops
     * up, never trims: the ledger holds observed values, so meeting it cannot
     * invent rewards, while trimming on a misread could erase real ones.
     */
    private static void calibrateCountToStages(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return;
            }
            int floor = stageImpliedTotal(context, accountId);
            String key = "rounds_" + accountId;
            String dayKey = "rounds_day_" + accountId;
            int n = today().equals(p.getString(dayKey, "")) ? p.getInt(key, 0) : 0;
            // The final reward that completes the day makes TeraBox drop the progress
            // counter, so that one is never visible as "N/M". When the account is
            // already marked done and sitting at 199 (or the stage ledger is 1 short),
            // credit that closing reward even if an earlier stage was missed.
            boolean finalCredit = (floor == DAILY_TARGET - 1
                    && finalStageCredit(context, accountId))
                    || (n == DAILY_TARGET - 1 && accountDoneToday(context, accountId));
            if (floor <= 0 && !finalCredit && n <= DAILY_TARGET) {
                return;
            }
            int target = Math.min(DAILY_TARGET, finalCredit ? DAILY_TARGET : floor);
            if (n > DAILY_TARGET) {
                p.edit().putString(dayKey, today()).putInt(key, DAILY_TARGET).apply();
            } else if (n < target) {
                p.edit().putString(dayKey, today()).putInt(key, target).apply();
                android.util.Log.i("TBHelper", "event round_count_calibrated {\"account\":\""
                        + accountId + "\",\"from\":" + n + ",\"to\":" + target
                        + ",\"final\":" + finalCredit + "}");
                if (finalCredit || target - n >= 2) {
                    auditAppend(context, "calib " + accountId + " " + n + "->" + target
                            + (finalCredit ? " final" : ""));
                }
            }
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * True when the largest stage in the ledger stalled one reward short of its
     * target. The reward that closes it is exactly the one TeraBox hides, so this
     * is the only handle on that last count.
     */
    private static boolean finalStageCredit(Context context, String accountId) {
        if (!accountDoneToday(context, accountId)) {
            return false;
        }
        try {
            return stageTopOneShort(a.g.s(context).getString(stageLedgerKey(accountId), ""));
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Tops every known account up to its stage floor. Display-safe, raises only. */
    private static void calibrateAllAccounts(Context context) {
        if (context == null) {
            return;
        }
        for (String id : knownAccounts(context)) {
            calibrateCountToStages(context, id);
        }
    }

    /**
     * Pins down which account is signed in, reading TeraBox's home screen.
     *
     * The account is identified by its storage line ("7684GB/8024GB"), which appears
     * on the home screen but not on the benefits page - so the per-round snapshot,
     * taken while the benefits page is open, never manages to identify anything. That
     * left the round counter attached to whichever account was last recorded, which
     * after a switch is the wrong one.
     *
     * Called once when a run starts, while TeraBox is still on its home screen. Polls
     * because the storage figure arrives a moment after the window does.
     */
    private static String verifiedAccount = "";

    public static void identifyAccount(Object service) {
        verifiedAccount = "";
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        // Learn the capacity/address pairings older builds stored in another shape
        // before any key is resolved, so the upgrade does not split an account whose
        // capacity already moved.
        backfillAccountPairings(s);
        if (readAccountId(s, 4) || stopped(s)) {
            return;
        }
        // TeraBox restores whatever page it was last on, which after a run is the
        // benefits panel - and that panel carries no storage line at all (verified by
        // dumping it). Relaunching as a clean task lands on the home screen, where the
        // line is, and is also where the benefits entry is looked for anyway.
        launchHostCleanTask(s);
        if (readAccountId(s, 8) || stopped(s)) {
            return;
        }
        android.util.Log.i("TBHelper", "event account_not_identified {}");
    }

    /**
     * Polls for the storage line and stores the account it identifies.
     *
     * @param tries how many one-second attempts to make
     * @return true when an account was identified
     */
    private static boolean readAccountId(RewardAccessibilityService s, int tries) {
        try {
            for (int i = 0; i < tries; i++) {
                if (stopped(s)) return false;
                String storageId = accountIdFromNodes(s.F());
                if (stopped(s)) return false;
                if (!storageId.isEmpty()) {
                    // Capacity alone is not an account identity: TeraBox grants bonus
                    // space, so the same account reads "accountD-storage" one day and "14.7TB"
                    // the next. Verified against TeraBox 3.12.1 with REA:
                    // PersonalInfoActivity.refreshUserInfo() binds R.id.tv_email to
                    // Account.getEmail() -> AccountInfo.getBindEmail(), so the address
                    // is the only stable thing on screen. It arrives masked, so it is
                    // used to LINK a new capacity back to an account already known,
                    // never as the key itself.
                    String id = resolveAccountKey(s, storageId);
                    verifiedAccount = id;
                    SharedPreferences p = a.g.s(s);
                    String seen = p.getString(KEY_ACCOUNT_ORDER, "");
                    String prev = p.getString(KEY_ACCOUNT_ID, "");
                    SharedPreferences.Editor e = p.edit().putString(KEY_ACCOUNT_ID, id);
                    if (!seen.contains("|" + id + "|")) {
                        e.putString(KEY_ACCOUNT_ORDER, (seen.isEmpty() ? "|" : seen) + id + "|");
                    }
                    if (!prev.equals(id)) {
                        // Same reason as in rememberAccount: the stored progress text
                        // was written by whoever ran before, not this account.
                        e.remove("reward_progress").remove("reward_progress_at");
                    }
                    e.apply();
                    android.util.Log.i("TBHelper",
                            "event account_identified {\"id\":\"" + id
                                    + "\",\"storage\":\"" + storageId
                                    + "\",\"relinked\":" + (!id.equals(storageId))
                                    + "}");
                    // Learn this account's display name while the home screen is up and
                    // nothing else is happening. No-op once it is known.
                    ensureAccountName(s, id);
                    return true;
                }
                Thread.sleep(900L);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
        return false;
    }

    /**
     * Maps a freshly read storage line onto the account key already in use.
     *
     * TeraBox moves the total when it grants bonus space: the same account has read
     * "accountD-storage", "30GB" and "14.7TB" across sessions, and two different accounts have
     * both read "14.7TB". Keying the counters and the stage ledger on the total
     * therefore did two wrong things at once - one account's history split across
     * several ids, and two accounts' histories merged under one.
     *
     * REA inspection of TeraBox 3.12.1 shows the masked address is the stable value
     * on screen (PersonalInfoActivity.refreshUserInfo binds R.id.tv_email to
     * Account.getEmail() -> AccountInfo.getBindEmail()). It is stored per storage
     * reading by {@link #rememberEmailAtStorage} and is only used to LINK a new total
     * back to a key that already holds this account's history. It is never the key
     * itself: the value is masked, and two addresses that differ only inside the
     * hidden run produce the same string.
     *
     * @return the key to use for this account; {@code storage} when nothing is known
     */
    private static String resolveAccountKey(Context context, String storage) {
        if (context == null || storage == null || storage.isEmpty()) {
            return storage == null ? "" : storage;
        }
        try {
            SharedPreferences p = a.g.s(context);
            String current = p.getString(KEY_ACCOUNT_ID, "");
            if (current != null && current.startsWith(storage + ":")) {
                return current;
            }
            String email = p.getString("email_at_" + storage, "");
            email = email == null ? "" : email.trim();
            if (email.isEmpty()) {
                return storage;
            }
            String known = p.getString("storage_of_" + email, "");
            if (known == null || known.trim().isEmpty()) {
                // The pairing may have been written under the other spelling: the
                // picker stores the full address, the personal-info page the masked
                // one. Try the counterpart before giving up on the relink.
                String alt = maskEmail(email);
                if (alt.isEmpty()) {
                    alt = fullEmailFor(p, email);
                }
                if (!alt.isEmpty()) {
                    String altKnown = p.getString("storage_of_" + alt, "");
                    if (altKnown != null && !altKnown.trim().isEmpty()) {
                        known = altKnown;
                    }
                }
            }
            String resolved = resolveAccountKey(
                    storage, email, known == null ? "" : known.trim(),
                    current == null ? "" : current.trim());
            if (!resolved.equals(storage)) {
                android.util.Log.i("TBHelper",
                        "event account_key_relinked {\"storage\":\"" + storage
                                + "\",\"key\":\"" + resolved + "\"}");
            }
            return resolved;
        } catch (RuntimeException e) {
            return storage;
        }
    }

    /**
     * The full address whose masked form equals {@code masked}, or "".
     *
     * Only needed for data written before maskEmail was applied on both paths: the
     * lookup runs from whichever spelling is present, and this finds the other one.
     * Scans the pairing table rather than guessing, so a miss is a genuine miss.
     */
    private static String fullEmailFor(SharedPreferences p, String masked) {
        try {
            for (java.util.Map.Entry<String, ?> e : p.getAll().entrySet()) {
                String key = e.getKey();
                if (key == null || !key.startsWith("storage_of_")) {
                    continue;
                }
                String candidate = key.substring("storage_of_".length());
                if (!candidate.equals(masked) && masked.equals(maskEmail(candidate))) {
                    return candidate;
                }
            }
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
        return "";
    }

    /**
     * Pure form of {@link #resolveAccountKey}, so the rule can be tested without a
     * device. See that method for why nothing here is keyed on the masked address.
     *
     * @param storage the capacity just read, e.g. "14.7TB"
     * @param emailAtStorage the masked address previously seen with that capacity, or ""
     * @param storageOfEmail the capacity last seen with that address, or ""
     * @param currentKey the account key currently in force, or ""
     * @return the key to use for this reading
     */
    static String resolveAccountKey(String storage, String emailAtStorage,
                                    String storageOfEmail, String currentKey) {
        if (storage == null || storage.isEmpty()) {
            return "";
        }
        if (emailAtStorage == null || emailAtStorage.isEmpty()) {
            return storage;
        }
        if (storageOfEmail == null || storageOfEmail.isEmpty()
                || storageOfEmail.equals(storage)) {
            return storage;
        }
        // The address was seen with a different capacity. Follow it back only while
        // that earlier key is still the one in force: otherwise the ledger has moved
        // on and re-adopting the old id would split the account again.
        if (currentKey != null && storageOfEmail.equals(currentKey)) {
            return storageOfEmail;
        }
        return storage;
    }

    /**
     * Records which address was signed in while the storage line read this value.
     *
     * Deliberately a separate key from "email_of_&lt;id&gt;". That one describes
     * whichever account currently owns the id and is moved by migrateAccount, so
     * reusing it here would make the lookup erase itself on first use. This pairing
     * is only written when an address was observed together with that exact storage
     * reading, and is never migrated.
     *
     * Two sources feed this and they do not agree on spelling: the Google account
     * picker yields the full address ("accountD@example.com") while TeraBox's
     * personal-info page yields the masked one ("acco***tD@example.com"). Both were
     * being stored under the same key, so a lookup written by one source missed a
     * pairing written by the other and a capacity change could fail to relink. The
     * full form also records the masked spelling, so whichever one is read later
     * resolves to the same storage.
     */
    private static void rememberEmailAtStorage(Context context, String storageId, String email) {
        if (context == null || storageId == null || storageId.isEmpty()
                || email == null || email.isEmpty()) {
            return;
        }
        try {
            SharedPreferences.Editor e = a.g.s(context).edit()
                    .putString("email_at_" + storageId, email)
                    .putString("storage_of_" + email, storageId);
            String masked = maskEmail(email);
            if (!masked.isEmpty() && !masked.equals(email)) {
                e.putString("storage_of_" + masked, storageId);
            }
            e.apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Masked spelling of an address, for ANY address shape.
     *
     * TeraBox keeps the first (n-7) characters, four stars, then the last three, and
     * needs at least 8 characters in the local part:
     *   accountA  (8) -> a****ntA
     *   accountB  (8) -> a****ntB
     *
     * The old rule returned "" for shorter local parts, which made those accounts
     * impossible to match at all - the helper would never recognise them on the
     * personal-info page. Any address must work, so short local parts get a shorter
     * mask instead of nothing:
     *   5-7 chars -> first2 + *** + last1
     *   4 chars   -> first1 + *** + last1
     *   2-3 chars -> first1 + ***
     *
     * Used only to write an extra lookup key: a wrong guess costs one unused
     * preference, never an account merge, because every lookup still falls back to
     * the exact string.
     */
    static String maskEmail(String email) {
        if (email == null) {
            return "";
        }
        String s = email.trim();
        int at = s.indexOf('@');
        if (at <= 0 || s.indexOf('*') >= 0) {
            return "";
        }
        String local = s.substring(0, at);
        String domain = s.substring(at);
        int n = local.length();
        if (n < 1) {
            return "";
        }
        if (n >= 8) {
            return local.substring(0, n - 7) + "****" + local.substring(n - 3) + domain;
        }
        if (n >= 5) {
            return local.substring(0, 2) + "***" + local.substring(n - 1) + domain;
        }
        if (n == 4) {
            return local.substring(0, 1) + "***" + local.substring(n - 1) + domain;
        }
        if (n == 1) {
            // Single character: show it, then stars, then the domain. Still a mask,
            // and still matchable, which matters more than hiding one letter.
            return local + "***" + domain;
        }
        return local.substring(0, 1) + "***" + domain;
    }

    // ---- in-app account switching ----

    private static final String KEY_CYCLE_COUNT = "account_cycle_count";
    private static final String KEY_CYCLE_DAY = "account_cycle_day";
    /**
     * Cap on account switches per day.
     *
     * Three accounts need two switches in the ideal case, but the picker does not say
     * which address is signed in or which account is spent, so the cycle can spend a
     * switch landing on an account that turns out to be finished. Twelve leaves room
     * for that learning without ever looping indefinitely.
     */
    private static final int MAX_CYCLES_PER_DAY = 12;
    /** Delay before the switched-to account's run starts (home is already verified ready). */
    private static final long CYCLE_START_DELAY_MS = 15L * 1000L;

    /**
     * Called when a run ended because the account's daily allowance was gone.
     *
     * With multi-account turned on this switches TeraBox to an account that has
     * not run today and books a fresh run, so the night keeps going instead of
     * stopping at the first exhausted account. Everything happens on the device:
     * the switch is driven through the accessibility service, and the new run is
     * started by the existing RUN_SLOT_0 alarm rather than by restructuring the
     * worker loop.
     *
     * @return true when an account switch and a follow-up run were booked
     */
    public static boolean onDailyRewardDone(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (stopped(s)) return false;
        if (!isMultiAccountEnabled(s)) {
            return false;
        }
        int cycles = cycleCount(s);
        if (cycles >= MAX_CYCLES_PER_DAY) {
            // Same recovery rule as onRunEndedWithoutRewards: a quota spent entirely
            // on zero-reward switches is given back once, because those switches
            // never tested an account's allowance.
            int earned = roundsToday(s);
            if (earned <= 0) {
                resetCycleCount(s);
                cycles = 0;
                android.util.Log.i("TBHelper",
                        "event account_cycle_limit_recovered {\"roundsToday\":"
                                + earned + "}");
            } else {
                android.util.Log.i("TBHelper",
                        "event account_cycle_limit {\"cycles\":" + cycles + "}");
                return false;
            }
        }
        // Nothing to switch to: an earlier run today already found every address spent.
        // Checked before touching TeraBox so the whole sequence - relaunch, side menu,
        // login page, picker - is not walked again for an answer already known.
        if (allAccountsSpentToday(s)) {
            android.util.Log.i("TBHelper", "event account_cycle_all_spent {}");
            return false;
        }
        // The benefits page carries no storage line, so reading the id here usually
        // comes back empty; the id stored at the start of the run is the one that just
        // ran out.
        String rawCurrent = accountIdFromNodes(s.F());
        String current = rawCurrent.isEmpty()
                ? pref(s, KEY_ACCOUNT_ID, "")
                : resolveAccountKey(s, rawCurrent);
        // Mark done before calibrating: the closing reward that hides TeraBox's
        // progress counter is only credited once the account is known to be spent.
        markAccountDone(s, current);
        // Last chance to fold this account's stage readings into its ledger
        // before the switch clears the shared progress key. Top-up only.
        recordStageProgress(s, current, progressForToday(s));
        calibrateCountToStages(s, current);
        // Evidence for "truly spent vs stopped early". Log-only.
        logSpentSnapshot(s, current);
        android.util.Log.i("TBHelper",
                "event account_cycle_begin {\"cycles\":" + cycles
                        + ",\"account\":\"" + current + "\"}");

        return performAccountSwitch(s, cycles, current);
    }

    /**
     * Clears TeraBox, switches to the next account and books the follow-up run.
     *
     * Shared by {@link #onDailyRewardDone} (allowance used up) and
     * {@link #onRunEndedWithoutRewards} (three rounds produced nothing), so both
     * endings go through exactly the same switch and the same guards.
     *
     * @param cycles cycles already consumed today, used for the cap bookkeeping
     * @param current the account that just ran, for logging
     * @return true when a follow-up run was booked
     */
    /**
     * Writes "진행 불가" into the status the app displays.
     *
     * The UI reads `reward_helper` -> `status` (JSON) and shows `state` plus
     * `detail`. Writing the same shape here means the app shows the real cause
     * instead of looking idle while the run moves to another account.
     *
     * The state index is CANCELLED so the UI stops showing progress; the detail
     * names the actual reason, and `progressUnavailable` is set as an extra flag so
     * a future UI can render it distinctly without re-parsing the text.
     */
    /**
     * Public wrapper so the smali scan loop can display "진행 불가" the moment the
     * entry-failure limit is reached, without waiting for the round budget.
     */
    public static void reportProgressUnavailable(Object service) {
        if (service instanceof RewardAccessibilityService) {
            showProgressUnavailable((RewardAccessibilityService) service);
        }
    }

    private static void showProgressUnavailable(RewardAccessibilityService s) {
        try {
            org.json.JSONObject o = new org.json.JSONObject();
            o.put("state", "CANCELLED");
            o.put("detail", progressUnavailableDetail());
            o.put("progressUnavailable", true);
            o.put("dryRun", false);
            o.put("round", 0);
            o.put("completedRounds", roundsToday(s));
            o.put("updatedAtMs", System.currentTimeMillis());
            a.g.s(s).edit().putString("status", o.toString()).apply();
        } catch (RuntimeException ignored) {
            // display only
        } catch (org.json.JSONException ignored) {
            // display only
        }
    }

    // A failed round clears the active count before account switching finishes.
    // The service generation still belongs to the worker until its finally block.
    private static volatile Thread preparationWorker;

    private static volatile long unreadableRun = -1L;

    static boolean suppressFollowup(long run, long lastStop, long unreadable, boolean cancelled) {
        return cancelled || (run >= 0 && (run <= lastStop || run == unreadable));
    }

    private static boolean stopped(RewardAccessibilityService s) {
        return suppressFollowup(s.q, RewardAccessibilityService.t.get(), unreadableRun,
                Thread.currentThread().isInterrupted() || s.b.get());
    }

    public static synchronized void interruptPreparation() {
        resetBenefitEntryFailures();
        Thread worker = preparationWorker;
        preparationWorker = null;
        if (worker != null) worker.interrupt();
    }

    public static boolean preparingRun() {
        return preparationWorker != null;
    }

    public static java.util.List<a.A> readOpeningWindow(RewardAccessibilityService s) {
        java.util.List<a.A> nodes = s.F();
        if (stopped(s)) return null;
        if (!nodes.isEmpty()) return nodes;
        // An empty tree and unknown window during launch are not evidence of an ad.
        long deadline = android.os.SystemClock.elapsedRealtime() + 6000L;
        while (nodes.isEmpty() && !stopped(s) && android.os.SystemClock.elapsedRealtime() < deadline) {
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return null;
            }
            if (stopped(s)) return null;
            nodes = s.F();
        }
        if (stopped(s)) return null;
        if (!nodes.isEmpty()) return nodes;
        unreadableRun = s.q;
        resetBenefitEntryFailures();
        android.util.Log.w("TBHelper", "event opening_window_unreadable {}");
        return null;
    }

    private static synchronized boolean beginPreparation(RewardAccessibilityService s) {
        if (stopped(s) || preparationWorker != null) return false;
        preparationWorker = Thread.currentThread();
        return true;
    }

    private static synchronized void endPreparation() {
        if (preparationWorker == Thread.currentThread()) preparationWorker = null;
    }

    public static void prepareRun(Object service) {
        if (!(service instanceof RewardAccessibilityService)) return;
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (!beginPreparation(s)) return;
        try {
            resetBenefitEntryFailures();
            identifyAccount(s);
            if (stopped(s)) return;
            resetEmailsTried();
            runAliCheckin(s);
        } finally {
            endPreparation();
        }
    }

    private static boolean performAccountSwitch(RewardAccessibilityService s,
                                                int cycles, String current) {
        if (!beginPreparation(s)) return false;
        try {
            return switchAccountsWhileRunning(s, cycles, current);
        } finally {
            endPreparation();
        }
    }

    private static boolean switchAccountsWhileRunning(RewardAccessibilityService s,
                                                int cycles, String current) {
        if (stopped(s)) return false;
        // Calibration may just have closed the final 199/200 gap.
        if (dailyGoalsMet(s)) return false;
        // Try a clean-task reset first (works identically across all phone OEMs
        // without opening Settings). Only escalate to Settings force-stop when
        // clean-task relaunch fails to bring TeraBox home ready.
        if (!resetHostTask(s)) {
            if (stopped(s)) return false;
            forceStopHost(s);
        }

        if (stopped(s)) return false;
        boolean switched = switchToNextAccount(s);
        // Retry up to twice more. Two things make a first attempt miss: the home screen
        // is not always ready for the avatar tap moments after an ad closed, and the
        // picker row that gets chosen may belong to the account already signed in -
        // the picker shows addresses but not which one is active, so the only way past
        // it is to try, note the address as used, and take the next one.
        for (int attempt = 0; !switched && attempt < 2; attempt++) {
            // But not when the picker itself said there is nothing left to pick. That
            // answer will not change by asking again, and each retry is another pair of
            // TeraBox relaunches.
            if (stopped(s)) return false;
            if (allAccountsSpentToday(s)) {
                android.util.Log.i("TBHelper", "event account_cycle_retry_skipped {}");
                break;
            }
            try {
                // Twelve seconds, not six: relaunching TeraBox as a clean task in quick
                // succession made it stop responding, and Android's "TeraBox isn't
                // responding" dialog then blocked the next attempt entirely.
                Thread.sleep(12000L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return false;
            }
            if (stopped(s)) return false;
            dismissNotRespondingDialog(s);
            android.util.Log.i("TBHelper",
                    "event account_cycle_retry {\"attempt\":" + (attempt + 1) + "}");
            if (stopped(s)) return false;
            switched = switchToNextAccount(s);
        }
        if (stopped(s)) return false;
        if (!switched) {
            android.util.Log.i("TBHelper", "event account_cycle_no_switch {}");
            return false;
        }
        // The entry-failure streak belongs to the account that could not open the
        // page. Carrying it across the switch would make the NEXT account look
        // unusable on its first failure: measured 2026-12-08, 36 failures were
        // accumulated on one account and the old rule then refused every handover
        // because of them. Reset here so each account is judged on its own tries.
        boolean entryDriven = benefitEntryFailures() >= ENTRY_FAILURE_LIMIT;
        resetBenefitEntryFailures();
        android.util.Log.i("TBHelper", "event benefit_entry_failures_reset {}");
        if (stopped(s)) return false;
        boolean booked = scheduleCycleRun(s);
        // Count only a booked run: booking can fail (no alarm service), and a
        // consumed quota with no run behind it silently lowers the daily cap.
        //
        // A handover forced by a withheld benefits page must NOT consume the cycle
        // budget. MEASURED 2026-12-09 09:03:46: every account's pool was empty, so
        // every "진행 불가" switch burned one cycle until
        //     account_cycle_limit {"cycles":12}
        // and the helper sat on the last account for the rest of the day. The cap
        // exists to stop a productive rotation from looping; a switch that gained
        // nothing is free, because the next account may have a page and the cap
        // would otherwise be spent before it is reached.
        if (booked && !entryDriven) {
            setCycleCount(s, cycles + 1);
        }
        android.util.Log.i("TBHelper",
                "event account_cycle_run_booked {\"booked\":" + booked
                        + ",\"entryDriven\":" + entryDriven + "}");
        return booked;
    }

    /**
     * One-line evidence of what the benefits page showed when an account was
     * judged spent: any readable N/M counter, how many claimed tier labels were
     * visible, and the counted rounds. Settles "early stop vs truly spent"
     * without revisiting the device.
     */
    private static void logSpentSnapshot(RewardAccessibilityService s, String accountId) {
        try {
            List<a.A> nodes = s.F();
            String progress = "";
            int claimed = 0;
            int total = 0;
            if (nodes != null) {
                total = nodes.size();
                for (a.A node : nodes) {
                    if (node == null || !node.h || !"com.dubox.drive".equals(node.a)) {
                        continue;
                    }
                    String label = text(node);
                    if (label.isEmpty()) {
                        continue;
                    }
                    if (progress.isEmpty()) {
                        Matcher m = PROGRESS.matcher(label);
                        if (m.find()) {
                            progress = m.group(1) + "/" + m.group(2);
                        }
                    }
                    if (isClaimedLabel(node.d) || isClaimedLabel(node.e)) {
                        claimed++;
                    }
                }
            }
            android.util.Log.i("TBHelper", "event account_spent_snapshot {\"account\":\""
                    + accountId + "\",\"progress\":\"" + progress + "\",\"claimed\":" + claimed
                    + ",\"nodes\":" + total + ",\"counted\":"
                    + accountRounds(s, accountId) + "}");
            auditAppend(s, "spent " + accountId + " prog "
                    + (progress.isEmpty() ? "?" : progress) + " claimed " + claimed
                    + " counted " + accountRounds(s, accountId));
        } catch (RuntimeException ignored) {
            // diagnostics only
        }
    }

    /**
     * Day audit trail, separate from the rotating event log.
     *
     * logcat rotates in minutes and the event list caps at a few hundred, so a
     * morning verdict is gone by evening - exactly when it gets questioned.
     * Verdict-class lines (spent snapshots, calibrations) are duplicated here
     * under a day-gated key (capped, ASCII only) and shown on the History tab,
     * so any day's "early vs truly spent" answer stays answerable on device.
     */
    private static void auditAppend(Context context, String line) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return;
            }
            String key = "audit_" + today();
            String raw = p.getString(key, "");
            String entry = hhmm(System.currentTimeMillis()) + " " + line;
            if (raw.isEmpty()) {
                p.edit().putString(key, entry).apply();
                return;
            }
            String[] lines = raw.split("\n");
            StringBuilder sb = new StringBuilder();
            int start = Math.max(0, lines.length - 79);
            for (int i = start; i < lines.length; i++) {
                if (sb.length() > 0) {
                    sb.append('\n');
                }
                sb.append(lines[i]);
            }
            sb.append('\n').append(entry);
            p.edit().putString(key, sb.toString()).apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static String hhmm(long ms) {
        java.util.Calendar c = java.util.Calendar.getInstance();
        c.setTimeInMillis(ms);
        int h = c.get(java.util.Calendar.HOUR_OF_DAY);
        int m = c.get(java.util.Calendar.MINUTE);
        return (h < 10 ? "0" + h : "" + h) + ":" + (m < 10 ? "0" + m : "" + m);
    }

    /** Appends today's audit lines to the History view. No-op when empty. */
    public static void appendDayAudit(Object context, Object view) {
        if (!(context instanceof Context) || !(view instanceof android.widget.TextView)) {
            return;
        }
        try {
            String raw = a.g.s((Context) context).getString("audit_" + today(), "");
            if (raw == null || raw.isEmpty()) {
                return;
            }
            ((android.widget.TextView) view).append("\n\n=== day audit ===\n" + raw);
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    /**
     * Clears Android's "app isn't responding" dialog if it is up. Safe to call often.
     *
     * Exposed so the round loop can call it: the dialog steals focus, and every node
     * read while it is up returns the dialog's own contents instead of TeraBox's.
     */
    public static void clearNotResponding(Object service) {
        if (service instanceof RewardAccessibilityService) {
            rememberService(service);
            dismissNotRespondingDialog((RewardAccessibilityService) service);
        }
    }

    /**
     * True when a full-screen promo/event dialog covers the home screen.
     *
     * The tell is the "지금 보기" style CTA plus the absence of the home markers:
     * a real home screen always carries the tab bar and the storage card, and these
     * dialogs replace them. Kept conservative so a normal home screen is never
     * mistaken for a popup - mistaking one would tap a random close position.
     */
    static boolean isPromoDialogShowing(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) {
            return false;
        }
        if (homeMarkersVisible(nodes)) {
            return false;
        }
        boolean cta = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label.contains("\uc9c0\uae08 \ubcf4\uae30")
                    || label.contains("\ud655\uc778")
                    || label.contains("\uc9c0\uae08 \uc5f4\uae30")) {
                cta = true;
                break;
            }
        }
        return cta;
    }

    /**
     * Finds the X of a promo dialog.
     *
     * These dialogs put a small, untagged Image close to the horizontal centre and
     * below the middle of the screen: measured 2026-12-09 the X was 44x44 centred at
     * (540,1650) on 1080x2340. Position is expressed as a fraction so it holds on
     * other screens, and the chest's own `/close` (top-right area) is excluded by
     * requiring the node to be near the horizontal centre.
     */
    static a.A findPromoDialogClose(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || screenW <= 0 || screenH <= 0) {
            return null;
        }
        int w0 = screenW;
        int h0 = screenH;
        int maxSide = Math.max(40, w0 * 110 / 1000);
        a.A best = null;
        int bestArea = Integer.MAX_VALUE;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String cls = node.b == null ? "" : node.b;
            if (!cls.endsWith("Image") && !cls.endsWith("View")) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w <= 0 || h <= 0 || w > maxSide || h > maxSide) {
                continue;
            }
            int cx = node.a();
            int cy = node.b();
            // Near the horizontal centre, lower half of the screen.
            if (Math.abs(cx - w0 / 2) > w0 * 8 / 100) {
                continue;
            }
            if (cy < h0 * 55 / 100 || cy > h0 * 85 / 100) {
                continue;
            }
            int area = w * h;
            if (area < bestArea) {
                bestArea = area;
                best = node;
            }
        }
        return best;
    }

    /**
     * Closes the promo popups a freshly installed or freshly cleared TeraBox shows.
     *
     * MEASURED 2026-12-09 on the Motorola Edge 30 after the app data was cleared:
     * every launch could land on one of these instead of the home screen, and each
     * one blocks the benefits scan until something dismisses it.
     *
     *   - onboarding/tutorial: full-screen video page, `tv_back` = "건너뛰기"
     *   - "초보자 미션": CommonWebViewActivity whose only exit is `left_button`
     *   - "일일 혜택 제공" reward panel: this one is NOT closed blindly - it holds
     *     the real `watch` button, so the caller must use it (see isDailyBenefitPanel)
     *
     * The page-specific exits are used rather than a global Back because Back on the
     * tutorial page is ignored by some builds, and Back on the benefits panel would
     * throw away the entry the round is looking for.
     *
     * @return true when something was dismissed
     */
    public static boolean dismissStartupPopup(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            // Never touch the daily-benefit panel: its "영상 시청" button is the entry
            // the whole run is trying to reach.
            if (isDailyBenefitPanel(nodes)) {
                return false;
            }
            String pkg = "";
            for (a.A node : nodes) {
                if (node != null && node.a != null && !node.a.isEmpty()) {
                    pkg = node.a;
                    break;
                }
            }
            boolean host = "com.dubox.drive".equals(pkg);
            for (a.A node : nodes) {
                if (node == null || !node.h || node.c == null) {
                    continue;
                }
                String rid = node.c;
                // "건너뛰기" on the tutorial page.
                if (rid.endsWith("/tv_back")) {
                    boolean tapped = s.tapBlind(node.a(), node.b());
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"tv_back\",\"accepted\":"
                                    + tapped + "}");
                    if (tapped) {
                        Thread.sleep(1500L);
                        return true;
                    }
                }
                // Event/seasonal dialogs ("2026을 열어보세요 나의 이야기") expose their
                // X as `ivClose`. MEASURED 2026-12-09 on a 1080x2340 Samsung, from the
                // live tree:
                //   ivClose       bounds=[458,1569][621,1732]  clk=true
                //   ivActivityImg bounds=[125,472][955,1569]
                // The id is exact, so use it before any shape matching.
                if (rid.endsWith("/ivClose")) {
                    boolean tapped = s.tapBlind(node.a(), node.b());
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"ivClose\",\"accepted\":"
                                    + tapped + "}");
                    if (tapped) {
                        Thread.sleep(1500L);
                        return true;
                    }
                }
                if (host && rid.endsWith("/img_close")) {
                    boolean tapped = tapNodeOrBlind(s, node);
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"img_close\",\"accepted\":"
                                    + tapped + "}");
                    if (tapped) {
                        Thread.sleep(1000L);
                        return true;
                    }
                }
                if (host && rid.endsWith("/tv_cancel")) {
                    boolean tapped = tapNodeOrBlind(s, node);
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"tv_cancel\",\"accepted\":"
                                    + tapped + "}");
                    if (tapped) {
                        Thread.sleep(1000L);
                        return true;
                    }
                }
                if (host && rid.endsWith("/left_button") && !isGoldOrBenefitWebView(nodes)) {
                    boolean tapped = s.tapBlind(node.a(), node.b());
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"left_button\",\"accepted\":"
                                    + tapped + "}");
                    if (tapped) {
                        Thread.sleep(1500L);
                        return true;
                    }
                }
            }
            if (host) {
                for (a.A node : nodes) {
                    if (node == null || !node.h) {
                        continue;
                    }
                    String label = text(node).trim();
                    if (label.equals("백업 잠시 보류")) {
                        boolean tapped = tapNodeOrBlind(s, node);
                        android.util.Log.i("TBHelper",
                                "event startup_popup_dismissed {\"label\":\"백업 잠시 보류\",\"accepted\":"
                                        + tapped + "}");
                        if (tapped) {
                            Thread.sleep(1000L);
                            return true;
                        }
                    }
                }
            }
            // Event/seasonal dialogs ("2026을 열어보세요 나의 이야기", reward chest
            // leftovers) are WebView-less native popups: their X carries no resource
            // id, so match the shape instead - a small Image inside the middle of the
            // screen that sits above the home content. MEASURED 2026-12-09 on a
            // 1080x2340 Samsung: the X was a 44x44 Image centred at (540,1650), while
            // the chest's own X (`/close`) sits at (1034,1464) and must NOT be
            // touched here - the chest is the entry the round needs.
            if (isPromoDialogShowing(nodes)) {
                a.A x = findPromoDialogClose(nodes, deviceScreenWidth(s),
                        deviceScreenHeight(s));
                if (x != null) {
                    boolean tapped = s.tapBlind(x.a(), x.b());
                    android.util.Log.i("TBHelper",
                            "event startup_popup_dismissed {\"id\":\"promo_close\",\"accepted\":"
                                    + tapped + ",\"x\":" + x.a() + ",\"y\":" + x.b() + "}");
                    if (tapped) {
                        Thread.sleep(1500L);
                        return true;
                    }
                }
            }
            return false;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * True when the "일일 혜택 제공" panel with the rewarded-video entry is up.
     *
     * Anchored on the two ids only that panel has: the `watch` button and either the
     * benefit heading or the progress label. Kept separate from
     * {@link #benefitsPanelVisible(List)} because that one also accepts the reward
     * list itself, while this asks specifically about the popup a home tap opens.
     */
    /**
     * True when the foreground TeraBox WebView is Gold Center or Benefits ("혜택"),
     * so dismissStartupPopup must not press its top-left back arrow (`left_button`).
     */
    private static boolean isGoldOrBenefitWebView(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String rid = node.c == null ? "" : node.c;
            String t = text(node).trim();
            if (rid.endsWith("/middle_title_text")
                    && (t.equals("Gold 센터") || t.equals("혜택") || t.equals("기프트카드"))) {
                return true;
            }
            if (t.equals("영상 시청") || t.equals("Gold 수령")) {
                return true;
            }
        }
        return false;
    }

    static boolean isDailyBenefitPanel(List<a.A> nodes) {
        if (nodes == null) {
            return false;
        }
        boolean watch = false;
        boolean heading = false;
        for (a.A node : nodes) {
            if (node == null) {
                continue;
            }
            String rid = node.c == null ? "" : node.c;
            if (rid.endsWith("/watch") || rid.endsWith("/watch_process")) {
                watch = true;
            }
            String label = text(node);
            if (label.contains("\uc77c\uc77c \ud61c\ud0dd \uc81c\uacf5")
                    || label.contains("\uc601\uc0c1 \uc2dc\uccad (")) {
                heading = true;
            }
        }
        return watch || (heading && watch);
    }

    /**
     * Clears Android's "app isn't responding" dialog by choosing to wait.
     *
     * Relaunching TeraBox repeatedly can provoke it, and while it is up every later
     * step reads the system dialog instead of TeraBox - one switch attempt reported
     * "host_main_not_reached" with the dialog's own buttons in its node list.
     *
     * "Wait" is tried first because it keeps the app running. It is not reliable on
     * its own: on two occasions the dialog was still there twenty minutes later, and
     * every switch attempt in between failed against it. So if the dialog survives
     * the wait, the app is closed instead.
     *
     * Closing is safe for the session. The concern that it would force a fresh login
     * proved unfounded: the dialog was closed by hand on 09-30 04:12 and TeraBox came
     * back already signed in, and killing the process outright (12:57 the same day)
     * also returned to the same account. The caller relaunches, and the sign-in
     * survives either way.
     */
    private static void dismissNotRespondingDialog(RewardAccessibilityService s) {
        try {
            if (!notRespondingShowing(s)) {
                return;
            }
            if (tapDialogRow(s, WAIT_LABELS, "anr_dialog_waited")) {
                Thread.sleep(3000L);
                if (!notRespondingShowing(s)) {
                    android.util.Log.i("TBHelper", "event anr_dialog_cleared_by_wait {}");
                    return;
                }
            }
            // Still there. Close the app and bring it back, which is what actually
            // clears this dialog.
            if (tapDialogRow(s, CLOSE_LABELS, "anr_dialog_closed_app")) {
                Thread.sleep(2000L);
                launchHostCleanTask(s);
                Thread.sleep(3000L);
                android.util.Log.i("TBHelper", "event anr_dialog_host_relaunched {\"clear\":"
                        + !notRespondingShowing(s) + "}");
                return;
            }
            // Neither row could be tapped. Home at least takes the dialog off the
            // screen; the caller relaunches TeraBox.
            s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_HOME);
            Thread.sleep(2000L);
            android.util.Log.i("TBHelper", "event anr_dialog_home {}");
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort
        }
    }

    /** Rows that keep the app alive. */
    static final String[] WAIT_LABELS = {"\ub300\uae30", "wait"};

    /**
     * Rows that end the app.
     *
     * "닫기" on its own is deliberately included but only ever consulted while the
     * not-responding text is on screen, so it cannot match one of TeraBox's own
     * close buttons.
     */
    static final String[] CLOSE_LABELS = {
        "\uc571 \ub2eb\uae30", "\uc571 \uc885\ub8cc", "\ub2eb\uae30", "close app", "close"
    };

    /** Whether Android's not-responding dialog is on screen. */
    private static boolean notRespondingShowing(RewardAccessibilityService s) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null) {
                continue;
            }
            if (isNotRespondingText(text(node))) {
                return true;
            }
        }
        return false;
    }

    /**
     * Whether a label is the not-responding dialog's message.
     *
     * Matched on the message fragment, not the whole string, because the app name is
     * part of it: the observed label was "TeraBox이(가) 응답하지 않음".
     */
    static boolean isNotRespondingText(String label) {
        if (label == null) {
            return false;
        }
        return label.contains("\uc751\ub2f5\ud558\uc9c0 \uc54a\uc74c")
                || label.contains("isn't responding")
                || label.contains("keeps stopping");
    }

    /**
     * Whether a label is one of the dialog's buttons.
     *
     * Compared after trimming and ignoring case, and only for short labels, so the
     * dialog's own message cannot match a button.
     */
    static boolean matchesDialogRow(String label, String[] wanted) {
        if (label == null) {
            return false;
        }
        String s = label.trim();
        if (s.isEmpty() || s.length() > 20) {
            return false;
        }
        for (String want : wanted) {
            if (s.equalsIgnoreCase(want)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Taps the dialog row whose label matches one of {@code labels}.
     *
     * The visible flag is ignored on purpose: these rows have come back with
     * h=false, and requiring exact equality once meant the tap was never attempted
     * at all, leaving two switch attempts to die with the dialog still in front.
     *
     * @return true when a row was tapped
     */
    private static boolean tapDialogRow(RewardAccessibilityService s, String[] labels,
                                        String event) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null) {
                continue;
            }
            String label = text(node).trim();
            if (!matchesDialogRow(label, labels)) {
                continue;
            }
            if (node.a() <= 0 || node.b() <= 0) {
                continue;
            }
            s.tapBlind(node.a(), node.b());
            android.util.Log.i("TBHelper", "event " + event + " {\"label\":\"" + label
                    + "\",\"x\":" + node.a() + ",\"y\":" + node.b() + "}");
            return true;
        }
        return false;
    }

    /**
     * Waits until the storage line is readable, i.e. the home screen has settled.
     *
     * @return true when the line appeared within the timeout
     */
    private static boolean awaitAccountLine(RewardAccessibilityService s, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (!stopped(s) && System.currentTimeMillis() < deadline) {
            if (!accountIdFromNodes(s.F()).isEmpty()) {
                return true;
            }
            Thread.sleep(800L);
        }
        return false;
    }

    /**
     * Drives TeraBox's account switch to the next account that has not run today.
     *
     * The tap sequence mirrors what a person does: avatar, switch-account, the
     * "add account" row of the login history, the Google button, then the target
     * email in Google's own picker. Display names cannot be used to choose (two
     * accounts here share one) so the choice is made on the email, which is unique
     * and appears in the picker; the login-history row only gets us to the login
     * page. Success is judged by the storage line changing, not by any name.
     *
     * @return true when TeraBox came back on a different account
     */
    public static boolean switchToNextAccount(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        // The switch is triggered from the benefits page, which shows no storage line,
        // so reading it here returns nothing. Falling back to the stored id matters:
        // with an empty "before" any "after" looked like a change, so picking the
        // account that was already signed in was reported as a successful switch and
        // the next run hit the same exhausted account.
        String rawBefore = accountIdFromNodes(s.F());
        String before = rawBefore.isEmpty()
                ? pref(s, KEY_ACCOUNT_ID, "")
                : resolveAccountKey(s, rawBefore);
        try {
            if (!launchHostCleanTask(s)) {
                return false;
            }
            // Wait on a node the home screen always has rather than on the window
            // class: the class lags and a wait for "MainActivity" timed out while the
            // home screen was already up.
            if (!awaitResource(s, "iv_avatar", 30000L)) {
                // Almost always the "TeraBox isn't responding" dialog sitting in front:
                // its window owns the node tree, so the avatar is genuinely not there to
                // find. Clear it and look again before giving up - two switch attempts
                // in a row died here with the dialog's own buttons in the log.
                dismissNotRespondingDialog(s);
                if (!awaitResource(s, "iv_avatar", 25000L)) {
                    logStep(s, "host_main_not_reached");
                    return false;
                }
            }
            // The avatar appearing is not the same as the home screen being ready to
            // take a tap: a switch attempted right after a relaunch found the avatar,
            // tapped three times and got nothing, reporting an empty node list. The
            // storage line is the last thing to arrive, so waiting for it means the
            // screen has finished settling.
            awaitAccountLine(s, 15000L);
            Thread.sleep(2500L);

            // The side menu is a drawer, not an activity, so it is confirmed by the
            // switch-account entry appearing. Tapping once and sleeping was not
            // enough: a missed tap left every later step working on the wrong screen,
            // which is how this used to report "google button not found" while still
            // sitting on the side menu.
            if (!tapUntil(s, "iv_avatar", "switch_account", 5)) {
                logStep(s, "side_menu_not_opened");
                return false;
            }
            logStep(s, "ok_side_menu");

            if (!tapResource(s, "switch_account")) {
                logStep(s, "switch_entry_not_found");
                return false;
            }
            // The login history lists accounts as tv_name rows.
            if (!awaitResource(s, "tv_name", 20000L)) {
                logStep(s, "login_history_not_opened");
                return false;
            }
            logStep(s, "ok_login_history");
            registeredSwitchNames = extractRegisteredSwitchNames(s.F());
            android.util.Log.i("TBHelper",
                    "event registered_switch_names {\"count\":" + registeredSwitchNames.size()
                            + ",\"names\":\"" + registeredSwitchNames + "\"}");
            Thread.sleep(1500L);

            // The last name row is "add account"; it opens the login page without
            // implying a particular account. Check for the login page before each
            // tap, not only after: the first tap often lands, and retrying then
            // failed looking for a history row that was no longer on screen.
            boolean opened = awaitLabel(s, "\uacc4\uc18d\ud558\uae30", 1000L);
            for (int attempt = 0; attempt < 3 && !opened; attempt++) {
                if (!tapLastResource(s, "tv_name")) {
                    logStep(s, "history_row_not_found");
                    return false;
                }
                // "Google를 통해 계속하기" identifies the login page. Waiting on plain
                // "Google" was wrong: the login history itself says "Google 계정으로
                // 로그인" under every row, so the wait passed while still on the list
                // and the next step then looked for a button that was not there.
                opened = awaitLabel(s, "\uacc4\uc18d\ud558\uae30", 15000L);
            }
            if (!opened) {
                logStep(s, "login_page_not_opened");
                return false;
            }
            logStep(s, "ok_login_page");
            Thread.sleep(1500L);

            if (!tapLabelBlind(s, "Google", "\uacc4\uc18d\ud558\uae30")) {
                logStep(s, "google_button_not_found");
                return false;
            }
            if (!awaitPackage(s, "com.google.android.gms", 25000L)) {
                logStep(s, "google_picker_not_opened");
                return false;
            }
            // The picker is readable through readForeignWindow (F() keeps to
            // TeraBox). Wait for the rows rather than pausing a fixed time.
            if (!awaitForeignLabel(s, "com.google.android.gms", "@", 25000L)) {
                logStep(s, "google_picker_empty");
                return false;
            }
            logStep(s, "ok_picker_readable");
            Thread.sleep(1200L);

            if (stopped(s)) return false;
            String picked = tapUntriedEmail(s);
            if (picked == null) {
                logStep(s, "no_untried_email");
                // Leaving the Google picker open strands the phone on a system dialog:
                // the run has ended, so nothing else would ever dismiss it. Back out
                // and put TeraBox in front again before giving up.
                dismissAccountPicker(s);
                return false;
            }
            markEmailTried(s, picked);
            android.util.Log.i("TBHelper",
                    "event account_switch_email {\"email\":\"" + picked + "\"}");

            if (!awaitPackage(s, "com.dubox.drive", 60000L)) {
                logStep(s, "host_did_not_return");
                return false;
            }
            // Poll for the storage line instead of sleeping a fixed time. A fixed
            // eight seconds was not always enough, and reading an empty line made a
            // switch that had in fact worked look like a failure - the retry then
            // skipped that account and went to the next one, leaving rounds unclaimed.
            //
            // The old 3s sleep before this poll was pure delay in the common case:
            // awaitPackage has already confirmed TeraBox is foreground, and
            // awaitAccountLine re-reads the tree every 800ms. Measured 2026-12-03
            // 14:24 on the Motorola device, the whole email->result span was 34s
            // with a 25s awaitAccountLine timeout follow-up; the fixed 3s sat
            // inside it. The poll itself is the readiness signal, so start it
            // immediately and let it decide.
            // Signing in makes TeraBox busy enough that Android raises its "isn't
            // responding" dialog. While that dialog has focus the node tree belongs to
            // it, not to TeraBox, so the storage line reads as absent and a successful
            // switch is scored as a failure. Clear it first, and again mid-poll because
            // it can appear a moment later.
            dismissNotRespondingDialog(s);
            if (!awaitAccountLine(s, 18000L)) {
                dismissNotRespondingDialog(s);
                awaitAccountLine(s, 18000L);
            }

            String afterStorage = accountIdFromNodes(s.F());
            if (afterStorage.isEmpty()) {
                // Still unreadable. Rather than call the switch a failure - which sends
                // the cycle off to another address and abandons an account that is in
                // fact signed in - relaunch once and look again. A switch that had
                // worked was scored as failed here, and the run stopped 165 rounds
                // short.
                if (stopped(s)) return false;
                logStep(s, "after_unreadable_relaunch");
                launchHostCleanTask(s);
                dismissNotRespondingDialog(s);
                awaitAccountLine(s, 25000L);
                afterStorage = accountIdFromNodes(s.F());
            }
            boolean pickedMatchesBefore = sameAccountEmail(picked, before, s);
            boolean changed = isAccountSwitchChanged(
                    before, afterStorage, picked, pickedMatchesBefore);
            String after = afterStorage;
            if (changed) {
                after = accountIdForEmailAndStorage(s, picked, afterStorage);
                rememberEmailAccount(s, picked, after);
                if (after.equals(afterStorage)) {
                    rememberEmailAtStorage(s, afterStorage, picked);
                }
                try {
                    SharedPreferences p = a.g.s(s);
                    String seen = p.getString(KEY_ACCOUNT_ORDER, "");
                    SharedPreferences.Editor ed = p.edit()
                            .putString("email_of_" + after, picked)
                            .putString("email_shown_" + after, picked);
                    if (!seen.contains("|" + after + "|")) {
                        ed.putString(KEY_ACCOUNT_ORDER,
                                (seen.isEmpty() ? "|" : seen) + after + "|");
                    }
                    ed.apply();
                } catch (RuntimeException ignored) {
                    // bookkeeping only
                }
                rememberAccount(s, after);
                rememberAccountName(s, after, pickedDisplayName);
            }
            android.util.Log.i("TBHelper", "event account_switch_result {\"before\":\""
                    + before + "\",\"after\":\"" + after + "\",\"changed\":" + changed + "}");
            return changed;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            logStep(s, "exception");
            return false;
        }
    }

    /**
     * Taps {@code tapId} until {@code expectId} appears.
     *
     * For results that are not a new activity, so there is no window change to wait
     * on: the drawer opening only shows up as a new node.
     */
    private static boolean tapUntil(RewardAccessibilityService s, String tapId,
                                    String expectId, int attempts)
            throws InterruptedException {
        boolean tappedAnything = false;
        for (int i = 0; i < attempts; i++) {
            if (findResource(s, expectId) != null) {
                return true;
            }
            if (!tapResource(s, tapId)) {
                android.util.Log.i("TBHelper", "event tap_until_failed {\"tap\":\"" + tapId
                        + "\",\"expect\":\"" + expectId + "\",\"reason\":\"tap_not_dispatched\""
                        + ",\"attempt\":" + i + "}");
                return false;
            }
            tappedAnything = true;
            for (int waited = 0; waited < 6; waited++) {
                Thread.sleep(700L);
                if (findResource(s, expectId) != null) {
                    return true;
                }
            }
        }
        boolean ok = findResource(s, expectId) != null;
        if (!ok) {
            // Silent before: the account name/email learning returned without a trace,
            // so there was no way to tell whether the drawer never opened or the
            // expected row simply was not there.
            android.util.Log.i("TBHelper", "event tap_until_failed {\"tap\":\"" + tapId
                    + "\",\"expect\":\"" + expectId + "\",\"reason\":\"expect_never_appeared\""
                    + ",\"tapped\":" + tappedAnything + "}");
        }
        return ok;
    }

    /** Waits for a node with this resource id to be on screen. */
    private static boolean awaitResource(RewardAccessibilityService s, String tail, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (!stopped(s) && System.currentTimeMillis() < deadline) {
            if (findResource(s, tail) != null) {
                return true;
            }
            Thread.sleep(800L);
        }
        return findResource(s, tail) != null;
    }

    /** Waits for a visible label containing {@code needle} to be on screen. */
    private static boolean awaitLabel(RewardAccessibilityService s, String needle, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (!stopped(s) && System.currentTimeMillis() < deadline) {
            if (findLabel(s, needle) != null) {
                return true;
            }
            Thread.sleep(800L);
        }
        return findLabel(s, needle) != null;
    }

    /** Waits for a label in a window owned by another package. */
    private static boolean awaitForeignLabel(RewardAccessibilityService s, String pkg,
                                            String needle, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (!stopped(s) && System.currentTimeMillis() < deadline) {
            if (hasForeignLabel(s, pkg, needle)) {
                return true;
            }
            Thread.sleep(800L);
        }
        return hasForeignLabel(s, pkg, needle);
    }

    /**
     * Whether a label is on the focused window, whoever owns it.
     *
     * Goes through readForeignWindow because F() keeps to TeraBox's own windows and
     * so cannot see Google's account picker.
     */
    private static boolean hasForeignLabel(RewardAccessibilityService s, String pkg, String needle) {
        List<a.A> nodes = s.readForeignWindow(pkg);
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node != null && node.h && text(node).contains(needle)) {
                return true;
            }
        }
        return false;
    }

    /** First visible node whose label contains {@code needle}, or null. */
    private static a.A findLabel(RewardAccessibilityService s, String needle) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return null;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            if (text(node).contains(needle) && node.a() > 0 && node.b() > 0) {
                return node;
            }
        }
        return null;
    }

    /** First visible node whose resource id ends with {@code tail}, or null. */
    private static a.A findResource(RewardAccessibilityService s, String tail) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return null;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (node.c.endsWith("/" + tail) && node.a() > 0 && node.b() > 0) {
                return node;
            }
        }
        return null;
    }

    /**
     * Records a switch step that could not proceed, along with what was on screen.
     *
     * The step name alone was not enough to tell "the screen never arrived" from
     * "the screen arrived but the control was not matched", so the foreground
     * package and a few visible labels go in the log too.
     */
    private static void logStep(RewardAccessibilityService s, String detail) {
        StringBuilder labels = new StringBuilder();
        try {
            List<a.A> nodes = s.F();
            if (nodes != null) {
                int shown = 0;
                for (a.A node : nodes) {
                    if (node == null || !node.h || shown >= 6) {
                        continue;
                    }
                    String label = text(node);
                    if (label.isEmpty() || label.length() > 40) {
                        continue;
                    }
                    if (labels.length() > 0) {
                        labels.append(" | ");
                    }
                    labels.append(label);
                    shown++;
                }
            }
        } catch (RuntimeException ignored) {
            // diagnostics only
        }
        android.util.Log.i("TBHelper", "event account_switch_step {\"detail\":\"" + detail
                + "\",\"pkg\":\"" + s.o + "\",\"labels\":\"" + labels + "\"}");
    }

    private static void log(String event, String detail) {
        android.util.Log.i("TBHelper",
                "event " + event + " {\"detail\":\"" + detail + "\"}");
    }

    /**
     * Waits for a package to reach the foreground.
     *
     * Reads the node tree each round rather than only polling the cached field:
     * that field is refreshed as a side effect of reading the tree (or of an
     * accessibility event), so a loop that merely inspected it could spin for the
     * whole timeout while the screen had in fact already changed. That is exactly
     * what happened - the switch gave up after 25s with TeraBox already in front.
     */
    private static boolean awaitPackage(RewardAccessibilityService s, String pkg, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (System.currentTimeMillis() < deadline) {
            if (stopped(s)) {
                return false;
            }
            s.F();
            if (pkg.equals(s.o)) {
                return true;
            }
            Thread.sleep(1000L);
        }
        s.F();
        return pkg.equals(s.o);
    }

    /** Taps the first visible node whose resource id ends with {@code tail}. */
    /**
     * True when the screen is TeraBox's "보상 완료" (reward received) panel.
     *
     * That panel is a confirmation, not an advertisement: `tv_get_success` reads
     * "보상 완료" and `tv_gold_count` already holds the Gold this ad paid. Measured
     * on 11-10 with a 400ms screen sampler: the panel is up **3.4s** after
     * `ad_returned_naturally`, while the round only moved on **13.7s** later - so the
     * helper was waiting ~10s on a screen that had already settled the reward.
     *
     * Seeing it is proof the reward was granted, which is what lets the caller stop
     * waiting for the promo modal that follows.
     */
    public static boolean isRewardConfirmedScreen(List<a.A> nodes) {
        return ScreenClassifier.rewardConfirmed(nodes);
    }

    /**
     * Escapes a TeraBox screen that has no usable control at all.
     *
     * Seen on 11-10: `ad_encountered_while_opening` with `nodeCount=24` and an empty
     * candidate list. The tree held no close id, no close label and nothing clickable,
     * so every named matcher and the anonymous-corner scan all came up empty, and the
     * three following rounds failed 2.5s apart with `benefit_dialog_unavailable`,
     * stopping a batch that still owed 298 rewards.
     *
     * A single guarded Back is the only remaining exit. It is refused while an ad is
     * genuinely playing inside the watch gate, so a paying creative is never cut short;
     * this only fires when the surface is inert.
     */
    public static boolean escapeUntaggedAdSurface(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        // Never leave a live ad before its gate: the reward would be lost.
        if (!mayCloseNow(lastAdStartMs)) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            if (!isUntaggedSurface(nodes)) {
                return false;
            }
            boolean back = s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            android.util.Log.i("TBHelper", "event untagged_surface_back {"
                    + "\"dispatchAccepted\":" + back + "}");
            if (back) {
                Thread.sleep(1200L);
            }
            return back;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * True when no visible node is tappable and none carries a resource id.
     *
     * That is the inert surface described in {@link #escapeUntaggedAdSurface}. Any
     * clickable node or any id at all means a normal matcher can act, so this must
     * stay false there.
     */
    static boolean isUntaggedSurface(List<a.A> nodes) {
        return ScreenClassifier.untaggedSurface(nodes);
    }

    /**
     * True when the only tappable node is a full-screen WebView.
     *
     * Seen in run25: `ad_encountered_while_opening` with
     * `candidates: "android.webkit.WebView clk=true box=0,89-1080,2340"` - the page body
     * itself was the only candidate, so `tapKnownCloseControl` tapped the page and
     * nothing changed. Four rounds failed inside 12 seconds that way.
     *
     * A WebView is never a close control, so when it is the only tappable node the
     * surface is inert. Back (or a task reset) is the only exit, and it is refused while
     * an ad is inside its watch gate.
     */
    static boolean isWebViewOnlySurface(List<a.A> nodes) {
        return inertSurfaceKind(nodes, 1080, 2400) != null;
    }

    /** Same check with the real screen size, so corner tests are resolution-independent. */
    static boolean isWebViewOnlySurface(List<a.A> nodes, int screenW, int screenH) {
        return inertSurfaceKind(nodes, screenW, screenH) != null;
    }

    /**
     * Which inert ad surface this tree is, or null when it is not one.
     *
     * Named so the escape can log which matcher fired. The escape has shipped since 0.9.141
     * but never fired in production, and without this there is no way to tell whether the
     * surface never appeared or the matcher was wrong. The screen size must be the LIVE
     * display box; zero/negative dimensions disable the corner checks rather than assuming
     * one measured resolution.
     */
    static String inertSurfaceKind(List<a.A> nodes) {
        return inertSurfaceKind(nodes, 1080, 2400);
    }

    /** Same check with the real screen size, so corner tests are resolution-independent. */
    static String inertSurfaceKind(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || nodes.isEmpty()) {
            return null;
        }
        // An untagged close icon in the top-left corner. Four of run2's timeouts showed
        // exactly "View 28,105-126,243" plus "Image 61,179-90,207" (centre ~77,174) with
        // clk=false on both, so no matcher could pick it up and the round waited out the
        // whole timeout. A tap at that corner is the same coordinate_gesture the helper
        // already uses for the 32 successful closes, it just had no candidate to aim at.
        if (hasCornerCloseIcon(nodes, screenW, screenH)) {
            return "corner_x";
        }
        // The same idea in the top-right corner. A Pangle creative on 11-17 held three
        // nested untagged nodes there, all clickable=false, so no click matcher could see
        // the X and a live ad burned the whole deadline.
        if (hasTopRightCloseIcon(nodes, screenW, screenH)) {
            return "top_right_x";
        }
        int tappable = 0;
        String kind = null;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String cls = node.b == null ? "" : node.b;
            String id = node.c == null ? "" : node.c;
            // A bare WebView is the ad's page body.
            boolean webView = cls.endsWith("WebView") && id.isEmpty();
            // MBridge leaves its video container on screen after the ad ends; run34
            // showed exactly this as the only candidate ("android.widget.LinearLayout
            // mbridge_vfpv clk=true box=0,865-1080,147..."), and three attempts in a row
            // tapped it with no effect.
            boolean mbridge = id.contains("mbridge_vfpv");
            // Pangle's reward container, seen in run35 round 7 attempt 2:
            // "android.widget.FrameLayout tt_video_reward_container clk=true". Three
            // different ad containers have now been observed holding the screen.
            boolean pangle = id.contains("tt_video_reward_container");
            // Controls that belong to the ad itself and never dismiss it. run42 showed
            // the mbridge surface carrying a sound toggle ("mbridge_sound_switch",
            // ImageView, clk=true) beside the container; treating that as "something
            // tappable" made the matcher bail out, so the escape never fired even though
            // mbridge_vfpv was on screen three times.
            boolean adChrome = id.contains("mbridge_sound_switch")
                    || id.contains("mbridge_top_control")
                    || cls.endsWith("TextView")
                    || cls.endsWith("ImageView")
                    || cls.endsWith("Image");
            // A preloader that never finishes: 11-11 round 16-18 showed a tree of nothing
            // but mlc_pre_loader_container / mlc_pre_loader_icon with every node
            // clk=false vis=false, so no matcher could act and three rounds failed in
            // eight seconds. It is an ad container waiting for a creative that never came.
            boolean preloader = id.contains("mlc_pre_loader");
            if (webView && kind == null) {
                kind = "webview";
            } else if (mbridge && kind == null) {
                kind = "mbridge";
            } else if (pangle && kind == null) {
                kind = "pangle";
            } else if (preloader && kind == null) {
                kind = "preloader";
            }
            if (node.f) {
                tappable++;
                if (!webView && !mbridge && !pangle && !adChrome) {
                    // Something other than the ad body or its own chrome can be tapped.
                    return null;
                }
            }
        }
        // A tree of only inert preloader nodes has nothing tappable at all; the loop above
        // returns null on any real control, so reaching here with a kind set is enough.
        if ("preloader".equals(kind)) {
            return kind;
        }
        return tappable > 0 ? kind : null;
    }

    /** Minimum gap between inert-surface escapes, so a surviving container is not spammed. */
    private static final long INERT_ESCAPE_COOLDOWN_MS = 15000L;

    /**
     * True when a small, non-clickable X sits untagged in the top-right corner.
     *
     * The corner test used to compare against literal 1080/320 pixels, which only
     * matches the phone it was measured on. This helper runs on many devices, so the
     * corner is expressed as a fraction of the screen instead: the observed glyph
     * centre was (971,226) on 1080x2400, i.e. x>81% of width and y<13% of height.
     * Zero/negative dimensions return false; the caller must pass the live screen.
     */
    static boolean hasTopRightCloseIcon(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || nodes.isEmpty() || screenW <= 0 || screenH <= 0) {
            return false;
        }
        boolean glyph = false;
        boolean wrapper = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w <= 0 || h <= 0) {
                continue;
            }
            int cx = (node.i + node.k) / 2;
            int cy = (node.j + node.l) / 2;
            // Top-right corner: right 19% of width, top 13% of height.
            if (cx < screenW * 81 / 100 || cx > screenW || cy > screenH * 13 / 100) {
                continue;
            }
            String cls = node.b == null ? "" : node.b;
            if (cls.endsWith("Image") && w <= 70 && h <= 70) {
                glyph = true;
            } else if (cls.endsWith("View") && w >= 70 && w <= 200 && h >= 80 && h <= 220) {
                wrapper = true;
            }
        }
        return glyph && wrapper;
    }

    /**
     * The centre of the untagged top-right X, as (x, y), or null.
     *
     * A Pangle creative on 11-17 rendered its close control as three nested nodes -
     * View 908,159-1035,294 / View 942,159-1026,243 / Image 956,207-1009,263 - all with
     * clickable=false. Every click-based matcher skipped them, so a live ad sat for the
     * whole 150s budget and the round was force-restarted; pangle_close_tapped then hit
     * (982,235) one second afterwards. Tapping the wrapper's centre is what works.
     */
    static int[] topRightCloseCentre(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || screenW <= 0 || screenH <= 0) {
            return null;
        }
        // Tap the glyph, not the wrapper. The wrapper's bottom edge sits on the artwork
        // and tapping its centre missed: at 908,223-1035,355 the wrapper centre is
        // (971,289) and that did nothing, while the Image inside it - 956,268-1009,324,
        // centre (982,296) - is the actual hit area. The same shape at y=159 gave centre
        // (982,235), which is the coordinate that closed the ad on 11-17.
        int[] glyph = null;
        int[] wrapper = null;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w <= 0 || h <= 0) {
                continue;
            }
            int cx = (node.i + node.k) / 2;
            int cy = (node.j + node.l) / 2;
            if (cx < screenW * 81 / 100 || cx > screenW || cy > screenH * 17 / 100) {
                continue;
            }
            String cls = node.b == null ? "" : node.b;
            if (cls.endsWith("Image") && w <= 70 && h <= 70) {
                if (glyph == null) {
                    glyph = new int[] {cx, cy};
                }
            } else if (cls.endsWith("View") && w >= 70 && w <= 200 && h >= 80 && h <= 220) {
                if (wrapper == null) {
                    wrapper = new int[] {cx, cy};
                }
            }
        }
        return glyph != null ? glyph : wrapper;
    }

    /**
     * True when a small, non-clickable icon sits in the top-left corner.
     *
     * The shape is always the same: an outer View about 98x138 px starting at (28,105) and
     * an Image about 29x28 px centred near (77,174). Both report clk=false, so no
     * clickable-based matcher sees them, but a tap at the centre closes the end card - the
     * same coordinate_gesture that succeeds 32 times per batch on tagged controls.
     *
     * The bounds check is a fraction of the live screen, so an ordinary ad's artwork
     * cannot match. Zero/negative dimensions return false.
     */
    static boolean hasCornerCloseIcon(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || nodes.isEmpty() || screenW <= 0 || screenH <= 0) {
            return false;
        }
        boolean outer = false;
        boolean glyph = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            int w = node.k - node.i;
            int h = node.l - node.j;
            if (w <= 0 || h <= 0) {
                continue;
            }
            int cx = (node.i + node.k) / 2;
            int cy = (node.j + node.l) / 2;
            // Both parts must sit in the top-left corner: left 19% / top 11%.
            if (cx > screenW * 19 / 100 || cy > screenH * 11 / 100) {
                continue;
            }
            String cls = node.b == null ? "" : node.b;
            // The glyph: a small Image inside the corner (measured cy>=140 on 2400).
            if (cls.endsWith("Image") && w <= 60 && h <= 60 && cy >= screenH * 58 / 1000) {
                glyph = true;
            }
            // The wrapper: a modest View around it.
            else if (cls.endsWith("View") && w >= 60 && w <= 160 && h >= 90 && h <= 200) {
                outer = true;
            }
        }
        return glyph && outer;
    }

    /** When the last inert-surface escape ran. */
    private static volatile long lastInertEscapeAt = 0L;

    /**
     * Escapes a surface whose only tappable node is a full-screen WebView.
     *     * Uses Back first and falls back to a clean task reset. Both are refused before the
     * watch gate so a paying ad is never cut short. Returns true when an action was
     * dispatched.
     */
    /**
     * Brings TeraBox back after a HOME fallback, and reports whether it actually is.
     *
     * Pressing Home is the last resort when an ad surface will not close. It used to be
     * the end of the function: the caller got true, the workflow moved on, and the launcher
     * stayed in front. On 11-17 that cost three rounds in a row -
     * `ad_encountered_while_opening {"firstPackage":"com.sec.android.app.launcher"}` - and
     * the run ended at 0/300.
     *
     * launchHostCleanTask clears the task, which would also throw away the benefits page the
     * round is mid-way through, so a plain foreground launch is tried first. The account line
     * is the last thing the home screen draws and is used as the readiness signal elsewhere.
     */
    private static boolean relaunchHostAfterHome(RewardAccessibilityService s) {
        try {
            boolean launched = launchHostForeground(s);
            if (!launched) {
                return false;
            }
            boolean ready = awaitPackage(s, "com.dubox.drive", 12000L);
            android.util.Log.i("TBHelper",
                    "event host_relaunched_after_home {\"ready\":" + ready + "}");
            return ready;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** A plain foreground launch of TeraBox, without clearing its task. */
    private static boolean launchHostForeground(Context context) {
        try {
            Intent intent = context.getPackageManager()
                    .getLaunchIntentForPackage("com.dubox.drive");
            if (intent == null) {
                android.util.Log.i("TBHelper",
                        "event host_foreground_launch_failed {\"detail\":\"no launch intent\"}");
                return false;
            }
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
            return true;
        } catch (RuntimeException e) {
            android.util.Log.i("TBHelper",
                    "event host_foreground_launch_failed {\"detail\":\"rejected\"}");
            return false;
        }
    }

    public static boolean escapeWebViewOnlySurface(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return false;
        }
        if (!mayCloseNow(lastAdStartMs)) {
            return false;
        }
        // One attempt per few seconds. run43 fired seven escapes 3-4s apart because each
        // call found the same surviving container; repeating the gesture cannot help and
        // burned three rounds in a row.
        long now = System.currentTimeMillis();
        if (now - lastInertEscapeAt < INERT_ESCAPE_COOLDOWN_MS) {
            return false;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        try {
            List<a.A> nodes = s.F();
            int sw = deviceScreenWidth(s);
            int sh = deviceScreenHeight(s);
            String kind = inertSurfaceKind(nodes, sw, sh);
            if (kind == null) {
                return false;
            }
            lastInertEscapeAt = now;
            // A corner X is meant to be tapped, not backed out of. Tapping it is what the
            // ad expects, and it is the same gesture that already succeeds on tagged
            // close controls.
            if ("corner_x".equals(kind)) {
                // Relative position, not pixels: the X sits at the top-left corner on
                // every screen size. Measured (77,174) on 1080x2400 -> 71/1000, 73/1000.
                int w = sw;
                int h = sh;
                int x = w * CORNER_X_PERMILLE / 1000;
                int y = h * CORNER_Y_PERMILLE / 1000;
                boolean tapped = s.tapBlind(x, y);
                android.util.Log.i("TBHelper", "event webview_only_surface_back {"
                        + "\"kind\":\"" + kind + "\",\"x\":" + x + ",\"y\":" + y
                        + ",\"dispatchAccepted\":" + tapped + "}");
                Thread.sleep(1200L);
                if (inertSurfaceKind(s.F(), sw, sh) == null) {
                    return true;
                }
                s.performGlobalAction(
                        android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_HOME);
                android.util.Log.i("TBHelper", "event webview_only_surface_home {"
                        + "\"kind\":\"" + kind + "\",\"afterTapStillThere\":true}");
                Thread.sleep(800L);
                // HOME leaves the launcher in front. Coming back has to be explicit: on
                // 11-17 this returned with the launcher showing, and the next three rounds
                // all failed on ad_encountered_while_opening {"firstPackage":
                // "com.sec.android.app.launcher"} because nothing ever brought TeraBox
                // back. Return only when TeraBox is actually in front again.
                return relaunchHostAfterHome(s);
            }
            if ("top_right_x".equals(kind)) {
                // Use the coordinates the tree reports rather than a fixed guess: the
                // wrapper sits at 908,159-1035,294 on this screen but is not guaranteed
                // elsewhere, and its centre (971,226) is where the real hit area is.
                int[] centre = topRightCloseCentre(nodes, sw, sh);
                if (centre == null) {
                    return false;
                }
                boolean tapped = s.tapBlind(centre[0], centre[1]);
                android.util.Log.i("TBHelper", "event webview_only_surface_back {"
                        + "\"kind\":\"" + kind + "\",\"x\":" + centre[0]
                        + ",\"y\":" + centre[1]
                        + ",\"dispatchAccepted\":" + tapped + "}");
                Thread.sleep(1200L);
                if (inertSurfaceKind(s.F(), sw, sh) == null) {
                    return true;
                }
                s.performGlobalAction(
                        android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_HOME);
                android.util.Log.i("TBHelper", "event webview_only_surface_home {"
                        + "\"kind\":\"" + kind + "\",\"afterTapStillThere\":true}");
                Thread.sleep(800L);
                return relaunchHostAfterHome(s);
            }
            boolean back = s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
            android.util.Log.i("TBHelper", "event webview_only_surface_back {"
                    + "\"kind\":\"" + kind + "\",\"dispatchAccepted\":" + back + "}");
            Thread.sleep(1200L);
            // `dispatchAccepted` only means the gesture was accepted, not that the screen
            // changed. run43 showed seven back-to-back escapes at 3-4s intervals with
            // benefit_dialog_unavailable after each: the MBridge container survived Back,
            // and because the call returned true the Home fallback below never ran.
            // Re-check the tree; if the same inert surface is still there, leave the app.
            if (inertSurfaceKind(s.F(), sw, sh) == null) {
                return true;
            }
            s.performGlobalAction(
                    android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_HOME);
            android.util.Log.i("TBHelper", "event webview_only_surface_home {"
                    + "\"kind\":\"" + kind + "\",\"afterBackStillThere\":true}");
            Thread.sleep(800L);
            // Same as the corner-x arm: HOME must be followed by an explicit relaunch.
            return relaunchHostAfterHome(s);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }


    private static boolean tapResource(RewardAccessibilityService s, String tail) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (node.c.endsWith("/" + tail) && node.a() > 0 && node.b() > 0) {
                // tapBlind, not m(): an account switch runs while a stop is pending, and
        // m() refuses in that state.
        return s.tapBlind(node.a(), node.b());
            }
        }
        return false;
    }

    /** Taps the lowest node with this resource id, i.e. the last row of a list. */
    private static boolean tapLastResource(RewardAccessibilityService s, String tail) {
        List<a.A> nodes = s.F();
        if (nodes == null) {
            return false;
        }
        a.A last = null;
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (!node.c.endsWith("/" + tail) || node.a() <= 0 || node.b() <= 0) {
                continue;
            }
            if (last == null || node.b() > last.b()) {
                last = node;
            }
        }
        return last != null && s.tapBlind(last.a(), last.b());
    }

    /**
     * Picks an account in Google's picker that has not been used today.
     *
     * The picker has to be read through {@link RewardAccessibilityService#readForeignWindow}
     * because F() keeps to TeraBox's own windows. Rows are matched on the email,
     * which is unique - display names are not, two accounts here share one.
     *
     * @return the email tapped, or null when every offered account was already used
     */
    /**
     * Reads the Google account picker until it stops gaining rows.
     *
     * MEASURED 2026-12-09 on the Motorola Edge 30: the picker visibly lists four
     * accounts (accountB, accountA, accountC, accountD) but two consecutive
     * switches read `emails:2` and then `emails:1`, so accountD - the account the
     * user reports still has a live reward page - was never offered. A single
     * `readForeignWindow` call can land while the list is still being laid out, and
     * an incomplete read looks exactly like "those accounts do not exist".
     *
     * Reading up to five times and keeping the union of addresses costs a few
     * hundred milliseconds inside a switch that already spends ~20 seconds relaunching
     * TeraBox, and it cannot invent an address: every entry comes from a real node.
     */
    private static List<a.A> readPickerFully(RewardAccessibilityService s) {
        List<a.A> best = s.readForeignWindow("com.google.android.gms");
        int bestEmails = countPickerEmails(best);
        for (int attempt = 0; attempt < 4; attempt++) {
            if (bestEmails >= 4) {
                break;
            }
            try {
                Thread.sleep(600L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                break;
            }
            List<a.A> next = s.readForeignWindow("com.google.android.gms");
            int nextEmails = countPickerEmails(next);
            if (nextEmails <= bestEmails) {
                continue;
            }
            best = next;
            bestEmails = nextEmails;
        }
        if (bestEmails > 0) {
            android.util.Log.i("TBHelper",
                    "event account_picker_read {\"emails\":" + bestEmails + "}");
        }
        return best;
    }

    /** Address rows currently visible. Used only to judge whether a read improved. */
    private static int countPickerEmails(List<a.A> nodes) {
        int count = 0;
        if (nodes == null) {
            return 0;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (label.indexOf('@') >= 0 && label.indexOf(' ') < 0) {
                count++;
            }
        }
        return count;
    }

    private static boolean scrollPickerDown(RewardAccessibilityService s) {
        if (s == null || Build.VERSION.SDK_INT < 24) {
            return false;
        }
        int screenW = deviceScreenWidth(s);
        int screenH = deviceScreenHeight(s);
        int x = screenW / 2;
        int startY = screenH * 66 / 100;
        int endY = screenH * 34 / 100;
        boolean dispatched = false;
        try {
            android.graphics.Path path = new android.graphics.Path();
            path.moveTo(x, startY);
            path.lineTo(x, endY);
            android.accessibilityservice.GestureDescription.StrokeDescription stroke =
                    new android.accessibilityservice.GestureDescription.StrokeDescription(
                            path, 0L, 280L);
            android.accessibilityservice.GestureDescription gesture =
                    new android.accessibilityservice.GestureDescription.Builder()
                            .addStroke(stroke)
                            .build();
            dispatched = s.dispatchGesture(gesture, null, null);
        } catch (RuntimeException ignored) {
            dispatched = false;
        }
        android.util.Log.i("TBHelper",
                "event account_picker_scrolled {\"x\":" + x
                        + ",\"startY\":" + startY
                        + ",\"endY\":" + endY
                        + ",\"dispatched\":" + dispatched + "}");
        if (dispatched) {
            sleepBriefly(550L);
        }
        return dispatched;
    }

    private static String tapUntriedEmail(RewardAccessibilityService s) {
        List<a.A> nodes = readPickerFully(s);
        int seen = 0;
        int emails = 0;
        int skipped = 0;
        int spent = 0;
        java.util.HashSet<String> scannedEmails = new java.util.HashSet<>();
        // Every address the picker shows, and why each one was or was not tapped.
        // MEASURED 2026-12-09: the picker displays four accounts
        // (accountB, accountA, accountC, accountD) but the switch always
        // chose between the first two, so accountD - the account the user says has
        // a live reward page - was never reached. `ok_picker_readable` only lists the
        // labels, which cannot show whether a row was skipped as "used", "spent",
        // or "in use", so record the reason per address here.
        StringBuilder diag = new StringBuilder();
        // Start scanning from the account AFTER the one used last time, so the cycle
        // visits every account instead of always taking the first untried row.
        //
        // MEASURED 2026-12-09: the picker lists four accounts, but 15 consecutive
        // switches over 2.5 hours alternated between exactly two of them
        // (accountA and accountB). The first untried row won every time, so
        // accountD - the one the user says still has a reward page - was never
        // offered. `emailsTriedThisRun` resets each run and the run here restarted
        // every ~12 minutes, so the earlier addresses were untried again and the
        // rotation never advanced.
        int startIndex = 0;
        if (lastPickedEmail != null && !lastPickedEmail.isEmpty() && nodes != null) {
            for (int i = 0; i < nodes.size(); i++) {
                a.A n = nodes.get(i);
                if (n != null && n.h && lastPickedEmail.equals(text(n))) {
                    startIndex = i + 1;
                    break;
                }
            }
        }
        // First pass: learn display names. The picker lists each account as a name
        // followed by its address, and the address-to-account mapping is already known
        // for every account signed into before, so one visit here names all of them -
        // not only the one about to be chosen.
        rememberPickerRoster(nodes);
        if (dailyGoalsMet(s)) return null;
        learnPickerNames(s, nodes);
        java.util.HashMap<String, String> pickerDisplayNames = new java.util.HashMap<>();
        if (nodes != null) {
            String curDisp = "";
            for (a.A n : nodes) {
                if (n == null || !n.h) continue;
                String t = text(n).trim();
                if (t.isEmpty()) continue;
                if (t.contains("@") && !t.contains(" ")) {
                    if (!curDisp.isEmpty()) {
                        pickerDisplayNames.put(t, curDisp.toLowerCase(java.util.Locale.ROOT));
                    }
                    curDisp = "";
                } else if (t.length() <= 30) {
                    curDisp = t;
                }
            }
        }
        java.util.Set<String> allowedNames = registeredSwitchNames;
        if (nodes != null) {
            for (int step = 0; step < nodes.size(); step++) {
                a.A node = nodes.get((startIndex + step) % nodes.size());
                if (node == null || !node.h) {
                    continue;
                }
                seen++;
                String label = text(node);
                if (!label.contains("@") || label.contains(" ")) {
                    if (!label.trim().isEmpty() && label.length() <= 30) {
                        lastPickerLabel = label.trim();
                    }
                    continue;
                }
                if (isAccountExcluded(s, label)) {
                    scannedEmails.add(label);
                    diag.append(' ').append(label).append("=excluded");
                    continue;
                }
                if (accountOfEmail(s, label).isEmpty()
                        && allowedNames != null && !allowedNames.isEmpty()) {
                    String disp = pickerDisplayNames.get(label);
                    if (!isRegisteredPickerName(disp, allowedNames)) {
                        scannedEmails.add(label);
                        diag.append(' ').append(label).append("=unregistered");
                        continue;
                    }
                }
                scannedEmails.add(label);
                emails++;
                if (emailTried(s, label)) {
                    skipped++;
                    // Record why this address was refused. Without it the only
                    // evidence is a count, and the 2026-12-09 report (an account that
                    // can play ads being unreachable) could not be explained from the
                    // logs at all.
                    String why = emailsTriedThisRun.contains(label) ? "used_this_run"
                            : (!accountOfEmail(s, label).isEmpty()
                                    && accountDoneToday(s, accountOfEmail(s, label)))
                                    ? "done_today"
                                    : "in_use";
                    diag.append(' ').append(label).append('=').append(why);
                    // Only addresses whose account is known spent count toward the
                    // all-spent verdict. A transient in-run mark (ANR, unreadable
                    // screen) must not write off the whole day.
                    if (emailAccountSpent(s, label)) {
                        spent++;
                        // A "done" mark may itself be wrong: on 2026-12-08 the failure
                        // budget marked accounts done without any evidence, and the
                        // picker then refused every address while the home screen showed
                        // accountA@example.com at 0/200. The mark is only an optimisation;
                        // when the account it names is the one place that could still
                        // have allowance, dropping the mark and trying it costs one round
                        // instead of the whole day.
                        if (emails > 1 && spent >= emails) {
                            android.util.Log.i("TBHelper",
                                    "event picker_all_spent_suspicious {\"emails\":"
                                            + emails + ",\"spent\":" + spent + "}");
                        }
                    }
                    continue;
                }
                if (node.a() <= 0 || node.b() <= 0) {
                    diag.append(' ').append(label).append("=zero_bounds");
                    continue;
                }
                // tapBlind: a switch runs while a stop is pending and m() refuses then.
                if (s.tapBlind(node.a(), node.b())) {
                    pickedDisplayName = lastPickerLabel;
                    lastPickedEmail = label;
                    android.util.Log.i("TBHelper",
                            "event account_picker_pick {\"picked\":\"" + label
                                    + "\",\"emails\":" + emails + ",\"skipped\":\""
                                    + diag.toString().trim() + "\"}");
                    return label;
                }
            }
        }
        // When there are more accounts than fit on one screen (e.g. 6+ Google
        // accounts with large font scaling), scroll the picker down up to 2 pages
        // to reveal hidden rows below the fold before declaring all accounts spent.
        for (int page = 0; page < 2; page++) {
            if (!scrollPickerDown(s)) {
                break;
            }
            List<a.A> more = s.readForeignWindow("com.google.android.gms");
            if (more == null || more.isEmpty()) {
                break;
            }
            rememberPickerRoster(more);
            learnPickerNames(s, more);
            java.util.HashMap<String, String> moreNames = new java.util.HashMap<>();
            String curDisp2 = "";
            for (a.A n : more) {
                if (n == null || !n.h) continue;
                String t = text(n).trim();
                if (t.isEmpty()) continue;
                if (t.contains("@") && !t.contains(" ")) {
                    if (!curDisp2.isEmpty()) {
                        moreNames.put(t, curDisp2.toLowerCase(java.util.Locale.ROOT));
                    }
                    curDisp2 = "";
                } else if (t.length() <= 30) {
                    curDisp2 = t;
                }
            }
            boolean sawNewEmail = false;
            for (a.A node : more) {
                if (node == null || !node.h) {
                    continue;
                }
                String label = text(node);
                if (!label.contains("@") || label.contains(" ")) {
                    if (!label.trim().isEmpty() && label.length() <= 30) {
                        lastPickerLabel = label.trim();
                    }
                    continue;
                }
                if (!scannedEmails.add(label)) {
                    continue;
                }
                sawNewEmail = true;
                if (isAccountExcluded(s, label)) {
                    diag.append(' ').append(label).append("=excluded");
                    continue;
                }
                if (accountOfEmail(s, label).isEmpty()
                        && allowedNames != null && !allowedNames.isEmpty()) {
                    String disp = moreNames.get(label);
                    if (!isRegisteredPickerName(disp, allowedNames)) {
                        diag.append(' ').append(label).append("=unregistered");
                        continue;
                    }
                }
                emails++;
                if (emailTried(s, label)) {
                    skipped++;
                    if (emailAccountSpent(s, label)) {
                        spent++;
                    }
                    continue;
                }
                if (node.a() > 0 && node.b() > 0 && s.tapBlind(node.a(), node.b())) {
                    pickedDisplayName = lastPickerLabel;
                    lastPickedEmail = label;
                    android.util.Log.i("TBHelper",
                            "event account_picker_pick {\"picked\":\"" + label
                                    + "\",\"scrolledPage\":" + (page + 1)
                                    + ",\"emails\":" + emails + ",\"skipped\":\""
                                    + diag.toString().trim() + "\"}");
                    return label;
                }
            }
            if (!sawNewEmail) {
                break;
            }
        }
        // Distinguishes "picker unreadable" from "no accounts" from "all used today".
        android.util.Log.i("TBHelper", "event account_picker_scan {\"visibleNodes\":" + seen
                + ",\"emails\":" + emails + ",\"alreadyUsed\":" + skipped + ",\"spent\":" + spent + "}");
        // Every address the picker offers has already been used today, so there is
        // nothing left to switch to until the allowance resets. Recorded so the rest of
        // the day stops relaunching TeraBox to ask the same question: on 09-30 three
        // runs an hour apart each walked the whole switch sequence three times to reach
        // this same answer, and every one of those relaunches is a chance for TeraBox
        // to stop responding.
        //
        // But the marks themselves can be wrong. MEASURED 2026-12-08 on the Motorola
        // Edge 30: `markAccountDone` ran on handovers taken with reason="not_spent"
        // (no evidence), so all three accounts were marked done while the home screen
        // read accountA@example.com 0 / 200. The picker then said alreadyUsed:3,
        // spent:3 for the rest of the day and 300 rounds were booked as
        // `allowance spent`. The marks are an optimisation, not proof, so when every
        // offered address is marked spent the helper now drops one mark and tries that
        // account: at worst it costs a round to rediscover that the account really is
        // spent, instead of writing off every remaining round of the day.
        if (emails > 0 && skipped >= emails) {
            String revived = null;
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String label = text(node);
                if (!label.contains("@") || label.contains(" ")) {
                    continue;
                }
                if (isAccountExcluded(s, label)) {
                    continue;
                }
                if (accountOfEmail(s, label).isEmpty()
                        && allowedNames != null && !allowedNames.isEmpty()) {
                    String disp = pickerDisplayNames.get(label);
                    if (!isRegisteredPickerName(disp, allowedNames)) {
                        continue;
                    }
                }
                String id = accountOfEmail(s, label);
                if (id.isEmpty()) {
                    continue;
                }
                if (sameAccountEmail(label, pref(s, KEY_ACCOUNT_ID, ""), s)) {
                    // Never revive the account that is already signed in: re-signing
                    // into it cannot change anything.
                    continue;
                }
                if (accountRounds(s, id) >= DAILY_TARGET) {
                    // Never revive an account that genuinely reached 200/200 today;
                    // revival is only for incomplete (< 200/200) accounts.
                    continue;
                }
                clearAccountDone(s, id);
                emailsTriedThisRun.remove(label);
                revived = label;
                android.util.Log.i("TBHelper",
                        "event picker_revive_account {\"email\":\"" + label
                                + "\",\"account\":\"" + id
                                + "\",\"rounds\":" + accountRounds(s, id) + "}");
                if (node.a() > 0 && node.b() > 0 && s.tapBlind(node.a(), node.b())) {
                    lastPickedEmail = label;
                    android.util.Log.i("TBHelper",
                            "event account_picker_pick {\"picked\":\"" + label
                                    + "\",\"revived\":true,\"emails\":" + emails + "}");
                    return label;
                }
                break;
            }
            if (revived == null && emails > 0 && spent >= emails) {
                markAllAccountsSpent(s);
            }
        }
        return null;
    }

    /**
     * Whether an address maps to an account already finished today.
     *
     * Unlike {@link #emailTried}, transient in-run marks do not count: only a
     * known spent account proves there is nothing left to switch to.
     */
    private static boolean emailAccountSpent(Context context, String email) {
        String id = accountOfEmail(context, email);
        if (id.isEmpty() || !accountDoneToday(context, id)) {
            return false;
        }
        // Two different accounts can share the same storage total (e.g. 30GB).
        // If `id` is a bare storage key shared with another email and its recorded
        // owner email does not match `email`, do not treat `email` as spent.
        if (id.indexOf(':') < 0 && isStorageSharedWithOtherEmail(context, id, email)) {
            String owner = pref(context, "email_of_" + id, "");
            if (!owner.isEmpty() && !emailMatches(email, owner)) {
                return false;
            }
        }
        return true;
    }

    /**
     * Pure switch-change rule: a switch succeeds when TeraBox home reports a storage
     * line and either the storage key changed OR a different Google email was picked
     * (covering two distinct accounts that share the same storage capacity, e.g. 30GB).
     */
    static boolean isAccountSwitchChanged(String beforeAccountId, String afterStorage,
                                          String pickedEmail, boolean pickedMatchesBefore) {
        if (afterStorage == null || afterStorage.isEmpty()) {
            return false;
        }
        if (!afterStorage.equals(beforeAccountId)) {
            return true;
        }
        return pickedEmail != null && !pickedEmail.trim().isEmpty() && !pickedMatchesBefore;
    }

    /**
     * Pure shared-storage key rule: keeps the bare storage key when uncontested,
     * and splits into {@code storage + ":" + lowerEmail} when another email already
     * owns that storage key.
     */
    static String sharedStorageAccountId(String storage, String email, boolean ownedByOther) {
        if (storage == null || storage.isEmpty()) {
            return "";
        }
        if (!ownedByOther || email == null || email.trim().isEmpty()) {
            return storage;
        }
        return storage + ":" + email.trim().toLowerCase(java.util.Locale.ROOT);
    }

    private static boolean isStorageSharedWithOtherEmail(Context context, String storage,
                                                         String email) {
        if (context == null || storage == null || storage.isEmpty()) {
            return false;
        }
        try {
            SharedPreferences p = a.g.s(context);
            String owner = p.getString("email_of_" + storage, "");
            if (owner != null && !owner.isEmpty() && !emailMatches(email, owner)) {
                return true;
            }
            String atStorage = p.getString("email_at_" + storage, "");
            if (atStorage != null && !atStorage.isEmpty() && !emailMatches(email, atStorage)) {
                return true;
            }
            for (java.util.Map.Entry<String, ?> e : p.getAll().entrySet()) {
                String k = e.getKey();
                if (k != null && k.startsWith("acct_of_") && storage.equals(e.getValue())) {
                    String other = k.substring("acct_of_".length());
                    if (!emailMatches(email, other)) {
                        return true;
                    }
                }
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        return false;
    }

    private static String accountIdForEmailAndStorage(Context context, String email,
                                                      String storage) {
        if (storage == null || storage.isEmpty()) {
            return "";
        }
        String existing = accountOfEmail(context, email);
        if (existing != null && existing.startsWith(storage + ":")) {
            return existing;
        }
        // If this email already owns the bare storage key (email_of_<storage>),
        // keep using the bare key instead of creating a duplicate split row.
        String bareOwner = pref(context, "email_of_" + storage, "");
        if (!bareOwner.isEmpty() && emailMatches(email, bareOwner)) {
            return storage;
        }
        boolean ownedByOther = isStorageSharedWithOtherEmail(context, storage, email);
        return sharedStorageAccountId(storage, email, ownedByOther);
    }

    /**
     * Backs out of the Google account picker and returns to TeraBox.     *
     * Called when the switch is abandoned. Without this the picker stays on screen
     * after the run has finished, and because the run is over nothing else will
     * dismiss it - the phone just sits on a system dialog.
     *
     * Two back presses because the picker sits on top of the TeraBox login page,
     * which is itself not where the app should be left.
     */
    private static void dismissAccountPicker(RewardAccessibilityService s) {
        try {
            for (int i = 0; i < 2 && !stopped(s); i++) {
                s.performGlobalAction(
                        android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
                Thread.sleep(1200L);
            }
            launchHostCleanTask(s);
            logStep(s, "picker_dismissed");
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort cleanup
        }
    }

    /**
     * Emails already offered to the picker during this run.
     *
     * Deliberately in memory rather than in preferences. Held for a whole day it
     * became a trap: attempting a switch once - even a test that never completed -
     * marked the address used, and the account was then skipped for the rest of the
     * day no matter how many rounds it still had left. Three such marks and cycling
     * stopped altogether, which is how a run ended owing 199 rounds.
     *
     * A run is the right scope: within one run each account should be visited once,
     * and the next run starts over. Accounts that genuinely ran out are recorded
     * separately and by storage id, in accountsDoneToday.
     */
    private static final java.util.Set<String> emailsTriedThisRun =
            java.util.Collections.synchronizedSet(new java.util.HashSet<String>());

    /** Clears the per-run picker history. Called when a run starts. */
    public static void resetEmailsTried() {
        emailsTriedThisRun.clear();
        // goldCatchupDone is intentionally NOT reset here. It records whether this
        // PROCESS has already reconciled Gold against the stored figure; resetting
        // it per run made every run start credit the same reward again. See the
        // field comment for the 2026-12-04 measurements.
    }

    /**
     * Whether this run has already checked for a reward earned while it was not running.
     *
     * Deliberately NOT reset by {@link #resetEmailsTried()}. Measured 2026-12-04 on
     * the Motorola device: the helper credited the same Gold twice.
     *
     *   03:07:34 round_credited_after_restart goldBefore=77666 goldNow=77668
     *   03:12:20 round_credited_after_restart goldBefore=77668 goldNow=77670
     *   03:15:50 round_credited_after_restart goldBefore=77670 goldNow=77672
     *
     * All three came from run starts inside one process. Each run reset the flag,
     * then creditGoldEarnedWhileAway() counted the Gold that had accumulated while
     * the previous run was stopping. That inflated the per-account round tally,
     * and the tally is what `scheduledRounds()` subtracts from DAILY_TARGET: the
     * ledger read ~190 of 200 while TeraBox actually showed 23, so the next run was
     * trimmed to 10 rounds and reported "Configured rounds completed (10/10)" with
     * 177 rewards still owed.
     *
     * The original intent is "credit a reward that finished while the process was
     * gone". That is a per-PROCESS fact, not a per-run one: once the helper has
     * looked at the Gold figure and stored it, a later run start in the same
     * process has nothing left to recover. Keeping the flag for the process
     * lifetime is what makes the double credit impossible.
     */
    private static boolean goldCatchupDone = false;

    /**
     * Credits a reward that was paid while the helper was not running.
     *
     * Android reclaims the helper for memory fairly often during a long batch - nine
     * times on 10-01 - and it is almost always in the middle of a round. The ad still
     * finishes and TeraBox still pays, but the process is gone before the round is
     * recorded, so the day's tally ends up short of what was actually received. On
     * 10-01 that was the whole of one account's apparent shortfall: it showed 190 while
     * Gold proved 199 had been paid, and the proof was unambiguous - at every one of the
     * nine restarts the Gold figure had risen across the gap.
     *
     * Gold only moves when a round pays, so a figure above the last one recorded means
     * exactly one uncounted round. Checked once per run, right after the first progress
     * reading, and only when a previous figure from today exists.
     */
    private static void creditGoldEarnedWhileAway(RewardAccessibilityService s, long now) {
        if (goldCatchupDone) {
            return;
        }
        goldCatchupDone = true;
        if (now <= 0L) {
            return;
        }
        long before = storedGold(s);
        if (before <= 0L) {
            return;
        }
        long gain = now - before;
        // Two is the smallest amount a single round has ever paid (the first stage pays
        // 2, later ones 3 and 6), so anything smaller is not a round. The upper bound is
        // the real safeguard: only one round can be missed, so a larger jump means
        // something else moved the figure - a stage bonus, or the account changing - and
        // crediting it would invent rounds that were never watched.
        if (gain < 2L || gain > 20L) {
            // Still record the new figure. Without this the same difference is
            // re-examined by the next process and, when it happens to fall inside
            // the 2..20 window then, credited for a round that was already counted.
            // Storing it here makes the comparison one-shot either way.
            storeGold(s, now);
            android.util.Log.i("TBHelper", "event round_credit_skipped {\"goldBefore\":"
                    + before + ",\"goldNow\":" + now + ",\"gain\":" + gain + "}");
            return;
        }
        // Only ever one round: starting an ad needs the helper, so while it was gone at
        // most the one already playing could finish and pay.
        countRound(s);
        storeGold(s, now);
        android.util.Log.i("TBHelper", "event round_credited_after_restart {\"goldBefore\":"
                + before + ",\"goldNow\":" + now + ",\"gain\":" + gain + "}");
    }

    /**
     * Records which account an email signs into.
     *
     * The picker shows addresses; the run identifies accounts by storage. Learning the
     * pairing lets the picker skip an address whose account has already run out today,
     * instead of switching into it and discovering that on the next round.
     */
    private static void rememberEmailAccount(Context context, String email, String accountId) {
        if (email == null || email.isEmpty() || accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            // The same account can report a different storage total later ("accountD-storage"
            // -> "30GB"). If this email was already tied to the old id, move its
            // counter, gold, name and stage ledger to the id in use now.
            String old = a.g.s(context).getString("acct_of_" + email, "");
            if (old != null && !old.isEmpty() && !old.equals(accountId)) {
                // Do not migrate/delete a shared bare-storage key (e.g. "30GB") that
                // still belongs to another email; only repoint this email to its split id.
                if (!isStorageSharedWithOtherEmail(context, old, email)) {
                    migrateAccount(context, old, accountId);
                }
            }
            a.g.s(context).edit().putString("acct_of_" + email, accountId).apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Moves everything recorded for one account id onto another.
     *
     * Storage capacity is not stable: the same signed-in account can start reporting
     * "accountD-storage" and later "30GB". Without this the old id keeps a partial count, the
     * new id starts at zero, and both occupy a row. The email is the stable link, so
     * whenever it proves two ids are the same account, merge them here.
     */
    private static void migrateAccount(Context context, String oldId, String newId) {
        if (context == null || oldId == null || newId == null
                || oldId.isEmpty() || newId.isEmpty() || oldId.equals(newId)) {
            return;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return;
            }
            SharedPreferences.Editor e = p.edit();
            String day = today();
            // Counts: same account before/after the id changed. Add them, cap at the
            // daily target so a duplicate read cannot inflate the day.
            int oldRounds = day.equals(p.getString("rounds_day_" + oldId, ""))
                    ? p.getInt("rounds_" + oldId, 0) : 0;
            int newRounds = day.equals(p.getString("rounds_day_" + newId, ""))
                    ? p.getInt("rounds_" + newId, 0) : 0;
            if (oldRounds > 0) {
                e.putString("rounds_day_" + newId, day)
                        .putInt("rounds_" + newId,
                                Math.min(DAILY_TARGET, oldRounds + newRounds));
            }
            e.remove("rounds_" + oldId).remove("rounds_day_" + oldId);
            // The Gold baseline is cumulative; keep the larger so a rise is not lost.
            long oldGoldSeen = p.getLong("gold_seen_" + oldId, 0L);
            long newGoldSeen = p.getLong("gold_seen_" + newId, 0L);
            if (oldGoldSeen > newGoldSeen) {
                e.putLong("gold_seen_" + newId, oldGoldSeen);
            }
            e.remove("gold_seen_" + oldId);
            moveStringIfEmpty(e, p, "gold_" + oldId, "gold_" + newId);
            moveStringIfEmpty(e, p, "prog_" + oldId, "prog_" + newId);
            moveStringIfEmpty(e, p, KEY_NAME_PREFIX + oldId, KEY_NAME_PREFIX + newId);
            moveStringIfEmpty(e, p, "email_of_" + oldId, "email_of_" + newId);
            // Stage ledger: keep the larger progress per stage total.
            String merged = mergeStageLedgers(
                    p.getString("stages_" + oldId + "_" + day, ""),
                    p.getString("stages_" + newId + "_" + day, ""));
            if (!merged.isEmpty()) {
                e.putString("stages_" + newId + "_" + day, merged);
            }
            // One snapshot for both loops: getAll() copies every preference,
            // including the large event log, so call it once per migration.
            java.util.Map<String, ?> all = p.getAll();
            for (String key : all.keySet()) {
                if (key.startsWith("stages_" + oldId + "_")) {
                    e.remove(key);
                }
            }
            // Any email mapping (full address from the picker, masked from personal
            // info) that pointed at the old id now points at the new one.
            for (java.util.Map.Entry<String, ?> entry : all.entrySet()) {
                String key = entry.getKey();
                if (key != null && key.startsWith("acct_of_")
                        && oldId.equals(entry.getValue())) {
                    e.putString(key, newId);
                }
            }
            String done = p.getString(KEY_ACCOUNTS_DONE, "");
            if (done.contains("|" + oldId + "|")) {
                e.putString(KEY_ACCOUNTS_DONE,
                        pipeList(done.replace("|" + oldId + "|", "|" + newId + "|")));
            }
            String order = p.getString(KEY_ACCOUNT_ORDER, "");
            if (order.contains("|" + oldId + "|")) {
                order = order.replace("|" + oldId + "|", "|" + newId + "|");
            }
            // A switch can migrate before the next run has identified the new id;
            // make sure the row exists so the home screen can show it immediately.
            if (!order.contains("|" + newId + "|")) {
                order = order + "|" + newId + "|";
            }
            e.putString(KEY_ACCOUNT_ORDER, pipeList(order));
            e.apply();
            android.util.Log.i("TBHelper", "event account_id_migrated {\"from\":\""
                    + oldId + "\",\"to\":\"" + newId + "\"}");
            auditAppend(context, "migrate " + oldId + "->" + newId);
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static void moveStringIfEmpty(SharedPreferences.Editor e, SharedPreferences p,
            String oldKey, String newKey) {
        String newValue = p.getString(newKey, "");
        String oldValue = p.getString(oldKey, "");
        if ((newValue == null || newValue.isEmpty())
                && oldValue != null && !oldValue.isEmpty()) {
            e.putString(newKey, oldValue);
        }
        e.remove(oldKey);
    }

    /** "|a|b|" -> "|a|b|" without duplicates. */
    private static String pipeList(String raw) {
        java.util.LinkedHashSet<String> set = new java.util.LinkedHashSet<String>();
        if (raw != null) {
            for (String x : raw.split("\\|")) {
                if (!x.isEmpty()) {
                    set.add(x);
                }
            }
        }
        StringBuilder sb = new StringBuilder();
        for (String x : set) {
            sb.append('|').append(x);
        }
        if (sb.length() > 0) {
            sb.append('|');
        }
        return sb.toString();
    }

    /** Merge two "total:max|..." stage ledgers, keeping the larger max per total. */
    private static String mergeStageLedgers(String a, String b) {
        return StageLedger.merge(a, b);
    }

    /** Account an email is known to sign into, or "" when not learned yet. */
    private static String accountOfEmail(Context context, String email) {
        try {
            return a.g.s(context).getString("acct_of_" + email, "");
        } catch (RuntimeException e) {
            return "";
        }
    }

    private static boolean emailTried(Context context, String email) {
        if (emailsTriedThisRun.contains(email)) {
            return true;
        }
        // Skip addresses whose account is already finished for the day. Without this
        // the cycle walks into an exhausted account, spends a round finding out, and
        // only then moves on.
        String id = accountOfEmail(context, email);
        if (!id.isEmpty() && accountDoneToday(context, id)) {
            return true;
        }
        // Falling back to the account signed in right now.
        //
        // 2026-11-28 05:00 on the Edge 30: the run had just marked accountB-storage done, then
        // the switch picked accountB@example.com - the very address in use - because
        // every mapping lookup missed and the row looked untried. Two reasons:
        //
        //   1. TeraBox shows the address MASKED ("acco***tB@example.com") on its
        //      personal-info page, while Google's picker shows it in full. The
        //      acct_of_ key therefore never matches the picker string exactly.
        //   2. On the first switch of a run there may be no mapping at all.
        //
        // Comparing against the account in use is exact and needs no mapping, so it
        // closes both holes. Re-signing in with the same address cannot change
        // anything anyway.
        return sameAccountEmail(email, pref(context, KEY_ACCOUNT_ID, ""), context);
    }

    /**
     * Whether a picker address belongs to the given account id.
     *
     * Matched three ways because the two sources disagree on shape: the picker
     * gives "accountB@example.com", TeraBox gives "acco***tB@example.com", and both
     * may appear in any case. Never returns true on an empty address, so a failed
     * read cannot mark a real account as "in use".
     */
    static boolean sameAccountEmail(String pickerEmail, String accountId, Context context) {
        if (pickerEmail == null || accountId == null) {
            return false;
        }
        String picker = pickerEmail.trim().toLowerCase(java.util.Locale.ROOT);
        if (picker.isEmpty() || picker.indexOf('@') < 0) {
            return false;
        }
        String id = accountId.trim();
        if (id.isEmpty()) {
            return false;
        }
        try {
            SharedPreferences p = a.g.s(context);
            String full = p.getString("email_of_" + id, "");
            String shown = p.getString("email_shown_" + id, "");
            if (emailMatches(picker, full) || emailMatches(picker, shown)) {
                return true;
            }
        } catch (RuntimeException ignored) {
            // Treat an unreadable store as "not proven the same".
        }
        return false;
    }

    /**
     * Compare a picker address with a stored one that may be masked with '*'.
     *
     * Works for ANY address shape: either side may be full, masked, or carry no
     * domain (TeraBox shows only the local part on some layouts). Every non-'*'
     * character of the masked side must appear in order, which is what makes
     * "a****ntB" match "accountb@example.com".
     *
     * Deliberately conservative - a mismatch means "not proven the same", never a
     * false positive, so a wrong pairing can never mark a live account spent.
     */
    static boolean emailMatches(String picker, String stored) {
        if (picker == null || stored == null) {
            return false;
        }
        String a = picker.trim().toLowerCase(java.util.Locale.ROOT);
        String b = stored.trim().toLowerCase(java.util.Locale.ROOT);
        if (a.isEmpty() || b.isEmpty()) {
            return false;
        }
        if (a.equals(b)) {
            return true;
        }
        boolean aMasked = a.indexOf('*') >= 0;
        boolean bMasked = b.indexOf('*') >= 0;
        if (!aMasked && !bMasked) {
            // Neither masked: compare local parts, so a domain difference does not
            // hide the same account.
            String al = localPart(a);
            String bl = localPart(b);
            return !al.isEmpty() && al.equals(bl);
        }
        // The masked side is the pattern, whichever argument it came in as.
        return bMasked ? wildcardMatches(a, b) : wildcardMatches(b, a);
    }

    /** The part before '@', or the whole string when there is no '@'. */
    private static String localPart(String address) {
        int at = address.indexOf('@');
        return at > 0 ? address.substring(0, at) : address;
    }

    /**
     * Wildcard match where '*' absorbs zero or more characters.
     *
     * Zero is allowed on purpose: a two-character local part masks to "x***@dom",
     * and the stars have nothing left to absorb, so requiring at least one character
     * each would make that address unmatchable - the exact problem this helper must
     * not have for real users with short addresses.
     */
    private static boolean wildcardMatches(String text, String pattern) {
        int i = 0;
        int j = 0;
        while (j < pattern.length()) {
            char c = pattern.charAt(j);
            if (c == '*') {
                int stars = 0;
                while (j < pattern.length() && pattern.charAt(j) == '*') {
                    stars++;
                    j++;
                }
                if (j >= pattern.length()) {
                    // Trailing stars absorb whatever is left.
                    return true;
                }
                char next = pattern.charAt(j);
                // Search from i, but prefer the LAST position that still lets the
                // rest of the pattern match. A greedy first match picks an earlier
                // occurrence of the next character and then fails; e.g.
                // "verylonglo****art@x.y" against "verylonglocalpart@x.y" must skip
                // the 'a' at index 11 and use the one at 14.
                int best = -1;
                for (int at = text.indexOf(next, i); at >= 0;
                        at = text.indexOf(next, at + 1)) {
                    if (restMatches(text, pattern, j, at)) {
                        best = at;
                    }
                }
                if (best < 0) {
                    return false;
                }
                i = best;
            } else {
                if (i >= text.length() || text.charAt(i) != c) {
                    return false;
                }
                i++;
                j++;
            }
        }
        if (i == text.length()) {
            return true;
        }
        // Pattern ended but text continues: fine only when the pattern stopped
        // before the domain of the address.
        return pattern.indexOf('@') < 0 && text.charAt(i) == '@';
    }

    /** Whether pattern[j..] can consume text[at..] using the same wildcard rule. */
    private static boolean restMatches(String text, String pattern, int j, int at) {
        int i = at;
        while (j < pattern.length()) {
            char c = pattern.charAt(j);
            if (c == '*') {
                while (j < pattern.length() && pattern.charAt(j) == '*') {
                    j++;
                }
                if (j >= pattern.length()) {
                    return true;
                }
                char next = pattern.charAt(j);
                int found = text.indexOf(next, i);
                if (found < 0) {
                    return false;
                }
                i = found;
            } else {
                if (i >= text.length() || text.charAt(i) != c) {
                    return false;
                }
                i++;
                j++;
            }
        }
        return i == text.length() || pattern.indexOf('@') < 0;
    }

    private static void markEmailTried(Context context, String email) {
        emailsTriedThisRun.add(email);
    }

    private static int cycleCount(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            // Own day key: this used to borrow the picker-row day key, which nothing
            // writes, so the count read 0 forever and the daily cap never engaged.
            if (!today().equals(p.getString(KEY_CYCLE_DAY, ""))) {
                return 0;
            }
            return p.getInt(KEY_CYCLE_COUNT, 0);
        } catch (RuntimeException e) {
            return 0;
        }
    }

    private static void setCycleCount(Context context, int n) {
        try {
            a.g.s(context).edit()
                    .putString(KEY_CYCLE_DAY, today())
                    .putInt(KEY_CYCLE_COUNT, n).apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Clears the daily cycle counter.
     *
     * Called once when the stored count is at the cap but no switch ever produced a
     * reward that day. MEASURED 2026-12-09 09:50:36: every account's pool was empty,
     * so twelve "진행 불가" handovers consumed the whole quota
     *
     *     account_cycle_limit {"cycles":12}
     *
     * and the helper could not reach the one account whose pool had refilled. Those
     * switches gained nothing, so the quota they spent was never legitimately used.
     */
    static void resetCycleCount(Context context) {
        try {
            a.g.s(context).edit()
                    .putString(KEY_CYCLE_DAY, today())
                    .putInt(KEY_CYCLE_COUNT, 0).apply();
            android.util.Log.i("TBHelper", "event account_cycle_count_reset {}");
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static final String KEY_CYCLE_PENDING = "account_cycle_pending";
    /** When the pending cycle was booked; used to detect a stale leftover flag. */
    private static final String KEY_CYCLE_AT = "account_cycle_booked_at";
    /** A cycle alarm is booked 90s ahead; older than this is a leftover. */
    private static final long CYCLE_STALE_MS = 10L * 60L * 1000L;

    /**
     * Whether an incoming RUN_SLOT_0 alarm is allowed to start a run.
     *
     * The receiver used to check `schedule_enabled` alone, which silently broke
     * account cycling: the cycle books its own alarm, so with the daily 01:11
     * checkbox off the alarm fired and was thrown away. A cycle run is a separate
     * intent from the daily schedule and has to stand on its own.
     */
    public static boolean mayStartScheduledRun(Context context) {
        if (context == null) {
            return false;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null) {
                return false;
            }
            // One-shot: consume it on every path, not only when the daily schedule
            // is off. Otherwise a cycle/owed alarm leaves the flag set forever while
            // the schedule is on, and every later owed booking refuses itself while a
            // stale flag can start a stray run days later.
            boolean cycle = p.getBoolean(KEY_CYCLE_PENDING, false);
            if (cycle) {
                p.edit().putBoolean(KEY_CYCLE_PENDING, false).apply();
            }
            if (p.getBoolean("schedule_enabled", false)) {
                return true;
            }
            if (cycle) {
                android.util.Log.i("TBHelper", "event account_cycle_run_allowed {}");
                return true;
            }
            return false;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Books a run shortly after an account switch.
     *
     * Deliberately separate from {@link #scheduleRetry}: that one only fires when
     * the daily schedule is on and waits an hour, neither of which suits picking up
     * a freshly switched account. The pending flag is what lets the receiver accept
     * this alarm when the daily schedule is off.
     */
    private static boolean scheduleCycleRun(Context context) {
        try {
            AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
            PendingIntent pi = a.g.q(context, 0);
            if (am == null || pi == null) {
                return false;
            }
            a.g.s(context).edit().putBoolean(KEY_CYCLE_PENDING, true)
                    .putLong(KEY_CYCLE_AT, System.currentTimeMillis()).apply();
            setAlarm(am, System.currentTimeMillis() + CYCLE_START_DELAY_MS, pi);
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    // ---- AliExpress daily coins check-in ----

    private static final String ALI_PKG = "com.alibaba.aliexpresshd";
    private static final String KEY_ALI_CHECKIN = "ali_checkin";
    private static final String KEY_ALI_DAY = "ali_done_day";

    /** Whether the user asked for the AliExpress check-in. */
    public static boolean isAliCheckinEnabled(Context context) {
        try {
            return a.g.s(context).getBoolean(KEY_ALI_CHECKIN, false);
        } catch (RuntimeException e) {
            return false;
        }
    }

    public static void setAliCheckinEnabled(Context context, boolean on) {
        try {
            a.g.s(context).edit().putBoolean(KEY_ALI_CHECKIN, on).apply();
        } catch (RuntimeException ignored) {
            // setting only
        }
    }

    private static boolean aliDoneToday(Context context) {
        try {
            return today().equals(a.g.s(context).getString(KEY_ALI_DAY, ""));
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static void markAliDone(Context context) {
        try {
            a.g.s(context).edit().putString(KEY_ALI_DAY, today()).apply();
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /**
     * Runs the AliExpress coins check-in once a day, at the start of a run.
     *
     * Flow (verified live on 10-10): launch AliExpress, tap the account tab,
     * tap the coins entry, tap the claim button, confirm the done state, back
     * out. The worker relaunches TeraBox right after, so the detour does not
     * disturb the rounds.
     *
     * The only control ever tapped on the coins page is the exact label "받기".
     * Any other state ("코인 더 받기" once claimed, promos, missions) means hands
     * off: the helper backs out without touching anything. In particular "코인 더
     * 받기" is a missions entry, never a claim.
     */
    public static void runAliCheckin(Object service) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        if (stopped(s) || !isAliCheckinEnabled(s)) {
            return;
        }
        if (aliDoneToday(s)) {
            return;
        }
        android.util.Log.i("TBHelper", "event ali_checkin_begin {}");
        boolean aliLaunched = false;
        try {
            Intent intent = null;
            try {
                intent = s.getPackageManager().getLaunchIntentForPackage(ALI_PKG);
            } catch (RuntimeException ignored) {
                // fall through to the explicit component below
            }
            if (intent == null) {
                // Observed live: the package query can come back empty even with
                // the app installed and launchable (resolved entry
                // com.aliexpress.app.FirstActivity). Explicit component fallback.
                intent = new Intent("android.intent.action.MAIN");
                intent.addCategory("android.intent.category.LAUNCHER");
                intent.setClassName(ALI_PKG, "com.aliexpress.app.FirstActivity");
            }
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            if (stopped(s)) return;
            try {
                s.startActivity(intent);
                aliLaunched = true;
            } catch (android.content.ActivityNotFoundException notInstalled) {
                markAliDone(s);
                android.util.Log.i("TBHelper",
                        "event ali_checkin_skipped {\"reason\":\"not_installed\"}");
                return;
            }
            Thread.sleep(1500L);
            // AliExpress opens a poplayer video on launch. It covers the account
            // and coin controls and made the claim button look absent. Close
            // only its own X; never tap arbitrary nodes in the foreign window.
            closeAliPoplayer(s);
            logAliStep(s, "launched");
            if (!tapForeignExact(s, ALI_PKG, "계정", 10000L)) {
                // AliExpress sometimes opens a full-screen promo WebView (e.g. 천원딜)
                // over the home tab bar. Press Back once and retry "계정".
                logAliStep(s, "promo_back_dismiss");
                s.performGlobalAction(
                        android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
                Thread.sleep(1200L);
                closeAliPoplayer(s);
                if (!tapForeignExact(s, ALI_PKG, "계정", 10000L)) {
                    logAliStep(s, "account_tab_missing");
                    log("ali_checkin_failed", "account tab not found");
                    auditAppend(s, "ali fail account_tab");
                    leaveAli(s);
                    return;
                }
            }
            logAliStep(s, "account_tab_tapped");
            Thread.sleep(1500L);
            if (!tapForeignExact(s, ALI_PKG, "코인받기", 15000L)) {
                logAliStep(s, "coin_entry_missing");
                log("ali_checkin_failed", "coin entry not found");
                auditAppend(s, "ali fail coin_entry");
                leaveAli(s);
                return;
            }
            logAliStep(s, "coin_entry_tapped");
            Thread.sleep(1200L);
            // The poplayer can reappear over the coin page.
            closeAliPoplayer(s);
            logAliStep(s, "coin_page_opened");
            if (awaitForeignExact(s, ALI_PKG, "코인 더 받기", 3000L)
                    || isAliDailyCheckmarkVisible(s)) {
                markAliDone(s);
                android.util.Log.i("TBHelper", "event ali_checkin_already_done {}");
                auditAppend(s, "ali already_done");
                leaveAli(s);
                return;
            }
            if (!awaitForeignExact(s, ALI_PKG, "받기", 20000L)) {
                if (hasForeignExact(s, ALI_PKG, "코인 더 받기")
                        || isAliDailyCheckmarkVisible(s)) {
                    markAliDone(s);
                    android.util.Log.i("TBHelper", "event ali_checkin_already_done {}");
                    auditAppend(s, "ali already_done");
                } else {
                    logAliStep(s, "claim_button_missing");
                    log("ali_checkin_failed", "claim button not found");
                    auditAppend(s, "ali fail claim_missing");
                }
                leaveAli(s);
                return;
            }
            if (!tapForeignExact(s, ALI_PKG, "받기", 5000L)) {
                logAliStep(s, "claim_tap_failed");
                log("ali_checkin_failed", "claim tap failed");
                auditAppend(s, "ali fail claim_tap");
                leaveAli(s);
                return;
            }
            logAliStep(s, "claim_tapped");
            Thread.sleep(2500L);
            if (awaitForeignExact(s, ALI_PKG, "코인 더 받기", 15000L)
                    || isAliDailyCheckmarkVisible(s)) {
                markAliDone(s);
                android.util.Log.i("TBHelper", "event ali_checkin_done {}");
                auditAppend(s, "ali done");
            } else {
                logAliStep(s, "done_not_confirmed");
                log("ali_checkin_failed", "done state not confirmed");
                auditAppend(s, "ali fail done_unconfirmed");
            }
            leaveAli(s);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException e) {
            logAliStep(s, "exception");
            log("ali_checkin_failed", "exception");
            auditAppend(s, "ali fail exception");
            leaveAli(s);
        } finally {
            if (aliLaunched && !stopped(s)) {
                launchHostCleanTask(s);
                try {
                    awaitPackage(s, "com.dubox.drive", 10000L);
                    if (!stopped(s)) {
                        awaitAccountLine(s, 6000L);
                    }
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    /**
     * Recognizes the redesigned AliExpress coins page where a completed daily
     * check-in shows "매일 코인" + "오늘" + "✓" instead of the legacy "코인 더 받기".
     */
    private static boolean isAliDailyCheckmarkVisible(RewardAccessibilityService s) {
        try {
            List<a.A> nodes = s.readForeignWindow(ALI_PKG);
            if (nodes == null || nodes.isEmpty()) {
                return false;
            }
            boolean sawDailyCoins = false;
            boolean sawToday = false;
            boolean sawCheck = false;
            for (a.A node : nodes) {
                if (node == null || !node.h) {
                    continue;
                }
                String t = text(node).trim();
                if ("매일 코인".equals(t)) {
                    sawDailyCoins = true;
                } else if ("오늘".equals(t)) {
                    sawToday = true;
                } else if ("\u2713".equals(t) || "\u2714".equals(t)) {
                    sawCheck = true;
                }
                if (sawDailyCoins && sawToday && sawCheck) {
                    return true;
                }
            }
        } catch (RuntimeException ignored) {
            // fall through
        }
        return false;
    }

    /**
     * Logs a compact diagnostic snapshot of the current AliExpress window
     * (foreground package, window class, node count, and first 15 meaningful labels,
     * skipping single-digit coin-roller ticks and raw image filenames).
     */
    private static void logAliStep(RewardAccessibilityService s, String detail) {
        try {
            List<a.A> nodes = s.readForeignWindow(ALI_PKG);
            if (nodes == null || nodes.isEmpty()) {
                nodes = s.F();
            }
            int count = nodes == null ? 0 : nodes.size();
            StringBuilder labels = new StringBuilder();
            int kept = 0;
            if (nodes != null) {
                for (a.A node : nodes) {
                    if (node == null || !node.h) {
                        continue;
                    }
                    String t = text(node).trim();
                    if (t.isEmpty()) {
                        continue;
                    }
                    if (t.length() == 1 && t.charAt(0) >= '0' && t.charAt(0) <= '9') {
                        continue;
                    }
                    if (t.contains(".png_") || t.contains(".jpg_")) {
                        continue;
                    }
                    if (t.length() > 36) {
                        t = t.substring(0, 36);
                    }
                    if (kept > 0) {
                        labels.append(" | ");
                    }
                    labels.append(t.replace('"', '\'').replace('\n', ' ').replace('\r', ' '));
                    kept++;
                    if (kept >= 15) {
                        break;
                    }
                }
            }
            String pkg = s.o == null ? "" : s.o;
            String win = s.n == null ? "" : s.n;
            android.util.Log.i("TBHelper", "event ali_checkin_step {\"detail\":\""
                    + detail + "\",\"pkg\":\"" + pkg + "\",\"window\":\"" + win
                    + "\",\"nodes\":" + count + ",\"labels\":\"" + labels + "\"}");
        } catch (RuntimeException ignored) {
            // diagnostics only
        }
    }

    /** Backs out of AliExpress; the worker brings TeraBox back right after. */
    private static void leaveAli(RewardAccessibilityService s) {
        try {
            for (int i = 0; i < 2 && !stopped(s); i++) {
                s.performGlobalAction(
                        android.accessibilityservice.AccessibilityService.GLOBAL_ACTION_BACK);
                Thread.sleep(1200L);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // best effort cleanup
        }
    }

    /**
     * Closes the AliExpress poplayer video by its own close resource id.
     *
     * The poplayer is an app-open ad: it has no useful reward and its overlay
     * hides the coin page. Only the observed close id is touched; if it is not
     * there this returns false and the caller carries on with the normal flow.
     */
    private static boolean closeAliPoplayer(RewardAccessibilityService s) {
        List<a.A> nodes = s.readForeignWindow(ALI_PKG);
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (!node.c.contains("iv_close_poplayer_image")) {
                continue;
            }
            int x = node.a();
            int y = node.b();
            if (x <= 0 || y <= 0) {
                continue;
            }
            if (s.tapBlind(x, y)) {
                android.util.Log.i("TBHelper",
                        "event ali_poplayer_closed {\"resourceId\":\"" + node.c + "\"}");
                return true;
            }
        }
        return false;
    }

    /** Whether the exact label is currently visible in another app's window. */
    private static boolean hasForeignExact(RewardAccessibilityService s, String pkg, String needle) {
        List<a.A> nodes = s.readForeignWindow(pkg);
        if (nodes == null) {
            return false;
        }
        for (a.A node : nodes) {
            if (node != null && node.h && needle.equals(text(node).trim())) {
                return true;
            }
        }
        return false;
    }

    /** Waits for the exact label in another app's window. */
    private static boolean awaitForeignExact(RewardAccessibilityService s, String pkg,
                                             String needle, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (System.currentTimeMillis() < deadline) {
            if (stopped(s)) {
                return false;
            }
            if (hasForeignExact(s, pkg, needle)) {
                return true;
            }
            Thread.sleep(800L);
        }
        return hasForeignExact(s, pkg, needle);
    }

    /**
     * Taps the first visible node with exactly this label in another app's window.
     *
     * Exact match on purpose: "받기" must not match "코인받기" or "코인 더 받기".
     * Uses the blind tap route, which works regardless of stop state.
     */
    private static boolean tapForeignExact(RewardAccessibilityService s, String pkg,
                                           String needle, long timeoutMs)
            throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (!stopped(s) && System.currentTimeMillis() < deadline) {
            List<a.A> nodes = s.readForeignWindow(pkg);
            if (nodes != null) {
                for (a.A node : nodes) {
                    if (node == null || !node.h) {
                        continue;
                    }
                    if (!needle.equals(text(node).trim())) {
                        continue;
                    }
                    if (node.a() <= 0 || node.b() <= 0) {
                        continue;
                    }
                    if (s.tapBlind(node.a(), node.b())) {
                        return true;
                    }
                }
            }
            Thread.sleep(800L);
        }
        return false;
    }

    // ---- missed-schedule catch-up ----

    /** Minutes past 01:11 after which the daily run counts as missed. */
    private static final int MISSED_SCHEDULE_GRACE_MIN = 30;
    private static final long CATCHUP_DELAY_MS = 60L * 1000L;

    /**
     * Books an immediate run when today's 01:11 schedule never fired.
     *
     * Covered cases: phone off overnight, alarm dropped without reboot.
     * Checked at boot (BootReceiver) and whenever the app comes forward
     * (MainActivity.onResume); every guard below makes repeat calls harmless.
     *
     * Books through the same one-shot slot the cycle/owed runs use, so the
     * receiver accepts it and the B1 consumption rule applies.
     *
     * @return true when a catch-up run was booked
     */
    public static boolean catchMissedSchedule(Context context) {
        if (context == null) {
            return false;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null || !p.getBoolean("schedule_enabled", false)) {
                return false;
            }
            // Day over or already producing: nothing to catch up.
            if (allAccountsSpentToday(context) || roundsToday(context) > 0) {
                return false;
            }
            // A run - or an already booked follow-up - is in flight. A second
            // worker would fight it for the screen.
            if (p.getBoolean("run_requested", false)
                    || p.getBoolean(KEY_CYCLE_PENDING, false)) {
                return false;
            }
            // Too early: the normal alarm may still arrive.
            java.util.Calendar c = java.util.Calendar.getInstance();
            int mins = c.get(java.util.Calendar.HOUR_OF_DAY) * 60
                    + c.get(java.util.Calendar.MINUTE);
            if (mins < 1 * 60 + 11 + MISSED_SCHEDULE_GRACE_MIN) {
                return false;
            }
            AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
            PendingIntent pi = a.g.q(context, 0);
            if (am == null || pi == null) {
                return false;
            }
            p.edit().putBoolean(KEY_CYCLE_PENDING, true)
                    .putLong(KEY_CYCLE_AT, System.currentTimeMillis()).apply();
            setAlarm(am, System.currentTimeMillis() + CATCHUP_DELAY_MS, pi);
            android.util.Log.i("TBHelper", "event schedule_missed_catchup_booked {}");
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** Use only this reading, even if a different account has a recent log entry. */
    public static void rememberAccountSnapshotSafe(Object service, Object reading) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        registerService(s);
        String gold = reading instanceof String ? ((String) reading).trim() : "";
        if (parseGold(gold) <= 0 && !"0".equals(gold)) gold = "";
        rememberAccountSnapshot(s, gold);
        // First progress reading of this run: if Gold is above the last figure recorded,
        // a round was paid while the helper was not running and has to be credited.
        creditGoldEarnedWhileAway(s, parseGold(gold));
    }

    /** "46,096" as a number, or 0 when it cannot be read. */
    private static long parseGold(String gold) {
        if (gold == null || gold.isEmpty()) {
            return 0L;
        }
        try {
            return Long.parseLong(gold.replace(",", "").trim());
        } catch (NumberFormatException e) {
            return 0L;
        }
    }

    /**
     * One backward scan serves two callers that used to parse the whole
     * 2000-event array separately: latest progress and last round.
     * The parsed result is cached against the raw JSON, so the worker and the UI
     * share it until a new event is appended.
     */
    private static final class EventSnapshot {
        final String raw;
        final String progress;
        final int round;

        EventSnapshot(String raw, String progress, int round) {
            this.raw = raw;
            this.progress = progress;
            this.round = round;
        }
    }

    private static EventSnapshot eventSnapshotCache;

    private static synchronized EventSnapshot eventSnapshot(Context context) {
        try {
            String raw = a.g.s(context).getString("events", "[]");
            EventSnapshot cached = eventSnapshotCache;
            if (cached != null && cached.raw.equals(raw)) {
                return cached;
            }
            String progress = "";
            int round = 0;
            boolean roundFound = false;
            org.json.JSONArray arr = new org.json.JSONArray(raw);
            for (int i = arr.length() - 1; i >= 0; i--) {
                org.json.JSONObject o = arr.optJSONObject(i);
                if (o == null) {
                    continue;
                }
                org.json.JSONObject d = o.optJSONObject("details");
                if (d == null) {
                    continue;
                }
                if (!roundFound && d.has("round")) {
                    round = d.optInt("round", 0);
                    roundFound = true;
                }
                if (progress.isEmpty()) {
                    String p = d.optString("progress_after", "");
                    if (p.isEmpty()) {
                        p = d.optString("progress", "");
                    }
                    if (p.indexOf('/') > 0) {
                        progress = p;
                    }
                }
                if (roundFound && !progress.isEmpty()) {
                    break;
                }
            }
            EventSnapshot next = new EventSnapshot(raw, progress, round);
            eventSnapshotCache = next;
            return next;
        } catch (org.json.JSONException | RuntimeException e) {
            return new EventSnapshot("", "", 0);
        }
    }

    /**
     * Records what was just read for the account that is signed in now.
     *
     * The home screen lists every account, and each row wants that account's own
     * Gold - a single shared figure would be wrong the moment accounts are cycled.
     * The account is identified by its storage line, the only thing that tells the
     * three apart (two share the display name "Account Holder").
     *
     * Called on every progress read, so the stored values stay close to live.
     *
     * @param gold the Gold figure as displayed, e.g. "1,724"
     */
    public static void rememberAccountSnapshot(Object service, String gold) {
        if (!(service instanceof RewardAccessibilityService)) {
            return;
        }
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        String rawId = accountIdFromNodes(s.F());
        String id = rawId.isEmpty() ? verifiedAccount : resolveAccountKey(s, rawId);
        if (id.isEmpty()) return;
        try {
            SharedPreferences p = a.g.s(s);
            SharedPreferences.Editor e = p.edit();
            e.putString(KEY_ACCOUNT_ID, id);
            if (gold != null && !gold.isEmpty()) {
                e.putString("gold_" + id, gold);
            }
            // Reward progress belongs to the account, not to the app: each account has
            // its own daily 200. Storing it per account lets the home screen show a bar
            // for every account instead of only for the one signed in now.
            String progress = latestProgress(s);
            if (!progress.isEmpty()) {
                e.putString("prog_" + id, progress);
            }
            // Keep the order accounts were first seen so the list does not reshuffle.
            String seen = p.getString(KEY_ACCOUNT_ORDER, "");
            if (!seen.contains("|" + id + "|")) {
                e.putString(KEY_ACCOUNT_ORDER, (seen.isEmpty() ? "|" : seen) + id + "|");
            }
            e.apply();
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    /**
     * Newest "current/target" reward progress from the stored event log.
     *
     * The log keeps progress as a single string such as "174/200"; the Gold lookup
     * next to this one deliberately skips those, so the two cannot share a reader.
     *
     * @return e.g. "174/200", or "" when the log holds none
     */
    private static String latestProgress(Context context) {
        return eventSnapshot(context).progress;
    }

    private static final String KEY_ACCOUNT_ORDER = "account_order";

    static String displayGold(String snapshot, long seen) {
        if ("0".equals(snapshot)) return "0";
        long amount = parseGold(snapshot);
        if (amount <= 0) amount = seen;
        return amount > 0 ? String.format(java.util.Locale.US, "%,d", amount) : "";
    }

    /** Gold last seen for an account, or "" when that account has not run yet. */
    public static String accountGold(Context context, String accountId) {
        if (context == null || accountId == null || accountId.isEmpty()) {
            return "";
        }
        try {
            SharedPreferences p = a.g.s(context);
            return displayGold(p.getString("gold_" + accountId, ""),
                    p.getLong(KEY_GOLD_SEEN + "_" + accountId, 0L));
        } catch (RuntimeException e) {
            return "";
        }
    }

    /**
     * Accounts seen today, in the order they were first used.
     *
     * @return ids, possibly empty
     */
    public static String[] knownAccounts(Context context) {
        if (context == null) {
            return new String[0];
        }
        try {
            String raw = a.g.s(context).getString(KEY_ACCOUNT_ORDER, "");
            if (raw.length() < 3) {
                return new String[0];
            }
            // Earlier builds appended a bucketed used figure ("8024GB/GB44"), which
            // moved as files changed, so one account could be listed several times over.
            // Those entries are dropped rather than migrated: their round counts were
            // split across the variants and are not worth reassembling.
            String current = pref(context, KEY_ACCOUNT_ID, "");
            java.util.ArrayList<String> kept = new java.util.ArrayList<>();
            boolean changed = false;
            for (String x : raw.split("\\|")) {
                if (x.isEmpty()) {
                    continue;
                }
                if (x.indexOf('/') >= 0 || kept.contains(x)) {
                    changed = true;
                    continue;
                }
                // A storage total that changed ("accountD-storage" -> "30GB") leaves the old
                // id behind as a 0-round row. Drop it once it has no rounds, no
                // ledger, no email mapping and is not the account in use; if it is
                // real it will be re-added the moment it runs.
                //
                // IMPORTANT (2026-11-25): the email mapping is NOT evidence that
                // the account is still signed in. `acct_of_` is written once and
                // survives logout, which left four rows on the home screen while
                // TeraBox had only two accounts signed in. Only *today's*
                // activity keeps a row: the account in use, rounds recorded
                // today, a done-today mark, or a ledger total. A stale mapping
                // alone no longer qualifies, so ghost rows are pruned.
                if (isAccountExcluded(context, x)) {
                    changed = true;
                    continue;
                }
                if (!x.equals(current)
                        && accountRounds(context, x) == 0
                        && !accountDoneToday(context, x)
                        && stageImpliedTotal(context, x) == 0) {
                    changed = true;
                    continue;
                }
                kept.add(x);
            }
            // Deduplicate a bare storage row ("30GB") and a split row
            // ("30GB:user@example.com") when both represent the SAME email
            // (left over from upgrading before shared-storage ownership check).
            for (int i = kept.size() - 1; i >= 0; i--) {
                String aId = kept.get(i);
                int colon = aId.indexOf(':');
                if (colon <= 0) {
                    continue;
                }
                String bare = aId.substring(0, colon);
                String splitEmail = aId.substring(colon + 1);
                int bareIdx = kept.indexOf(bare);
                if (bareIdx < 0) {
                    continue;
                }
                String bareEmail = storedAccountEmail(context, bare);
                if (!bareEmail.isEmpty() && emailMatches(splitEmail, bareEmail)) {
                    int maxRounds = Math.max(accountRounds(context, bare),
                            accountRounds(context, aId));
                    if (maxRounds > accountRounds(context, aId)) {
                        setAccountRounds(context, aId, maxRounds);
                    }
                    if (accountDoneToday(context, bare)) {
                        markAccountDone(context, aId);
                    }
                    if (bare.equals(current)) {
                        a.g.s(context).edit().putString(KEY_ACCOUNT_ID, aId).apply();
                        current = aId;
                    }
                    kept.remove(bareIdx);
                    changed = true;
                }
            }
            if (changed) {
                StringBuilder clean = new StringBuilder();
                for (String x : kept) {
                    clean.append('|').append(x);
                }
                if (clean.length() > 0) {
                    clean.append('|');
                }
                a.g.s(context).edit()
                        .putString(KEY_ACCOUNT_ORDER, clean.toString()).apply();
            }
            return kept.toArray(new String[0]);
        } catch (RuntimeException e) {
            return new String[0];
        }
    }

    /**
     * Whether the picker has already tied an email to this account id.
     *
     * NOT used to decide row visibility any more: `acct_of_` is written once and
     * outlives logout, so treating it as "still signed in" kept four rows on the
     * home screen while TeraBox had two accounts. Kept for callers that only need
     * the display label.
     */
    private static boolean hasEmailMapping(Context context, String accountId) {
        if (context == null || accountId == null || accountId.isEmpty()) {
            return false;
        }
        try {
            for (java.util.Map.Entry<String, ?> e : a.g.s(context).getAll().entrySet()) {
                if (e.getKey() != null && e.getKey().startsWith("acct_of_")
                        && accountId.equals(e.getValue())) {
                    return true;
                }
            }
        } catch (RuntimeException ignored) {
            // fall through to false
        }
        return false;
    }

    // ---- colours for code that paints directly ----

    /**
     * Resolves one of the tj_* colours by name.
     *
     * Several places paint views in code rather than from the layout, with the value
     * written in as an integer. Those calls ignored the light/dark split entirely -
     * the cards turned white while the background behind them stayed dark. Looking
     * the colour up by name lets the same call follow the current theme.
     *
     * @param name colour resource name, e.g. "tj_bg"
     * @param fallback returned when the resource cannot be found
     */
    public static int color(Context context, String name, int fallback) {
        if (context == null || name == null) {
            return fallback;
        }
        try {
            int id = context.getResources().getIdentifier(name, "color", context.getPackageName());
            if (id == 0) {
                return fallback;
            }
            return context.getResources().getColor(id, context.getTheme());
        } catch (RuntimeException e) {
            return fallback;
        }
    }

    /** Screen background. */
    public static int bg(Context c)        { return color(c, "tj_bg",        0xFF0D1117); }
    /** Divider and border. */
    public static int line(Context c)      { return color(c, "tj_line",      0xFF30394B); }
    /** Body text. */
    public static int text(Context c)      { return color(c, "tj_text",      0xFFF1F3F7); }
    /** Secondary text. */
    public static int dim(Context c)       { return color(c, "tj_dim",       0xFF98A2B4); }
    /** Tertiary text. */
    public static int dim2(Context c)      { return color(c, "tj_dim2",      0xFF7C879B); }
    /** Accent, used for selection and the start button. */
    public static int accent(Context c)    { return color(c, "tj_accent",    0xFF9A86FF); }
    /** Text drawn on top of the accent. */
    public static int onAccent(Context c)  { return color(c, "tj_on_accent", 0xFF17121F); }
    /** Healthy state. */
    public static int ok(Context c)        { return color(c, "tj_ok",        0xFF7DE3C3); }
    /** Stop button text. */
    public static int warn(Context c)      { return color(c, "tj_warn",      0xFFFF8FA3); }
    /** Stop button background. */
    public static int stopBg(Context c)    { return color(c, "tj_stop_bg",   0xFF3A1F28); }
    /** Inactive track behind a progress bar. */
    public static int glass(Context c)     { return color(c, "tj_panel", 0x73FFFFFF); }
    public static int track(Context c)     { return color(c, "tj_track",     0xFF273143); }

    // ---- home screen content ----

    /**
     * Fills the ring, the run-state pill, the timeline and the account rows.
     *
     * Everything here is read from what the run already stored, so the home screen
     * needs no extra work from the worker. Called from the activity whenever the
     * dashboard is refreshed.
     */
    public static void updateHome(Object activity) {
        if (!(activity instanceof MainActivity)) {
            return;
        }
        MainActivity a = (MainActivity) activity;
        try {
            applyBottomNavigationInsets(a);
            calibrateAllAccounts(a);
            fillRing(a);
            fillPill(a);
            fillTimeline(a);
            fillAccounts(a);
            bindExcludedAccountsResetRow(a);
            maybeShowOverlayStopPrompt(a);
        } catch (RuntimeException ignored) {
            // the screen is display-only; never let it break the run
        }
    }



    private static final Object NAV_INSET_TAG = new Object();

    /**
     * Pads the bottom navigation bar above the Android system navigation bar
     * (3-button or gesture) on edge-to-edge Android 15+ without touching the top
     * status-bar padding that MainActivity already applies to mainRoot.
     */
    private static void applyBottomNavigationInsets(MainActivity a) {
        final android.view.View nav = a.findViewByName("bottomNavigation");
        if (nav == null) {
            return;
        }
        if (nav.getTag() == NAV_INSET_TAG) {
            return;
        }
        nav.setTag(NAV_INSET_TAG);
        // Match the app palette even when Android uses the opposite theme.
        android.view.Window window = a.getWindow();
        boolean light = android.graphics.Color.red(bg(a)) > 128;
        if (android.os.Build.VERSION.SDK_INT >= 30 && window.getInsetsController() != null) {
            int mask = android.view.WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                    | android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
            window.getInsetsController().setSystemBarsAppearance(light ? mask : 0, mask);
        } else {
            android.view.View decor = window.getDecorView();
            int mask = android.view.View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
                    | android.view.View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            int flags = decor.getSystemUiVisibility();
            decor.setSystemUiVisibility(light ? flags | mask : flags & ~mask);
        }
        final int baseLeft = nav.getPaddingLeft();
        final int baseTop = nav.getPaddingTop();
        final int baseRight = nav.getPaddingRight();
        final int baseBottom = nav.getPaddingBottom();
        nav.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() {
            @Override
            public android.view.WindowInsets onApplyWindowInsets(
                    android.view.View v, android.view.WindowInsets insets) {
                int bottom = 0;
                if (insets != null) {
                    if (android.os.Build.VERSION.SDK_INT >= 30) {
                        bottom = insets.getInsets(
                                android.view.WindowInsets.Type.navigationBars()).bottom;
                    } else {
                        bottom = insets.getSystemWindowInsetBottom();
                    }
                }
                v.setPadding(baseLeft, baseTop, baseRight, baseBottom + bottom);
                return insets;
            }
        });
        nav.requestApplyInsets();
    }

    private static void fillRing(MainActivity a) {
        android.view.View v = a.findViewByName("ringGauge");
        if (!(v instanceof RewardWaveView)) {
            return;
        }
        String[] ids = knownAccounts(a);
        boolean multi = isMultiAccountEnabled(a) && ids.length > 1;
        int current;
        int target;
        boolean done;
        if (multi) {
            current = 0;
            target = ids.length * DAILY_TARGET;
            done = true;
            for (String id : ids) {
                int r = accountRounds(a, id);
                current += r;
                if (!accountDoneToday(a, id) && r < DAILY_TARGET) {
                    done = false;
                }
            }
        } else {
            // Counted rounds, not the progress string. TeraBox splits the daily 200 into
            // stages and shows only the current stage ("99/100"), so that string is never
            // the day's total. The counter here is incremented once per round whose Gold
            // went up, which holds across stage boundaries.
            current = accountRounds(a, pref(a, KEY_ACCOUNT_ID, ""));
            target = DAILY_TARGET;
            if (current == 0) {
                // Nothing counted yet today - fall back to the app's own round tally so the
                // ring is not stuck at zero for the first minute of a run. Only today's
                // reading counts: yesterday's left the ring showing a full 200/200 while
                // the account list below it correctly read 0.
                Matcher m = PROGRESS.matcher(progressForToday(a));
                if (m.find()) {
                    try {
                        current = Integer.parseInt(m.group(1));
                    } catch (NumberFormatException ignored) {
                        current = 0;
                    }
                }
            }
            done = accountDoneToday(a, pref(a, KEY_ACCOUNT_ID, ""));
        }
        if (current > target) {
            current = target;
        }
        fillRingLabels(a, current, target, done);
        ((RewardWaveView) v).setProgress(current, target, textView(a, "rewardProgressCurrent"));
    }

    /**
     * Writes the numbers under and inside the ring.
     *
     * The ring itself draws no text, and the two labels are separate views so the
     * large current value and the smaller total can be styled apart.
     */
    private static void fillRingLabels(MainActivity a, int current, int target, boolean done) {
        android.widget.TextView cur = textView(a, "rewardProgressCurrent");
        android.widget.TextView tot = textView(a, "rewardProgressTotal");
        android.widget.TextView rem = textView(a, "rewardProgressRemaining");
        if (cur != null) {
            cur.setText(String.valueOf(current));
        }
        if (tot != null) {
            tot.setText(String.valueOf(target));
            android.widget.TextView percent = textView(a, "goalPercent");
            if (percent != null) {
                int tenths = target > 0 ? current * 1000 / target : 0;
                percent.setText(tenths / 10 + (tenths % 10 == 0 ? "" : "." + tenths % 10) + "%");
            }
        }
        if (rem == null) {
            return;
        }
        int left = target - current;
        if (done || left <= 0) {
            rem.setText("\uc624\ub298 \ubcf4\uc0c1 \uc644\ub8cc");
            rem.setTextColor(ok(a));
        } else {
            rem.setText("\uc624\ub298 \ubaa9\ud45c\uae4c\uc9c0 " + left + "\ud68c");
            rem.setTextColor(text(a));
        }
    }

    /** Shows whether a run is going, and which round it is on. */
    private static void fillPill(MainActivity a) {
        android.widget.TextView t = textView(a, "runStatePill");
        if (t == null) {
            return;
        }
        String status = "";
        int round = 0;
        try {
            org.json.JSONObject snapshot = new org.json.JSONObject(pref(a, "status", "{}"));
            status = snapshot.optString("state", "");
            round = snapshot.optInt("round", 0);
        } catch (org.json.JSONException ignored) {
            // No saved state yet.
        }
        // The stage names come from the run's own status string, so the pill says what
        // the automation is actually doing rather than a flat "running". Checked
        // longest-lived stage first: WATCHING is where most of a round is spent.
        String stage = null;
        if (preparingRun() || status.equals("REQUESTED") || status.equals("VERIFYING_APP")) {
            stage = "\uc900\ube44 \uc911";
        } else if (status.contains("WATCHING")) {
            stage = "\uc2dc\uce6d \uc911";
        } else if (status.contains("OPENING")) {
            stage = "\uad11\uace0 \uc5ec\ub294 \uc911";
        } else if (status.contains("READING")) {
            stage = "\uc9c4\ud589 \uc77d\ub294 \uc911";
        } else if (status.contains("RETURNING")) {
            stage = "\ub3cc\uc544\uc624\ub294 \uc911";
        } else if (status.contains("STARTING")) {
            stage = "\uc2dc\uc791 \uc911";
        }
        if (stage != null) {
            t.setText(round > 0 ? stage + "  \u00b7  " + round + "\ud68c\ucc28" : stage);
            t.setTextColor(accent(a));
            return;
        }
        if (status.contains("COMPLETED")) {
            t.setText("\uc624\ub298 \ubaa9\ud45c \uc644\ub8cc");
            t.setTextColor(ok(a));
            return;
        }
        t.setText("\ub300\uae30 \uc911");
        t.setTextColor(dim(a));
    }

    /**
     * Last two finished rounds plus what is happening now.
     *
     * Reads the stored event list backwards. Three lines is enough to say "where am
     * I" without turning the home screen into a log - the history tab already has
     * the full list.
     */
    private static void fillTimeline(MainActivity a) {
        android.widget.TextView l1 = textView(a, "timeline1");
        android.widget.TextView l2 = textView(a, "timeline2");
        android.widget.TextView l3 = textView(a, "timeline3");
        if (l1 == null) {
            return;
        }
        // The block is hidden in the current layout. Do not parse the whole event
        // log for views nobody can see.
        android.view.View parent = (l1.getParent() instanceof android.view.View)
                ? (android.view.View) l1.getParent() : null;
        if (parent == null || parent.getVisibility() != android.view.View.VISIBLE) {
            return;
        }
        // Rounds are collected with their numbers so they can be ordered properly.
        // Reading the log backwards is not enough: it spans more than one run, so a
        // fresh round 1 sits next to round 12 from the previous run and the list
        // looked scrambled. Keeping only rounds that descend from the newest one
        // confines the list to the run in progress.
        int[] rounds = new int[3];
        boolean[] ok = new boolean[3];
        long[] at = new long[3];
        int found = 0;
        int lastSeen = Integer.MAX_VALUE;
        long prevStamp = 0L;
        try {
            org.json.JSONArray arr = new org.json.JSONArray(pref(a, "events", "[]"));
            for (int i = arr.length() - 1; i >= 0 && found < 3; i--) {
                org.json.JSONObject o = arr.optJSONObject(i);
                if (o == null) {
                    continue;
                }
                String type = o.optString("type", "");
                boolean done = "round_complete".equals(type);
                boolean failed = "round_failed".equals(type);
                if (!done && !failed) {
                    continue;
                }
                org.json.JSONObject d = o.optJSONObject("details");
                if (d == null) {
                    continue;
                }
                int r = d.optInt("round", 0);
                if (r <= 0 || r >= lastSeen) {
                    continue;
                }
                lastSeen = r;
                rounds[found] = r;
                ok[found] = done;
                at[found] = o.optLong("timestampMs", 0L);
                found++;
            }
        } catch (org.json.JSONException | RuntimeException ignored) {
            // fall through to the empty message
        }
        if (found == 0) {
            l1.setText("\uc544\uc9c1 \uc2e4\ud589 \uae30\ub85d\uc774 \uc5c6\uc2b5\ub2c8\ub2e4");
            l1.setTextColor(dim(a));
            hide(l2);
            hide(l3);
            return;
        }
        // Collected newest-first, shown oldest-first so the list reads downwards and
        // the latest round ends up nearest the status pill.
        android.widget.TextView[] slots = new android.widget.TextView[] { l1, l2, l3 };
        int shown = 0;
        for (int i = found - 1; i >= 0; i--) {
            StringBuilder sb = new StringBuilder();
            sb.append(rounds[i]).append(ok[i]
                    ? "\ud68c\ucc28 \uc644\ub8cc"
                    : "\ud68c\ucc28 \uc2e4\ud328");
            // How long the round took, measured between consecutive completions. Only
            // available where two entries sit next to each other in the log, so the
            // oldest line shown carries no duration.
            if (i + 1 < found && at[i] > 0L && at[i + 1] > 0L) {
                long secs = (at[i] - at[i + 1]) / 1000L;
                if (secs > 0L && secs < 600L) {
                    sb.append("  \u00b7  ").append(secs).append("\ucd08");
                }
            }
            show(slots[shown], sb.toString(), (i == 0) ? text(a) : dim(a));
            shown++;
        }
        for (int i = shown; i < slots.length; i++) {
            hide(slots[i]);
        }
    }

    /**
     * One row per account seen today, each with its own Gold.
     *
     * Rows are built into the `accountsRows` container instead of being looked up by
     * name from the layout. The layout used to declare a fixed number of rows
     * (account1..account3, later account4), so every account past that count was
     * identified, counted into the heading and written to the log, but had no view to
     * appear in. Building them here means any number of accounts draws correctly and
     * adding one needs no layout change at all.
     */
    private static void fillAccounts(MainActivity a) {
        android.view.View containerView = a.findViewByName("accountsRows");
        if (!(containerView instanceof android.view.ViewGroup)) {
            return;
        }
        android.view.ViewGroup container = (android.view.ViewGroup) containerView;
        String[] ids = knownAccounts(a);
        // One label + one track per account, so the child count follows the accounts.
        int wantChildren = accountRowChildCount(ids.length);
        while (container.getChildCount() > wantChildren) {
            container.removeViewAt(container.getChildCount() - 1);
        }
        while (container.getChildCount() < wantChildren) {
            android.view.View child = buildAccountRowChild(a, container, container.getChildCount());
            if (child == null) {
                break;
            }
            container.addView(child);
        }
        if (ids.length == 0) {
            android.widget.TextView only = asText(container.getChildAt(0));
            if (only != null) {
                only.setOnClickListener(null);
                only.setClickable(false);
                only.setCompoundDrawablesRelativeWithIntrinsicBounds(
                        a.getResources().getIdentifier("person","drawable",a.getPackageName()),0,0,0);
                only.setText("첫 시청 후 계정별 보상을 볼 수 있어요.");
                GlassSurface.apply(only, "glassCard");
                only.setTextColor(dim(a));
            }
            fillAccountsHeading(a, 0, 0);
            return;
        }
        final String current = pref(a, KEY_ACCOUNT_ID, "");
        final MainActivity act = a;
        java.util.Arrays.sort(ids, new java.util.Comparator<String>() {
            @Override
            public int compare(String x, String y) {
                int rx = accountDisplayRank(act, x, current);
                int ry = accountDisplayRank(act, y, current);
                if (rx != ry) return rx - ry;
                return accountRounds(act, y) - accountRounds(act, x);
            }
        });
        int doneAll = 0;
        int targetAll = 0;
        for (int i = 0; i < ids.length; i++) {
            String id = ids[i];
            boolean live = id.equals(current);
            String gold = accountGold(a, id);
            int done = accountRounds(a, id);
            StringBuilder sb = new StringBuilder();
            sb.append(accountLabel(a, id));
            sb.append("\n").append(done).append("/").append(DAILY_TARGET);
            doneAll += done;
            targetAll += DAILY_TARGET;
            sb.append(" \u00b7 Gold ").append(gold.isEmpty() ? "\u2014" : gold);
            if (live) {
                sb.append(" \u00b7 \ud604\uc7ac");
            }
            android.widget.TextView row = asText(container.getChildAt(i * 2));
            if (row != null) {
                row.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, 13.5f);
                row.setMaxLines(2);
                row.setEllipsize(android.text.TextUtils.TruncateAt.END);
                row.setText(sb.toString());
                row.setTextColor(text(a));
                row.setCompoundDrawablesRelativeWithIntrinsicBounds(
                        a.getResources().getIdentifier("person","drawable",a.getPackageName()),0,
                        a.getResources().getIdentifier("detail_arrow","drawable",a.getPackageName()),0);
                row.setOnClickListener(new android.view.View.OnClickListener() {
                    @Override public void onClick(android.view.View view) {
                        showAccountDetails(a, id);
                    }
                });
                GlassSurface.apply(row, live ? "glassCurrent" : "glassCard");
                row.setVisibility(android.view.View.VISIBLE);
            }
            fillAccountBarIn(container.getChildAt(i * 2 + 1), done, DAILY_TARGET, live, a);
        }
        fillAccountsHeading(a, doneAll, targetAll);
    }

    /**
     * How many children the account card needs for {@code accountCount} accounts.
     *
     * Two per account (a label and its progress track), and one placeholder label
     * when nothing is known yet. Kept as a function so the rule is testable; the
     * card must never impose a ceiling on the number of accounts.
     */
    static int accountRowChildCount(int accountCount) {
        return accountCount <= 0 ? 1 : accountCount * 2;
    }

    /** Children are label, track, label, track: even index is the text row. */
    private static android.widget.TextView asText(android.view.View v) {
        return (v instanceof android.widget.TextView) ? (android.widget.TextView) v : null;
    }

    /**
     * Creates the child at {@code index} of the account list.
     *
     * The markup matches what activity_midnight.xml used to declare by hand: a 10sp
     * label, then a 5dp track holding the fill view. Sizes are in pixels after
     * {@link #dp}.
     */
    private static android.view.View buildAccountRowChild(MainActivity a,
                                                          android.view.ViewGroup parent, int index) {
        boolean isLabel = (index % 2) == 0;
        boolean first = index == 0;
        if (isLabel) {
            android.widget.TextView t = new android.widget.TextView(a);
            android.widget.LinearLayout.LayoutParams lp = new android.widget.LinearLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            if (!first) {
                lp.topMargin = dp(a, 9);
            }
            t.setLayoutParams(lp);
            t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, 14f);
            GlassSurface.apply(t, "glassCard");
            t.setGravity(android.view.Gravity.START | android.view.Gravity.CENTER_VERTICAL);
            t.setPadding(dp(a,16),dp(a,16),dp(a,16),dp(a,16));
            t.setCompoundDrawablesRelativeWithIntrinsicBounds(
                    a.getResources().getIdentifier("person","drawable",a.getPackageName()),0,0,0);
            t.setCompoundDrawablePadding(dp(a,12));
            t.setTextColor(first ? dim(a) : text(a));
            return t;
        }
        android.widget.FrameLayout track = new android.widget.FrameLayout(a);
        android.widget.LinearLayout.LayoutParams tlp = new android.widget.LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 2));
        tlp.leftMargin = tlp.rightMargin = dp(a, 18);
        tlp.topMargin = dp(a, 3);
        track.setLayoutParams(tlp);
        track.setBackgroundColor(colorOf(a, "tj_track"));
        track.setVisibility(android.view.View.GONE);
        android.view.View fill = new android.view.View(a);
        android.widget.FrameLayout.LayoutParams flp = new android.widget.FrameLayout.LayoutParams(
                0, android.view.ViewGroup.LayoutParams.MATCH_PARENT);
        fill.setLayoutParams(flp);
        fill.setBackgroundColor(colorOf(a, "tj_accent"));
        track.addView(fill);
        return track;
    }

    /** dp to pixels, for the rows that are built in code. */
    private static int dp(Context a, int value) {
        return Math.round(android.util.TypedValue.applyDimension(
                android.util.TypedValue.COMPLEX_UNIT_DIP, value,
                a.getResources().getDisplayMetrics()));
    }

    /** A colour from the app's palette, or 0 when the name does not resolve. */
    private static int colorOf(MainActivity a, String name) {
        try {
            return a.getResources().getColor(
                    a.getResources().getIdentifier(name, "color", a.getPackageName()));
        } catch (RuntimeException e) {
            return 0;
        }
    }

    /**
     * Sizes one account's progress bar.
     *
     * The fill is a bare View, so its width is set against the measured track. On
     * the first layout pass the track has no width yet; posting the work puts it
     * after measurement, when a real number is available.
     *
     * @param trackView the row's track (a FrameLayout whose only child is the fill)
     * @param live true for the account signed in now, which gets the accent colour
     */
    private static void fillAccountBarIn(android.view.View trackView, int done, int target,
                                         boolean live, MainActivity a) {
        try {
            if (!(trackView instanceof android.view.ViewGroup)) {
                return;
            }
            final android.view.ViewGroup track = (android.view.ViewGroup) trackView;
            if (track.getChildCount() == 0) {
                return;
            }
            final android.view.View fill = track.getChildAt(0);
            if (target <= 0) {
                track.setVisibility(android.view.View.GONE);
                return;
            }
            track.setVisibility(android.view.View.VISIBLE);
            fill.setBackgroundColor(live ? accent(a) : dim2(a));
            final float ratio = Math.min(1f, Math.max(0f, (float) done / (float) target));
            track.post(new Runnable() {
                @Override
                public void run() {
                    int full = track.getWidth();
                    if (full <= 0) {
                        return;
                    }
                    android.view.ViewGroup.LayoutParams lp = fill.getLayoutParams();
                    lp.width = Math.max(ratio > 0f ? 2 : 0, (int) (full * ratio));
                    fill.setLayoutParams(lp);
                }
            });
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    private static final String KEY_EXCLUDED_ACCOUNTS = "excluded_accounts";
    private static volatile java.util.Set<String> registeredSwitchNames = new java.util.HashSet<>();

    /**
     * Extracts normalized display names registered on TeraBox's "계정 바꾸기" screen
     * (excluding the trailing "계정 추가" / "Add account" row).
     */
    static java.util.Set<String> extractRegisteredSwitchNames(List<a.A> nodes) {
        java.util.Set<String> names = new java.util.HashSet<>();
        if (nodes == null) {
            return names;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) {
                continue;
            }
            if (!node.c.endsWith("/tv_name")) {
                continue;
            }
            String t = text(node).trim();
            if (t.isEmpty() || t.equals("계정 추가")
                    || t.equalsIgnoreCase("add account")) {
                continue;
            }
            names.add(t.toLowerCase(java.util.Locale.ROOT));
        }
        return names;
    }

    /**
     * Matches a Google picker display name (e.g. "수틀림(듀얼코어)") against TeraBox's
     * registered switch-account nicknames (e.g. "수틀림") using exact or substring match.
     */
    static boolean isRegisteredPickerName(String disp, java.util.Set<String> allowedNames) {
        if (allowedNames == null || allowedNames.isEmpty()
                || disp == null || disp.trim().isEmpty()) {
            return true;
        }
        String d = disp.toLowerCase(java.util.Locale.ROOT).trim();
        for (String reg : allowedNames) {
            if (reg == null || reg.isEmpty()) {
                continue;
            }
            if (d.equals(reg) || d.contains(reg) || reg.contains(d)) {
                return true;
            }
        }
        return false;
    }

    static boolean isAccountExcluded(Context context, String accountIdOrEmail) {
        if (context == null || accountIdOrEmail == null || accountIdOrEmail.isEmpty()) {
            return false;
        }
        try {
            String raw = a.g.s(context).getString(KEY_EXCLUDED_ACCOUNTS, "");
            if (raw == null || raw.isEmpty()) {
                return false;
            }
            String storedEmail = storedAccountEmail(context, accountIdOrEmail);
            String splitEmail = "";
            int colon = accountIdOrEmail.indexOf(':');
            if (colon > 0 && colon + 1 < accountIdOrEmail.length()) {
                splitEmail = accountIdOrEmail.substring(colon + 1);
            }
            for (String token : raw.split("\\|")) {
                if (token.isEmpty()) {
                    continue;
                }
                if (token.equalsIgnoreCase(accountIdOrEmail)
                        || (!storedEmail.isEmpty() && emailMatches(storedEmail, token))
                        || (!splitEmail.isEmpty() && emailMatches(splitEmail, token))
                        || (accountIdOrEmail.contains("@") && emailMatches(accountIdOrEmail, token))) {
                    return true;
                }
            }
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
        return false;
    }

    public static void excludeAccount(Context context, String accountId) {
        if (context == null || accountId == null || accountId.isEmpty()) {
            return;
        }
        try {
            SharedPreferences prefs = a.g.s(context);
            String raw = prefs.getString(KEY_EXCLUDED_ACCOUNTS, "");
            StringBuilder sb = new StringBuilder(raw == null || raw.isEmpty() ? "|" : raw);
            if (!sb.toString().contains("|" + accountId + "|")) {
                sb.append(accountId).append('|');
            }
            String email = storedAccountEmail(context, accountId);
            if (!email.isEmpty() && !sb.toString().contains("|" + email + "|")) {
                sb.append(email).append('|');
            }
            int colon = accountId.indexOf(':');
            if (colon > 0 && colon + 1 < accountId.length()) {
                String splitEmail = accountId.substring(colon + 1);
                if (!splitEmail.isEmpty() && !sb.toString().contains("|" + splitEmail + "|")) {
                    sb.append(splitEmail).append('|');
                }
            }
            prefs.edit().putString(KEY_EXCLUDED_ACCOUNTS, sb.toString()).apply();
            android.util.Log.i("TBHelper",
                    "event account_excluded {\"account\":\"" + accountId
                            + "\",\"email\":\"" + email + "\"}");
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static final int EXCLUDED_RESET_VIEW_ID = 0x7f0e9901;

    public static java.util.List<String> excludedAccountLabels(Context context) {
        java.util.ArrayList<String> out = new java.util.ArrayList<>();
        if (context == null) {
            return out;
        }
        try {
            String raw = a.g.s(context).getString(KEY_EXCLUDED_ACCOUNTS, "");
            if (raw == null || raw.isEmpty()) {
                return out;
            }
            java.util.LinkedHashSet<String> emails = new java.util.LinkedHashSet<>();
            java.util.LinkedHashSet<String> others = new java.util.LinkedHashSet<>();
            for (String token : raw.split("\\|")) {
                String t = token == null ? "" : token.trim();
                if (t.isEmpty()) continue;
                int colon = t.indexOf(':');
                if (colon > 0 && colon + 1 < t.length()) {
                    t = t.substring(colon + 1);
                }
                if (t.contains("@")) {
                    emails.add(t);
                } else {
                    others.add(t);
                }
            }
            if (!emails.isEmpty()) {
                out.addAll(emails);
            } else {
                out.addAll(others);
            }
        } catch (RuntimeException ignored) {
            // display only
        }
        return out;
    }

    public static void clearExcludedAccounts(Context context) {
        if (context == null) {
            return;
        }
        try {
            a.g.s(context).edit().remove(KEY_EXCLUDED_ACCOUNTS).apply();
            android.util.Log.i("TBHelper", "event excluded_accounts_cleared {}");
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    private static void bindExcludedAccountsResetRow(final MainActivity a) {
        android.view.View anchor = a.findViewByName("aliCheckin");
        if (anchor == null || !(anchor.getParent() instanceof android.view.ViewGroup)) {
            return;
        }
        android.view.ViewGroup parent = (android.view.ViewGroup) anchor.getParent();
        android.widget.Button btn = null;
        for (int i = 0; i < parent.getChildCount(); i++) {
            android.view.View child = parent.getChildAt(i);
            if (child instanceof android.widget.Button && child.getId() == EXCLUDED_RESET_VIEW_ID) {
                btn = (android.widget.Button) child;
                break;
            }
        }
        if (btn == null) {
            btn = new android.widget.Button(a);
            btn.setId(EXCLUDED_RESET_VIEW_ID);
            btn.setAllCaps(false);
            btn.setElevation(0);
            btn.setBackgroundTintList(null);
            btn.setGravity(android.view.Gravity.START | android.view.Gravity.CENTER_VERTICAL);
            btn.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, 14f);
            btn.setPadding(dp(a, 16), dp(a, 12), dp(a, 16), dp(a, 12));
            btn.setMinHeight(dp(a, 52));
            GlassSurface.apply(btn, "glassCard");
            btn.setTextColor(text(a));
            android.widget.LinearLayout.LayoutParams lp = new android.widget.LinearLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(a, 10);
            int idx = parent.indexOfChild(anchor);
            parent.addView(btn, idx >= 0 ? idx + 1 : parent.getChildCount(), lp);
        }
        final java.util.List<String> excluded = excludedAccountLabels(a);
        btn.setText(excluded.isEmpty()
                ? "제외 계정 초기화  ·  제외된 계정 없음"
                : "제외 계정 초기화  ·  " + excluded.size() + "개 제외됨");
        btn.setOnClickListener(new android.view.View.OnClickListener() {
            @Override
            public void onClick(android.view.View v) {
                java.util.List<String> cur = excludedAccountLabels(a);
                if (cur.isEmpty()) {
                    android.widget.Toast.makeText(a, "제외된 계정이 없습니다.",
                            android.widget.Toast.LENGTH_SHORT).show();
                    return;
                }
                clearExcludedAccounts(a);
                fillRing(a);
                fillPill(a);
                fillAccounts(a);
                bindExcludedAccountsResetRow(a);
                android.widget.Toast.makeText(a, "제외 계정이 초기화되었습니다.",
                        android.widget.Toast.LENGTH_SHORT).show();
            }
        });
    }

    private static void showAccountDetails(final MainActivity a, final String id) {
        int count = accountRounds(a,id);
        String gold = accountGold(a,id);
        String detail = (id.equals(rememberedAccount(a)) ? "현재 계정  ·  " : "")
                + (count >= DAILY_TARGET ? "오늘 보상 완료" : "오늘 " + (DAILY_TARGET-count) + "회 남음")
                + "\n\n오늘 적립    " + count + " / " + DAILY_TARGET + "회"
                + "\n달성률    " + (count*100/DAILY_TARGET) + "%"
                + "\n보유 Gold    " + (gold.isEmpty() ? "확인 전" : gold)
                + "\n다음 초기화    오전 1시";
        new android.app.AlertDialog.Builder(a)
                .setTitle(accountLabel(a,id)).setMessage(detail)
                .setNegativeButton("자동 전환 제외", new android.content.DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(android.content.DialogInterface d, int which) {
                        excludeAccount(a, id);
                        fillRing(a);
                        fillPill(a);
                        fillAccounts(a);
                    }
                })
                .setPositiveButton("닫기",null).show();
    }

    /**
     * Display sort priority for the home account list:
     * 0 = currently active account, 1 = completed today (200/200), 2 = pending.
     */
    private static int accountDisplayRank(Context ctx, String id, String current) {
        if (id != null && id.equals(current)) {
            return 0;
        }
        if (accountDoneToday(ctx, id) || accountRounds(ctx, id) >= DAILY_TARGET) {
            return 1;
        }
        return 2;
    }

    /** Heading above the account card, carrying today's combined total. */
    private static void fillAccountsHeading(MainActivity a, int done, int target) {
        android.widget.TextView h = textView(a, "accountsHeading");
        if (h == null) {
            return;
        }
        String base = "\uacc4\uc815\ubcc4 \uc9c4\ud589";
        h.setText(target > 0
                ? base + "  \u00b7  \uc624\ub298 \uc804\uccb4 " + done + " / " + target
                : base);
    }

    /**
     * Human-readable stand-in for an account id.
     *
     * The id is now just the total capacity ("8024GB"), which is already readable.
     * The slash handling stays for ids written by older builds, which appended a
     * bucketed used figure.
     */
    private static String shortName(String accountId) {
        int slash = accountId.indexOf('/');
        return slash > 0 ? accountId.substring(0, slash) : accountId;
    }

    /** Display name of the account chosen in the last picker tap, if any. */
    private static String pickedDisplayName = "";

    /**
     * Address chosen in the last picker tap.
     *
     * Used to start the next scan AFTER that row, so the rotation advances through
     * every signed-in account instead of always taking the first untried one.
     */
    private static String lastPickedEmail = "";

    /** Last plain label seen while scanning the picker; the row's display name. */
    private static String lastPickerLabel = "";

    /**
     * Stores display names for every account the picker lists whose address is already
     * tied to an account.
     *
     * Each row is a name followed by an address. The name alone cannot identify an
     * account - two of them read "Account Holder" - but the address can, through the mapping
     * learned when that account was last signed into. So a single look at the picker
     * names every account that has been used before, instead of only the one being
     * switched to.
     */
    private static void learnPickerNames(RewardAccessibilityService s, List<a.A> nodes) {
        if (nodes == null) {
            return;
        }
        String name = "";
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node).trim();
            if (label.isEmpty()) {
                continue;
            }
            if (label.contains("@") && !label.contains(" ")) {
                String id = accountOfEmail(s, label);
                if (!id.isEmpty() && !name.isEmpty()) {
                    rememberAccountName(s, id, name);
                }
                name = "";
            } else if (label.length() <= 30) {
                name = label;
            }
        }
    }

    private static final String KEY_NAME_PREFIX = "name_of_";

    /**
     * Remembers the display name Google's picker showed for an account.
     *
     * Names are not unique here - two accounts are both "Account Holder" - so they are no use for
     * deciding which account to switch to, and the storage id stays the identity. They
     * are much easier to read on the home screen than a capacity, so the name is kept
     * purely for display.
     */
    private static void rememberAccountName(Context context, String accountId, String name) {
        if (accountId == null || accountId.isEmpty() || name == null || name.trim().isEmpty()) {
            return;
        }
        try {
            a.g.s(context).edit()
                    .putString(KEY_NAME_PREFIX + accountId, name.trim())
                    .apply();
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    /**
     * Label for an account row.
     *
     * The address comes first: three of the four accounts on this device are all
     * called "Account Holder", so the display name cannot tell them apart and the row was
     * unreadable. The masked address stays unique per account where the name does
     * not. Order: email, then display name, then the capacity - so a row is never
     * blank, and an account whose address has not been read yet still shows
     * something recognisable instead of disappearing.
     */
    public static String accountLabel(Context context, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return "";
        }
        return accountLabel(storedAccountEmail(context, accountId),
                storedAccountName(context, accountId), shortName(accountId));
    }

    /**
     * Pure form of {@link #accountLabel}, so the row-text rule can be tested without a
     * device. First non-empty of address, display name, fallback.
     */
    static String accountLabel(String email, String name, String fallback) {
        if (email != null && !email.trim().isEmpty()) {
            return email.trim();
        }
        if (name != null && !name.trim().isEmpty()) {
            return name.trim();
        }
        return fallback == null ? "" : fallback;
    }

    private static String storedAccountName(Context context, String accountId) {
        try {
            String name = a.g.s(context).getString(KEY_NAME_PREFIX + accountId, "");
            return name == null ? "" : name;
        } catch (RuntimeException e) {
            return "";
        }
    }

    /** Masked email saved from TeraBox's personal-info screen, or "". */
    /**
     * Backfills the storage/address pairing from data older builds already hold.
     *
     * Before 0.9.87 an account's address was only ever stored as
     * "email_of_&lt;id&gt;". The pairing used to survive a capacity change
     * ("email_at_&lt;storage&gt;" and "storage_of_&lt;email&gt;") is new, so without this the
     * first run after the upgrade would report {@code canonical:false} for accounts
     * that are in fact fully known, and a capacity change right after the upgrade
     * would still split the account. One pass, once per process.
     */
    private static void backfillAccountPairings(Context context) {
        if (context == null || pairingsBackfilled) {
            return;
        }
        pairingsBackfilled = true;
        try {
            SharedPreferences p = a.g.s(context);
            if (p.getBoolean("pairings_backfilled", false)) {
                android.util.Log.i("TBHelper",
                        "event account_pairings_backfilled {\"count\":0,\"reason\":\"already_done\"}");
                return;
            }
            SharedPreferences.Editor e = p.edit();
            java.util.Map<String, ?> all = p.getAll();
            int moved = 0;
            for (java.util.Map.Entry<String, ?> entry : all.entrySet()) {
                String key = entry.getKey();
                if (key == null || !key.startsWith("email_of_")) {
                    continue;
                }
                Object value = entry.getValue();
                if (!(value instanceof String)) {
                    continue;
                }
                String email = ((String) value).trim();
                String storage = key.substring("email_of_".length());
                if (email.isEmpty() || storage.isEmpty()) {
                    continue;
                }
                // Write only when absent, so a pairing observed live always wins over
                // a value inferred from an older build's bookkeeping.
                if (p.getString("email_at_" + storage, "").isEmpty()) {
                    e.putString("email_at_" + storage, email);
                }
                if (p.getString("storage_of_" + email, "").isEmpty()) {
                    e.putString("storage_of_" + email, storage);
                }
                moved++;
            }
            e.putBoolean("pairings_backfilled", true).apply();
            if (moved > 0) {
                android.util.Log.i("TBHelper",
                        "event account_pairings_backfilled {\"count\":" + moved + "}");
            }
        } catch (RuntimeException ignored) {
            // bookkeeping only
        }
    }

    /** One pass per process; the stored flag makes it once per install thereafter. */
    private static boolean pairingsBackfilled = false;

    private static String storedAccountEmail(Context context, String accountId) {
        try {
            SharedPreferences p = a.g.s(context);
            String email = p.getString("email_of_" + accountId, "");
            if ((email == null || email.isEmpty()) && accountId.indexOf(':') > 0) {
                String tail = accountId.substring(accountId.indexOf(':') + 1);
                if (tail.indexOf('@') > 0) {
                    email = tail;
                }
            }
            if (email != null && !email.trim().isEmpty()) {
                return email.trim();
            }
            // Older builds only wrote email_of_ for the key in force at the time, so a
            // row whose id has since been relinked can be missing it. The pairing
            // table written by rememberEmailAtStorage covers that case.
            email = p.getString("email_at_" + accountId, "");
            return email == null ? "" : email.trim();
        } catch (RuntimeException e) {
            return "";
        }
    }

    /**
     * Reads the signed-in account's display name from TeraBox's side menu, once ever.
     *
     * Waiting for a switch to learn it was too slow: the account running at the start of
     * a day is only named when it is later switched into, so the home screen showed a
     * capacity for it all day. The name sits at the top of the side menu, directly above
     * the switch-account row, so opening the drawer for a moment is enough.
     *
     * Runs only when the name is still unknown, so it costs a few seconds once per
     * account and nothing afterwards. Called at the start of a run, on the home screen,
     * with no ad in play.
     */
    private static void ensureAccountName(RewardAccessibilityService s, String accountId) {
        if (accountId == null || accountId.isEmpty()) {
            return;
        }
        boolean needName = storedAccountName(s, accountId).isEmpty();
        boolean needEmail = storedAccountEmail(s, accountId).isEmpty();
        if (!needName && !needEmail) {
            return;
        }
        try {
            if (!tapUntil(s, "iv_avatar", "switch_account", 3)) {
                android.util.Log.i("TBHelper", "event account_identity_skipped {\"account\":\""
                        + accountId + "\",\"reason\":\"switch_account_row_not_reached\","
                        + "\"needName\":" + needName + ",\"needEmail\":" + needEmail + "}");
                return;
            }
            Thread.sleep(800L);
            if (needName) {
                String name = nameAboveSwitchAccount(s);
                if (!name.isEmpty()) {
                    rememberAccountName(s, accountId, name);
                    android.util.Log.i("TBHelper", "event account_name_read {\"account\":\""
                            + accountId + "\",\"name\":\"" + name + "\"}");
                } else {
                    android.util.Log.i("TBHelper", "event account_name_not_found {\"account\":\""
                            + accountId + "\"}");
                }
            }
            if (needEmail) {
                readAndRememberEmail(s, accountId);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (RuntimeException ignored) {
            // display only
        } finally {
            // Always leave the drawer closed: the benefits entry is looked for on the
            // home screen, and a clean relaunch is the sure way back to it.
            launchHostCleanTask(s);
            try {
                Thread.sleep(2000L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }
    }

    /**
     * Reads the masked email from TeraBox's personal-info page and stores it as the
     * account's stable key. The storage total can change at any time; the email
     * cannot. If the same email was previously tied to a different storage id, the
     * old id's counters and ledger are merged into the current one.
     */
    private static void readAndRememberEmail(RewardAccessibilityService s, String accountId)
            throws InterruptedException {
        if (!tapResource(s, "nickname")) {
            android.util.Log.i("TBHelper", "event account_email_not_found {\"account\":\""
                    + accountId + "\",\"reason\":\"nickname_not_tapped\"}");
            return;
        }
        if (!awaitResource(s, "tv_email", 10000L)) {
            android.util.Log.i("TBHelper", "event account_email_not_found {\"account\":\""
                    + accountId + "\",\"reason\":\"email_not_visible\"}");
            return;
        }
        String email = accountEmailFromNodes(s.F());
        if (email.isEmpty()) {
            android.util.Log.i("TBHelper", "event account_email_not_found {\"account\":\""
                    + accountId + "\",\"reason\":\"email_empty\"}");
            return;
        }
        String old = accountOfEmail(s, email);
        if (!old.isEmpty() && !old.equals(accountId)) {
            migrateAccount(s, old, accountId);
        }
        a.g.s(s).edit()
                .putString("acct_of_" + email, accountId)
                .putString("email_of_" + accountId, email)
                // Also keep the address TeraBox displayed. It is masked
                // ("acco***tB@example.com") while Google's picker shows the full
                // address, and the switch needs both shapes to recognise that a
                // picker row is the account already in use (2026-11-28 misfire).
                .putString("email_shown_" + accountId, email)
                .apply();
        // While the storage line is still readable, pin which capacity this address
        // showed up with. The next run resolves the account key from this without
        // needing the personal-info page again.
        rememberEmailAtStorage(s, accountId, email);
        // Do NOT adopt the email as the primary key. It arrives masked
        // ("acco***tC@example.com"), and masking is lossy: two addresses that differ
        // only inside the hidden run collapse to the same string, which would merge
        // two accounts - exactly the failure this work is meant to remove. The masked
        // address is still valuable as a tie-breaker for a capacity that has been
        // seen with it, which is what email_at_<storage> records, but the identity
        // stays the storage total plus that pairing.
        android.util.Log.i("TBHelper", "event account_email_read {\"account\":\""
                + accountId + "\",\"email\":\"" + email + "\",\"migratedFrom\":\""
                + (old.isEmpty() || old.equals(accountId) ? "" : old) + "\"}");
    }

    /**
     * Masked address from TeraBox's personal-info page, e.g. "acco***tC@example.com".
     * The text node is the only place TeraBox exposes an email; it is stable even
     * when the storage total changes.
     */
    private static String accountEmailFromNodes(List<a.A> nodes) {
        if (nodes == null) {
            return "";
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String label = text(node);
            if (node.c != null && node.c.endsWith("/tv_email") && !label.isEmpty()) {
                return label.trim();
            }
            if (label.indexOf('@') > 0 && label.indexOf(' ') < 0
                    && label.indexOf('*') >= 0) {
                return label.trim();
            }
        }
        return "";
    }

    /**
     * The display name in the open side menu.
     *
     * Anchored on the switch-account row rather than guessed by position: the name is the
     * nearest short label above it. The storage line, the row's own caption and the
     * other menu entries are excluded, so a miss returns nothing rather than a wrong
     * name.
     */
    private static String nameAboveSwitchAccount(RewardAccessibilityService s) {
        List<a.A> nodes = s.F();
        a.A anchor = null;
        if (nodes == null) {
            return "";
        }
        for (a.A node : nodes) {
            if (node != null && node.c != null && node.c.endsWith("/switch_account")) {
                anchor = node;
                break;
            }
        }
        if (anchor == null) {
            return "";
        }
        int anchorY = anchor.b();
        String best = "";
        int bestY = -1;
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            int y = node.b();
            // Just above the anchor, not the whole screen above it.
            if (y <= 0 || y >= anchorY || anchorY - y > 220) {
                continue;
            }
            String label = text(node).trim();
            if (label.isEmpty() || label.length() > 20 || label.indexOf('/') >= 0) {
                continue;
            }
            if (isSideMenuChrome(label)) {
                continue;
            }
            if (y > bestY) {
                bestY = y;
                best = label;
            }
        }
        return best;
    }

    /** Side-menu labels that are part of the UI rather than an account name. */
    private static boolean isSideMenuChrome(String label) {
        String[] chrome = {
            "\uacc4\uc815 \ubc14\uafb8\uae30", "\uc800\uc7a5 \uacf5\uac04 \uad00\ub9ac",
            "TeraBox", "Premium", "\uc0c1\uc704 \uacc4\uc815", "switch account"
        };
        for (String c : chrome) {
            if (label.equalsIgnoreCase(c) || label.contains(c)) {
                return true;
            }
        }
        // "7684GB/8024GB", "1TB 저장공간 평생 무료" and similar size text.
        return STORAGE.matcher(label).find() || label.matches(".*\\d+\\s*(MB|GB|TB).*");
    }

    private static android.widget.TextView textView(MainActivity a, String name) {
        android.view.View v = a.findViewByName(name);
        return (v instanceof android.widget.TextView) ? (android.widget.TextView) v : null;
    }

    private static void show(android.widget.TextView t, String s, int colour) {
        if (t == null) {
            return;
        }
        if (s == null || s.isEmpty()) {
            t.setVisibility(android.view.View.GONE);
            return;
        }
        t.setText(s);
        t.setTextColor(colour);
        t.setVisibility(android.view.View.VISIBLE);
    }

    private static void hide(android.widget.TextView t) {
        if (t != null) {
            t.setVisibility(android.view.View.GONE);
        }
    }

    private static String pref(Context c, String key, String def) {
        try {
            return a.g.s(c).getString(key, def);
        } catch (RuntimeException e) {
            return def;
        }
    }

    /** Round number from the newest event that carries one. */
    private static int lastRound(Context c) {
        return eventSnapshot(c).round;
    }

    /**
     * Shows the fixed watch button on the home tab only.
     *
     * @param index 0 home, 1 history, 2 settings
     */
    public static void styleNavigation(MainActivity a, int index) {
        String[] tabs = {"navHome", "navHistory", "navSettings"};
        for (int i = 0; i < tabs.length; i++) {
            android.widget.TextView tab = textView(a, tabs[i]);
            if (tab == null) continue;
            if (i == 0) tab.setVisibility(index == 0 ? android.view.View.GONE : android.view.View.VISIBLE);
            tab.setSelected(i == index);
            boolean active = i != 0 && i == index;
            GlassSurface.apply(tab, active ? "glassDark" : "glassCard");
            tab.setTextColor(active ? android.graphics.Color.WHITE : i == 0 ? text(a) : dim(a));
            android.graphics.drawable.Drawable icon = tab.getCompoundDrawables()[1];
            if (icon != null) icon.mutate().setTint(active ? android.graphics.Color.WHITE : text(a));
            tab.setTypeface(android.graphics.Typeface.DEFAULT, i == 0 || i == index
                    ? android.graphics.Typeface.BOLD : android.graphics.Typeface.NORMAL);
        }
    }

    private static android.widget.TextView promptText(MainActivity a, String label, int size, boolean bold) {
        android.widget.TextView t = new android.widget.TextView(a);
        t.setText(label);
        t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, size);
        t.setTextColor(bold ? text(a) : dim(a));
        t.setGravity(android.view.Gravity.CENTER);
        if (bold) t.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        return t;
    }

    static long roundInterval(long earlier, long later, int first, int second) {
        long ms = later - earlier;
        return earlier > 0 && first > 0 && second == first + 1 && ms >= 5000 && ms <= 300000 ? ms : 0;
    }

    static int estimateMinutes(int rounds, long totalMs, int samples) {
        // Fallback from the 2026-12-12 timed sample: 23 rewards in 1,264 seconds.
        double perRound = samples >= 3 ? (double) totalMs / samples : 1264000.0 / 23;
        return Math.max(1, (int) Math.round(rounds * perRound / 60000));
    }

    private static int viewingMinutes(MainActivity activity, int rounds) {
        int samples = 0, nextRound = 0;
        long total = 0, nextTime = 0;
        try {
            org.json.JSONArray events = new org.json.JSONArray(pref(activity, "events", "[]"));
            for (int i = events.length() - 1; i >= 0 && samples < 30; i--) {
                org.json.JSONObject event = events.optJSONObject(i);
                if (event == null) continue;
                String type = event.optString("type", "");
                if (type.startsWith("run_") || "round_failed".equals(type) || "account_handover".equals(type)) {
                    nextRound = 0;
                    continue;
                }
                if (!"round_complete".equals(type)) continue;
                org.json.JSONObject detail = event.optJSONObject("details");
                int round = detail == null ? 0 : detail.optInt("round", 0);
                long at = event.optLong("timestampMs", 0);
                long delta = roundInterval(at, nextTime, round, nextRound);
                if (delta > 0) {
                    total += delta;
                    samples++;
                }
                nextTime = at;
                nextRound = round;
            }
        } catch (org.json.JSONException ignored) {
            // An empty or damaged event history uses the measured baseline.
        }
        return estimateMinutes(rounds, total, samples);
    }

    public static void showStartPrompt(final MainActivity a, int rounds,
            final android.content.DialogInterface.OnClickListener action) {
        boolean setup = rounds == 0;
        final android.app.Dialog dialog = new android.app.Dialog(a);
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        android.widget.LinearLayout card = new android.widget.LinearLayout(a);
        card.setOrientation(android.widget.LinearLayout.VERTICAL);
        int pad = dp(a,20);
        card.setPadding(pad,dp(a,28),pad,pad);
        android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.TL_BR,
            new int[]{0xffe1ecff,0xfff5f3f2,0xfff8e6ee});
        bg.setCornerRadius(dp(a,30));
        bg.setStroke(dp(a,1),0xbaffffff);
        card.setBackground(bg);
        card.addView(promptText(a,setup ? "접근성 설정이 필요해요" : "광고 시청을 시작할까요?",20,true));
        if (!setup) {
            int count = rounds;
            if (!isMultiAccountEnabled(a)) {
                int remaining = DAILY_TARGET - accountRounds(a, rememberedAccount(a));
                count = Math.max(0, Math.min(rounds, remaining));
            }
            int minutes = viewingMinutes(a, count);
            String duration = (minutes >= 60 ? minutes / 60 + "시간" : "")
                    + (minutes % 60 == 0 ? "" : (minutes >= 60 ? " " : "") + minutes % 60 + "분");
            android.widget.TextView info = promptText(a,count == 0 ? "\uc624\ub298 \ubaa9\ud45c \uc644\ub8cc" : count + "회 기준  ·  약 " + duration,17,true);
            info.setPadding(0,dp(a,16),0,0);
            card.addView(info);
        }
        android.widget.TextView note = promptText(a,setup ? "접근성에서 테라쫀쿠를 켜 주세요." :
                "알림에서 언제든 중지할 수 있어요.",14,false);
        note.setPadding(0,dp(a,8),0,dp(a,22));
        card.addView(note);
        android.widget.LinearLayout row = new android.widget.LinearLayout(a);
        android.widget.Button cancel = new android.widget.Button(a);
        android.widget.Button ok = new android.widget.Button(a);
        cancel.setText("취소");
        ok.setText(setup ? "설정 열기" : "시작");
        for (android.widget.Button b : new android.widget.Button[]{cancel,ok}) {
            b.setStateListAnimator(null);
            b.setElevation(0);
            b.setBackgroundTintList(null);
            GlassSurface.apply(b,b == ok ? "glassDark" : "glassCard");
            b.setTextColor(b == ok ? 0xffffffff : text(a));
            b.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, 16);
            b.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            b.setPadding(0,0,0,0);
            b.setMinHeight(dp(a,54));
            android.widget.LinearLayout.LayoutParams lp = new android.widget.LinearLayout.LayoutParams(0,-2,1);
            if (b == ok) lp.setMarginStart(dp(a,8));
            row.addView(b,lp);
        }
        cancel.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) { dialog.cancel(); }
        });
        ok.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) {
                dialog.dismiss();
                action.onClick(dialog,android.content.DialogInterface.BUTTON_POSITIVE);
            }
        });
        card.addView(row);
        android.widget.ScrollView scroll = new android.widget.ScrollView(a);
        scroll.addView(card);
        dialog.setContentView(scroll);
        dialog.setCanceledOnTouchOutside(true);
        android.view.Window w = dialog.getWindow();
        w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
        w.setDimAmount(.32f);
        w.setLayout(Math.min(dp(a,380),a.getResources().getDisplayMetrics().widthPixels-dp(a,40)),-2);
        dialog.show();
    }

    /**
     * Shows a confirmation dialog when the user returns to the app via the
     * "일시정지" button on the ad monitoring bar.
     */
    private static void maybeShowOverlayStopPrompt(final MainActivity a) {
        if (!pendingOverlayStopPrompt) {
            return;
        }
        pendingOverlayStopPrompt = false;
        RewardAccessibilityService pausedSvc = pausedOverlayService;
        if (a.isFinishing()
                || (android.os.Build.VERSION.SDK_INT >= 17 && a.isDestroyed())
                || (pausedSvc != null && stopped(pausedSvc))) {
            overlayPauseActive = false;
            return;
        }
        try {
            if (overlayStopDialog != null && overlayStopDialog.isShowing()) {
                return;
            }
        } catch (RuntimeException ignored) {
            overlayStopDialog = null;
        }
        final android.app.Dialog dialog = new android.app.Dialog(a);
        overlayStopDialog = dialog;
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        android.widget.LinearLayout card = new android.widget.LinearLayout(a);
        card.setOrientation(android.widget.LinearLayout.VERTICAL);
        int pad = dp(a, 20);
        card.setPadding(pad, dp(a, 28), pad, pad);
        android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable(
                android.graphics.drawable.GradientDrawable.Orientation.TL_BR,
                new int[]{0xffe1ecff, 0xfff5f3f2, 0xfff8e6ee});
        bg.setCornerRadius(dp(a, 30));
        bg.setStroke(dp(a, 1), 0xbaffffff);
        card.setBackground(bg);
        card.addView(promptText(a, "시청을 중지할까요?", 20, true));
        android.widget.TextView note = promptText(a,
                "확인을 누르면 자동 시청을 중지합니다.\n취소를 누르면 광고 화면으로 돌아갑니다.", 14, false);
        note.setPadding(0, dp(a, 12), 0, dp(a, 22));
        card.addView(note);
        android.widget.LinearLayout row = new android.widget.LinearLayout(a);
        android.widget.Button cancel = new android.widget.Button(a);
        android.widget.Button ok = new android.widget.Button(a);
        cancel.setText("취소");
        ok.setText("확인");
        for (android.widget.Button b : new android.widget.Button[]{cancel, ok}) {
            b.setStateListAnimator(null);
            b.setElevation(0);
            b.setBackgroundTintList(null);
            GlassSurface.apply(b, b == ok ? "glassDark" : "glassCard");
            b.setTextColor(b == ok ? 0xffffffff : text(a));
            b.setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, 16);
            b.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            b.setPadding(0, 0, 0, 0);
            b.setMinHeight(dp(a, 54));
            android.widget.LinearLayout.LayoutParams lp =
                    new android.widget.LinearLayout.LayoutParams(0, -2, 1);
            if (b == ok) lp.setMarginStart(dp(a, 8));
            row.addView(b, lp);
        }
        final Runnable resumeHost = new Runnable() {
            @Override
            public void run() {
                try {
                    // Move our own task back instead of sending a LAUNCHER intent
                    // to TeraBox, which can reset/interrupt the active ad activity
                    // and leave TeraBox stuck on a "Loading" dialog.
                    boolean moved = a.moveTaskToBack(true);
                    if (!moved) {
                        Intent host = a.getPackageManager().getLaunchIntentForPackage("com.dubox.drive");
                        if (host != null) {
                            host.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                                    | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
                            a.startActivity(host);
                        }
                    }
                    final RewardAccessibilityService svc = pausedOverlayService;
                    final String fam = pausedOverlayFamily;
                    final String typ = pausedOverlayType;
                    if (svc != null && fam != null && !fam.isEmpty()) {
                        new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                                new Runnable() {
                                    @Override
                                    public void run() {
                                        if (!overlayPauseActive && !stopped(svc)
                                                && adLabelScreenOn(svc, fam)) {
                                            showAdFamilyLabel(svc, fam, typ);
                                        }
                                    }
                                }, 500L);
                    }
                } catch (RuntimeException ignored) {
                    // Best effort return to TeraBox.
                }
            }
        };
        cancel.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) {
                overlayStopDialog = null;
                overlayPauseResumeUntil = android.os.SystemClock.uptimeMillis() + 2000L;
                overlayPauseActive = false;
                dialog.dismiss();
                android.util.Log.i("TBHelper", "event ad_overlay_pause_cancelled {}");
                resumeHost.run();
            }
        });
        dialog.setOnCancelListener(new android.content.DialogInterface.OnCancelListener() {
            @Override
            public void onCancel(android.content.DialogInterface d) {
                overlayStopDialog = null;
                overlayPauseResumeUntil = android.os.SystemClock.uptimeMillis() + 2000L;
                overlayPauseActive = false;
                android.util.Log.i("TBHelper", "event ad_overlay_pause_cancelled {}");
                resumeHost.run();
            }
        });
        dialog.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(android.content.DialogInterface d) {
                if (overlayStopDialog == d) {
                    overlayStopDialog = null;
                }
                overlayPauseActive = false;
            }
        });
        ok.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) {
                overlayStopDialog = null;
                overlayPauseActive = false;
                overlayPauseResumeUntil = 0L;
                pausedOverlayService = null;
                pausedOverlayFamily = "";
                pausedOverlayType = "";
                dialog.dismiss();
                hideAdFamilyLabel();
                android.util.Log.i("TBHelper", "event ad_overlay_pause_confirmed {}");
                try {
                    interruptPreparation();
                    RewardAccessibilityService.z(a);
                    clearRunRequestedPrefs(a);
                    killHostInBackground(a);
                } catch (RuntimeException ignored) {
                    // Fallback ignored.
                }
                a.updateRunButton();
                updateHome(a);
                new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                        new Runnable() {
                            @Override
                            public void run() {
                                hideAdFamilyLabel();
                                if (!a.isFinishing()) {
                                    a.updateRunButton();
                                    updateHome(a);
                                }
                            }
                        }, 350L);
            }
        });
        card.addView(row);
        android.widget.ScrollView scroll = new android.widget.ScrollView(a);
        scroll.addView(card);
        dialog.setContentView(scroll);
        dialog.setCanceledOnTouchOutside(true);
        android.view.Window w = dialog.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
            w.setDimAmount(.32f);
            w.setLayout(Math.min(dp(a, 380),
                    a.getResources().getDisplayMetrics().widthPixels - dp(a, 40)), -2);
        }
        dialog.show();
    }

    private static void clearRunRequestedPrefs(Context ctx) {
        SharedPreferences p = a.g.s(ctx);
        if (p != null) {
            p.edit().putBoolean("run_requested", false)
                    .putInt("active_run_remaining", 0)
                    .apply();
        }
    }

    private static void killHostInBackground(Context ctx) {
        try {
            android.app.ActivityManager am =
                    (android.app.ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                am.killBackgroundProcesses("com.dubox.drive");
                android.util.Log.i("TBHelper", "event host_background_killed {}");
            }
        } catch (RuntimeException ignored) {
            // Best effort.
        }
    }

    public static void styleRunButton(MainActivity a, android.widget.TextView button) {
        android.widget.ImageView icon = (android.widget.ImageView) a.findViewByName("runIcon");
        boolean running = button.getText().toString().contains("중지");
        button.setBackgroundTintList(null);
        GlassSurface.apply(button, "glassDark");
        fillPill(a);
        button.setContentDescription(button.getText());
        button.setTextColor(0);
        icon.setImageResource(a.getResources().getIdentifier(
                running ? "stop" : "play","drawable",a.getPackageName()));
    }

    public static void updateCtaBar(Object activity, int index) {
        if (!(activity instanceof MainActivity)) {
            return;
        }
        MainActivity a = (MainActivity) activity;
        try {
            android.view.View bar = a.findViewByName("ctaBar");
            if (bar != null) {
                bar.setVisibility(index == 0
                        ? android.view.View.VISIBLE
                        : android.view.View.GONE);
            }
        } catch (RuntimeException ignored) {
            // display only
        }
    }

    /** Clears the retry counter; call when a scheduled run earns a reward. */
    public static void clearRetries(Context context) {
        try {
            SharedPreferences p = a.g.s(context);
            if (p != null) {
                p.edit().putInt(PREF_RETRY_COUNT, 0).apply();
            }
        } catch (RuntimeException ignored) {
            // nothing to clear
        }
    }

    /**
     * Schedules one more attempt an hour from now when a scheduled run ended
     * without any completed round (for example the daily reset had not happened
     * yet). Capped so a broken state cannot retry forever.
     *
     * @return true when a retry alarm was set
     */
    public static boolean scheduleRetry(Context context, int completedRounds) {
        if (context == null || completedRounds > 0) {
            clearRetries(context);
            return false;
        }
        try {
            SharedPreferences p = a.g.s(context);
            if (p == null || !p.getBoolean("schedule_enabled", false)) {
                return false;
            }
            // An hour later will not help if no account has anything left today: the
            // retry only relaunches TeraBox, reads an empty counter and stops. Three of
            // these fired on 09-30 for nothing.
            if (allAccountsSpentToday(context)) {
                android.util.Log.i("TBHelper", "event schedule_retry_skipped_all_spent {}");
                return false;
            }
            int used = today().equals(p.getString(PREF_RETRY_DAY, ""))
                    ? p.getInt(PREF_RETRY_COUNT, 0) : 0;
            if (used >= MAX_RETRIES) {
                return false;
            }
            AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
            PendingIntent pi = a.g.q(context, 0);
            if (am == null || pi == null) {
                return false;
            }
            long at = System.currentTimeMillis() + RETRY_DELAY_MS;
            setAlarm(am, at, pi);
            p.edit().putString(PREF_RETRY_DAY, today())
                    .putInt(PREF_RETRY_COUNT, used + 1).apply();
            return true;
        } catch (RuntimeException e) {
            return false;
        }
    }

    /**
     * Sets an alarm at {@code at}, using an exact alarm when the system allows
     * it so a scheduled run is not delayed by up to an hour.
     */
    public static void setAlarm(AlarmManager am, long at, PendingIntent pi) {
        if (am == null || pi == null) {
            return;
        }
        try {
            if (Build.VERSION.SDK_INT >= 31 && am.canScheduleExactAlarms()) {
                am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
                return;
            }
        } catch (RuntimeException ignored) {
            // exact alarm not permitted right now; fall through to inexact
        }
        am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
    }
}
