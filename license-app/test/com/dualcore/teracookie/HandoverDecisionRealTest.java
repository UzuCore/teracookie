package com.dualcore.teracookie;

/**
 * Exercises the real Automation.shouldSwitchAccountOnEnd against the recorded
 * production cases, so a divergence between the mirrored rule tests and the
 * implementation fails here.
 *
 * 2026-12-04 (0.9.246/0.9.247): three entry failures abandoned a LIVE account.
 * 2026-12-08 (0.9.325): the follow-up rule refused every handover forever.
 * 2026-12-09 user rule: "진행 시도를 3번해보고 안되면 진행불가하고 다음 계정으로
 * 로그인해서 진행해" - three benefit-entry ATTEMPTS, then move to the next account.
 */
public final class HandoverDecisionRealTest {
    private static int checks;

    private static void check(String name, boolean actual, boolean expected) {
        checks++;
        if (actual != expected) throw new AssertionError(name);
    }

    public static void main(String[] args) {
        check("stopped worker", Automation.suppressFollowup(6, 7, -1, false), true);
        check("stop then restart then stop", Automation.suppressFollowup(8, 9, -1, false), true);
        check("stop boundary", Automation.suppressFollowup(9, 9, -1, false), true);
        check("interrupted wait", Automation.suppressFollowup(10, 9, -1, true), true);
        check("unreadable window", Automation.suppressFollowup(10, 9, 10, false), true);
        check("new run", Automation.suppressFollowup(11, 9, 10, false), false);
        check("account balance", "78,487".equals(Automation.displayGold("78487", 12)), true);
        check("account history", "1,234".equals(Automation.displayGold("", 1234)), true);
        check("unknown balance", Automation.displayGold("", 0).isEmpty(), true);
        check("zero balance", "0".equals(Automation.displayGold("0", 1234)), true);
        check("timed baseline", Automation.estimateMinutes(300, 0, 0) == 275, true);
        check("recent mean", Automation.estimateMinutes(300, 135000, 3) == 225, true);
        check("single round", Automation.estimateMinutes(1, 60000, 3) == 1, true);
        check("consecutive", Automation.roundInterval(1000, 57000, 1, 2) == 56000, true);
        check("restart", Automation.roundInterval(1000, 57000, 3, 1) == 0, true);
        check("long break", Automation.roundInterval(1000, 700000, 1, 2) == 0, true);
        check("full roster", Automation.completeRoster(true, 4, 4, new int[]{200,200,200,200}), true);
        check("incomplete", Automation.completeRoster(true, 2, 2, new int[]{200,199}), false);
        check("unseen", Automation.completeRoster(true, 2, 2, new int[]{200,0}), false);
        check("duplicate", Automation.completeRoster(true, 2, 1, new int[]{200,200}), false);
        check("missing", Automation.completeRoster(true, 2, 2, new int[]{200}), false);
        check("empty", Automation.completeRoster(true, 0, 0, new int[]{}), false);
        check("reset", Automation.completeRoster(false, 1, 1, new int[]{200}), false);
        // Three consecutive entry failures (e.g. benefits page withheld) move
        // on to the next account instead of stranding the run on an unenterable account.
        check("three entry attempts switch on withheld benefits",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 3, 3), true);
        check("three entry attempts switch even with one round failure",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 1, 3), true);
        check("more than the limit switches on withheld benefits",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 3, 36), true);

        // A single transient page failure must not abandon a live account.
        check("two entry attempts stay",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 2, 2), false);

        // Watched ads that paid nothing must be retried on the same account; they
        // are reward failures, not ad-entry failures (user correction 2026-12-11:
        // "3회연속보상이 아니라 광고진입으로").
        check("three reward failures stay on the account",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 3, 0), false);
        check("two failures never switch",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 2, 0), false);

        // A provably spent account still switches on the first call.
        check("daily done switches",
                Automation.shouldSwitchAccountOnEnd(
                        "daily_reward_done", true, 0, 5, false, 0, 0), true);
        check("claimed tiers switches",
                Automation.shouldSwitchAccountOnEnd(
                        "claimed_tiers", true, 0, 5, false, 0, 0), true);
        check("zero progress switches",
                Automation.shouldSwitchAccountOnEnd(
                        "zero_progress", true, 0, 5, false, 0, 0), true);

        // Existing guards must be untouched.
        check("multi-account off never switches",
                Automation.shouldSwitchAccountOnEnd(
                        "daily_reward_done", false, 0, 5, false, 0, 0), false);
        check("cycle cap respected",
                Automation.shouldSwitchAccountOnEnd(
                        "daily_reward_done", true, 5, 5, false, 0, 0), false);
        check("all spent respected",
                Automation.shouldSwitchAccountOnEnd(
                        "daily_reward_done", true, 0, 5, true, 0, 0), false);

        // Binary compatibility: the six-argument form existing smali callers use.
        // Without an entry-failure count it can no longer justify a not_spent
        // handover, so a reward-only streak stays on the account.
        check("six-argument overload stays on reward-only failures",
                Automation.shouldSwitchAccountOnEnd(
                        "not_spent", true, 0, 5, false, 3), false);

        // Counter lifecycle: only a round that never entered an ad counts.
        Automation.resetBenefitEntryFailures();
        Automation.resetAdsThisRound();
        check("reset clears the counter",
                Automation.benefitEntryFailures() == 0, true);
        Automation.noteBenefitEntryFailure();
        Automation.noteBenefitEntryFailure();
        check("two entry failures counted",
                Automation.benefitEntryFailures() == 2, true);
        Automation.noteAdStarting();
        check("an ad entry clears the streak",
                Automation.benefitEntryFailures() == 0, true);
        Automation.noteBenefitEntryFailure();
        check("a watched ad is not an entry failure",
                Automation.benefitEntryFailures() == 0, true);
        Automation.resetAdsThisRound();
        Automation.noteBenefitEntryFailure();
        check("the next no-ad round starts a new streak",
                Automation.benefitEntryFailures() == 1, true);

        System.out.println("HANDOVER_DECISION_OK checks=" + checks);
    }
}
