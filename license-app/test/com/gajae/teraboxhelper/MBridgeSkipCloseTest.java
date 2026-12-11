package com.gajae.teraboxhelper;

public final class MBridgeSkipCloseTest {
    private static int checks;

    private static void check(String name, boolean actual, boolean expected) {
        checks++;
        if (actual != expected) throw new AssertionError(name);
    }

    public static void main(String[] args) {
        // Retry rule. Measured 2026-12-04 04:22: an accepted skip gesture at
        // 97.669s left the ad on screen to the 136.5s wall, wasting 38.8s.
        // One accepted dispatch is not proof of dismissal.
        check("first attempt always allowed",
                MBridgeSkipClose.retryAllowed(0, -1L, 90000L), true);
        check("second attempt blocked before its spacing",
                MBridgeSkipClose.retryAllowed(1, 40000L, 41000L), false);
        check("second attempt allowed after fallback spacing",
                MBridgeSkipClose.retryAllowed(1, 40000L, 42800L), true);
        check("two attempts is the cap",
                MBridgeSkipClose.retryAllowed(2, 40000L, 200000L), false);
        check("three attempts never allowed",
                MBridgeSkipClose.retryAllowed(3, 40000L, 200000L), false);
        check("clock rollback does not retry",
                MBridgeSkipClose.retryAllowed(1, 50000L, 40000L), false);
        // The real stall: after the accepted gesture at 97.669s, a retry must be
        // permitted well before the 136.5s wall.
        check("the 2026-12-04 stall would now retry before the wall",
                MBridgeSkipClose.retryAllowed(1, 97669L, 102400L), true);
        check("the 09:13 0.9.245 window (4.8s of room) now retries",
                MBridgeSkipClose.retryAllowed(1, 97644L, 102423L), true);
        check("retry still waits its own spacing",
                MBridgeSkipClose.retryAllowed(1, 97669L, 99000L), false);

        MBridgeSkipClose.resetForNewAd();
        check("no skip without verified countdown while generic countdown active",
                MBridgeSkipClose.safeAfterCountdown(100000L, -1, true), false);
        check("ordinary no-countdown mature skip after 90s",
                MBridgeSkipClose.safeAfterCountdown(90000L, -1, false), true);
        check("never while visible reward countdown positive",
                MBridgeSkipClose.safeAfterCountdown(130000L, 1, false), false);
        MBridgeSkipClose.noteVerifiedRewardCountdown(61, 780L);
        check("a tracked 61 second countdown cannot be skipped early",
                MBridgeSkipClose.safeAfterCountdown(67000L, -1, true), false);
        check("the 180-second generic marker need not block a verified expired countdown",
                MBridgeSkipClose.safeAfterCountdown(90000L, -1, true), true);
        MBridgeSkipClose.noteVerifiedRewardCountdown(120, 80000L);
        check("a later longer countdown must veto an earlier skip",
                MBridgeSkipClose.safeAfterCountdown(130000L, -1, true), false);
        check("later explicit countdown plus grace safely finishes",
                MBridgeSkipClose.safeAfterCountdown(207000L, -1, true), true);
        MBridgeSkipClose.resetForNewAd();
        check("new ad cannot inherit an old verified countdown",
                MBridgeSkipClose.safeAfterCountdown(120000L, -1, true), false);
        a.A skip = a.A.of("com.dubox.drive", "android.view.View",
                "m-playable-skip", "", false, true,
                959, 140, 1031, 192);
        check("mature live skip candidate", MBridgeSkipClose.eligible(
                skip, 90000, 1080, 2340), true);
        check("never close while ad still playing", MBridgeSkipClose.eligible(
                skip, 89999, 1080, 2340), false);
        check("exact full namespaced id", MBridgeSkipClose.eligible(
                a.A.of("com.dubox.drive", "android.view.View",
                        "com.dubox.drive:id/m-playable-skip", "",
                        true, true, 959, 140, 1031, 192),
                90000, 1080, 2340), true);
        skip.c = "mbridge_rl_playing_close";
        check("no other close ids", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.c = "m-playable-skip";
        skip.a = "third.party";
        check("no foreign package", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.a = "com.dubox.drive";
        skip.h = false;
        check("no hidden control", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.h = true;
        skip.g = false;
        check("no disabled control", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.g = true;
        skip.i = 40; skip.k = 112;
        check("no left-of-screen artwork", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.i = 959; skip.k = 1031;
        skip.j = 800; skip.l = 852;
        check("no bottom CTA", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        skip.j = 140; skip.l = 192;
        skip.k = 1300;
        check("no large hit target", MBridgeSkipClose.eligible(
                skip, 120000, 1080, 2340), false);
        System.out.println("MBRIDGE_SKIP_CLOSE_OK checks=" + checks);
    }
}
