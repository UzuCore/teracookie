package com.gajae.teraboxhelper;

/**
 * Pure advertisement timing decisions, separate from accessibility, accounts,
 * recovery and persistent state. Existing Automation methods delegate here so
 * compiled smali call sites keep their binary signatures unchanged.
 *
 * All durations below are safety gates from the last validated release.
 * They must not be shortened as a side effect of performance optimization.
 */
final class AdTimingPolicy {
    static final long FAILED_LOAD_MS = 5000L;
    // 2s was too short. Measured live on 2026-12-04 12:05:21-12:05:27 while
    // watching the screen directly (not from an old log):
    //
    //   12:05:21.064 ad_started
    //   12:05:23.932 ad_returned_naturally watchedMs=2848   <- declared "returned"
    //   12:05:25.140 watch_button_unavailable
    //   12:05:27.506 benefit_dialog_unavailable x3 -> run aborted
    //
    // The AppLovin playable was still fullscreen at 12:06:32-12:08:12 (100s of
    // sampling, foreground = AppLovinFullscreenActivity, only `Install` and the
    // `playable`/`video-container` views present, no close control at all). So the
    // tree went empty for a moment during the playable's own load and the watcher
    // read that as "the ad ended". 2.8s is far below any paying creative (the
    // fastest credited close observed is ~40s), and the load-failure blip it was
    // meant to exclude is under 1s.
    //
    // Raising the floor to 6s keeps every real return (the caller keeps watching,
    // so a genuine early end still resolves) while no longer mistaking a loading
    // hiccup for the end of the ad.
    static final long MIN_TRUE_RETURN_MS = 6000L;
    // Measured on 2026-11-24 over a 50-round Samsung run (0.9.217): taps that
    // landed at 44.0-44.3s were credited 7/9 (77.8%), while every tap from
    // 45.0s onward was credited 41/41 (100%). 44s therefore sits just BELOW the
    // point where the reward is reliably granted, not above it. The extra
    // second costs one second per ad and removes a ~22% loss band.
    //
    // NOT final. The combined 45s+ band across three runs is 84/88 (95.5%), and
    // the four losses had no common gate-related cause. A deliberate A/B against
    // a lower gate has not been run, so this value is the best current estimate,
    // not a proven optimum.
    //
    // For the A/B build only: change this single constant to 30000, rebuild, and
    // run the same 20-round batch. Every smali path reads the gate through
    // `Automation.closeGateMs()`, so no other edit is needed.
    static final long MIN_CLOSE_MS = 45000L;
    static final long MIN_AD_AGE_FOR_TIMEOUT_MS = 75000L;
    static final long BASE_ROUND_BUDGET_MS = 120000L;
    static final long COUNTDOWN_EXTRA_MS = 180000L;
    // Liftoff/Vungle end-card with `close-or-skip-button` remained on-screen
    // after multiple accepted clicks at 45-54s and even an ADB tap at 115s.
    // Give only this positively identified ad enough room for a later close;
    // never extend an ordinary AppLovin/MBridge ad by default.
    static final long VUNGLE_ROUND_EXTRA_MS = 90000L;
    static final long WATCH_POLL_SLICE_MS = 4000L;
    static final long COUNTDOWN_SAMPLE_INTERVAL_MS = 1000L;

    private AdTimingPolicy() { }

    static boolean failedLoad(long watchedMs) {
        return watchedMs >= 0L && watchedMs < FAILED_LOAD_MS;
    }

    static boolean tooYoungToReturn(long startedAtMs, long nowMs) {
        if (startedAtMs <= 0L) return false;
        long elapsed = nowMs - startedAtMs;
        return elapsed >= 0L && elapsed < MIN_TRUE_RETURN_MS;
    }

    static boolean closeAllowed(long startedAtMs, long nowMs) {
        if (startedAtMs <= 0L) return true;
        long elapsed = nowMs - startedAtMs;
        return elapsed < 0L || elapsed >= MIN_CLOSE_MS;
    }

    static boolean tooYoungForTimeout(long startedAtMs, long nowMs) {
        if (startedAtMs <= 0L) return false;
        long elapsed = nowMs - startedAtMs;
        return elapsed >= 0L && elapsed < MIN_AD_AGE_FOR_TIMEOUT_MS;
    }

    static long roundDeadlineMs(boolean countdownActive, boolean pangleRecent) {
        return roundDeadlineMs(countdownActive, pangleRecent, false);
    }

    static long roundDeadlineMs(boolean countdownActive, boolean pangleRecent,
                                boolean vungleRecent) {
        return BASE_ROUND_BUDGET_MS
                + (countdownActive || pangleRecent ? COUNTDOWN_EXTRA_MS
                        : vungleRecent ? VUNGLE_ROUND_EXTRA_MS : 0L);
    }

    static long watchPollSliceMs() {
        return WATCH_POLL_SLICE_MS;
    }

    static boolean shouldSampleCountdown(long nowMs, long previousMs) {
        return previousMs <= 0L || nowMs < previousMs
                || nowMs - previousMs >= COUNTDOWN_SAMPLE_INTERVAL_MS;
    }
}
