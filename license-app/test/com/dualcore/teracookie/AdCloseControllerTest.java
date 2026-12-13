package com.dualcore.teracookie;

/** Exact Vungle close and reward-minimum safety regression. */
public final class AdCloseControllerTest {
    private static int checks;

    private static void check(String name, boolean actual, boolean expected) {
        if (actual != expected) throw new AssertionError(name + " expected " + expected);
        checks++;
    }

    public static void main(String[] args) {
        a.A close = a.A.of("com.dubox.drive", "android.widget.Button",
                "close-or-skip-button", "", true, true, 970, 142, 1026, 198);
        check("too early", AdCloseController.exactVungleClose(close, 44999, 1080, 2340), false);
        check("minimum reached", AdCloseController.exactVungleClose(close, 45000, 1080, 2340), true);
        check("measured unpaid band 44.2s is refused",
                AdCloseController.exactVungleClose(close, 44200, 1080, 2340), false);
        check("reported stuck 45s", AdCloseController.exactVungleClose(close, 45938, 1080, 2340), true);
        check("invalid dimensions", AdCloseController.exactVungleClose(close, 45000, 0, 0), false);
        a.A cta = a.A.of("com.dubox.drive", "android.widget.Button",
                "lcec-cta", "받기", true, true, 402, 1416, 677, 1590);
        check("never purchase CTA", AdCloseController.exactVungleClose(cta, 180000, 1080, 2340), false);
        a.A mbridgeX = a.A.of("com.dubox.drive", "android.widget.ImageView",
                "com.dubox.drive:id/mbridge_rl_playing_close", "closeButton",
                true, true, 954, 238, 1052, 336);
        check("MBridge exact live X eligible after watch gate",
                AdCloseController.exactMBridgePlayingClose(mbridgeX, 61000, 1080, 2340), true);
        check("MBridge X never prematurely closes a reward",
                AdCloseController.exactMBridgePlayingClose(mbridgeX, 44999, 1080, 2340), false);
        check("MBridge CTA cannot become close",
                AdCloseController.exactMBridgePlayingClose(cta, 61000, 1080, 2340), false);
        a.A mbridgeForeign = a.A.of("com.android.vending", "android.widget.ImageView",
                "com.dubox.drive:id/mbridge_rl_playing_close", "closeButton",
                true, true, 954, 238, 1052, 336);
        check("MBridge foreign package rejected",
                AdCloseController.exactMBridgePlayingClose(mbridgeForeign, 61000, 1080, 2340), false);
        a.A mbridgeWrongClass = a.A.of("com.dubox.drive", "android.widget.Button",
                "com.dubox.drive:id/mbridge_rl_playing_close", "closeButton",
                true, true, 954, 238, 1052, 336);
        check("MBridge wrong class rejected",
                AdCloseController.exactMBridgePlayingClose(mbridgeWrongClass, 61000, 1080, 2340), false);
        mbridgeX.f = false;
        check("MBridge inaccessible X rejected",
                AdCloseController.exactMBridgePlayingClose(mbridgeX, 61000, 1080, 2340), false);
        mbridgeX.f = true;
        a.A foreign = a.A.of("com.android.vending", "android.widget.Button",
                "close-or-skip-button", "", true, true, 970, 142, 1026, 198);
        check("never foreign window", AdCloseController.exactVungleClose(foreign, 50000, 1080, 2340), false);
        a.A artwork = a.A.of("com.dubox.drive", "android.widget.ImageView",
                "close-or-skip-button", "", true, true, 100, 1000, 1000, 1800);
        check("never large artwork", AdCloseController.exactVungleClose(artwork, 50000, 1080, 2340), false);
        a.A wrongCorner = a.A.of("com.dubox.drive", "android.widget.Button",
                "close-or-skip-button", "", true, true, 20, 140, 95, 210);
        check("never left corner", AdCloseController.exactVungleClose(wrongCorner, 50000, 1080, 2340), false);
        close.g = false;
        check("disabled close", AdCloseController.exactVungleClose(close, 50000, 1080, 2340), false);
        close.g = true;
        close.f = false;
        check("unclickable close", AdCloseController.exactVungleClose(close, 50000, 1080, 2340), false);
        close.f = true;
        close.h = false;
        check("hidden close", AdCloseController.exactVungleClose(close, 50000, 1080, 2340), false);
        close.h = true;
        AdCloseController.resetVungleCloseAttempts();
        check("fresh Vungle can try early X", AdCloseController.shouldDeferVungleClose(close, 45000), false);
        check("no probe on explicit Vungle X", AdCloseController.shouldAvoidStallProbe(
                java.util.Collections.singletonList(close)), true);
        check("probe other creative left alone", AdCloseController.shouldAvoidStallProbe(
                java.util.Collections.singletonList(cta)), false);
        // v0.9.218: a live MBridge `close` TextView at (995,172) was on screen
        // while the stall probe tapped (244,172). Any verified top-right close
        // must suppress that unrelated left-corner input.
        a.A mbridgeClose = a.A.of("com.dubox.drive", "android.widget.TextView",
                "close", "", true, true, 950, 129, 1040, 216);
        a.A screenRoot = a.A.of("com.dubox.drive", "android.widget.FrameLayout",
                "", "", false, true, 0, 0, 1080, 2400);
        check("no probe while MBridge close X is on screen",
                AdCloseController.shouldAvoidStallProbe(
                        java.util.Arrays.asList(screenRoot, mbridgeClose)), true);
        check("MBridge close X recognised by itself",
                AdCloseController.isVerifiedTopRightClose(mbridgeClose, 1080, 2400), true);
        a.A nonClickableWebClose = a.A.of("com.dubox.drive", "android.widget.TextView",
                "close", "", false, true, 940, 150, 1036, 246);
        check("MBridge WebView non-clickable bare close X recognised",
                AdCloseController.isVerifiedTopRightClose(nonClickableWebClose, 1080, 2400), true);
        check("namespaced MBridge playing close recognised",
                AdCloseController.isVerifiedTopRightClose(a.A.of("com.dubox.drive",
                        "android.widget.ImageView",
                        "com.dubox.drive:id/mbridge_rl_playing_close", "closeButton",
                        true, true, 954, 238, 1052, 336), 1080, 2400), true);
        a.A leftCornerClose = a.A.of("com.dubox.drive", "android.widget.TextView",
                "close", "", true, true, 40, 129, 130, 216);
        check("a left-corner close is not the verified control",
                AdCloseController.isVerifiedTopRightClose(leftCornerClose, 1080, 2400), false);
        a.A wideCta = a.A.of("com.dubox.drive", "android.widget.Button",
                "close", "", true, true, 100, 1400, 980, 1560);
        check("a wide CTA is never a verified close",
                AdCloseController.isVerifiedTopRightClose(wideCta, 1080, 2400), false);
        check("foreign package close not trusted",
                AdCloseController.isVerifiedTopRightClose(a.A.of("com.android.vending",
                        "android.widget.TextView", "close", "", true, true,
                        950, 129, 1040, 216), 1080, 2400), false);
        check("ordinary timeout unchanged without Vungle marker",
                AdCloseController.extendVungleWatchDeadline(135000, 1000) == 135000, true);
        Automation.markVungleAdSeen();
        check("Vungle without an X still uses old deadline",
                AdCloseController.extendVungleWatchDeadline(135000, 1000) == 135000, true);
        Automation.markVungleCloseSeen();
        check("explicit X extends only that watch",
                AdCloseController.extendVungleWatchDeadline(135000, 1000) == 161000, true);
        Automation.resetAdPatternTracking();
        check("reset clears extended watch marker",
                AdCloseController.extendVungleWatchDeadline(135000, 1000) == 135000, true);
        AdCloseController.noteVungleAttemptForTest();
        check("defer 46s second tap", AdCloseController.shouldDeferVungleClose(close, 46000), true);
        check("defer 117.999s second tap", AdCloseController.shouldDeferVungleClose(close, 117999), true);
        check("allow 118s second tap", AdCloseController.shouldDeferVungleClose(close, 118000), false);
        AdCloseController.noteVungleLateAttemptForTest();
        check("defer repeat after late retry", AdCloseController.shouldDeferVungleClose(close, 118500), true);
        check("defer 145s repeated X", AdCloseController.shouldDeferVungleClose(close, 145000), true);
        check("never defer CTA", AdCloseController.shouldDeferVungleClose(cta, 50000), false);
        AdCloseController.resetVungleCloseAttempts();
        check("reset per ad", AdCloseController.shouldDeferVungleClose(close, 50000), false);
        check("no Vungle pacing hint on fresh ad",
                AdCloseController.hasPendingVungleCloseAttempt(), false);
        Automation.markVungleCloseSeen();
        AdCloseController.noteVungleAttemptForTest();
        check("Vungle pacing hint after one exact X attempt",
                AdCloseController.hasPendingVungleCloseAttempt(), true);
        Automation.resetAdPatternTracking();
        check("Vungle pacing hint reset on new ad",
                AdCloseController.hasPendingVungleCloseAttempt(), false);
        AdCloseController.noteVungleLateAttemptForTest();
        check("first X discovered late only once", AdCloseController.shouldDeferVungleClose(close, 119000), true);
        AdCloseController.resetVungleCloseAttempts();
        a.A secondX = a.A.of("com.dubox.drive", "android.widget.Button",
                "android-product-view-close-button", "", true, true,
                984, 274, 1029, 319);
        java.util.List<a.A> both = java.util.Arrays.asList(close, secondX);
        check("generic close may not click second-stage Vungle X",
                AdCloseController.guardVungleSecondaryFromGenericTap(secondX), true);
        check("first Vungle X remains eligible for verified primary path",
                AdCloseController.guardVungleSecondaryFromGenericTap(close), false);
        check("install CTA cannot masquerade as second-stage close",
                AdCloseController.guardVungleSecondaryFromGenericTap(cta), false);
        check("exact real secondary X accepted", AdCloseController.verifiedSecondaryCandidate(
                both, 136000, 1080, 2340) == secondX, true);
        check("second-stage X may appear early once reward watch gate passed",
                AdCloseController.verifiedSecondaryCandidate(
                        both, 45000, 1080, 2340) == secondX, true);
        check("never dismiss second-stage X before reward watch gate",
                AdCloseController.verifiedSecondaryCandidate(
                        both, 43999, 1080, 2340) == null, true);
        check("secondary X past expiry rejected", AdCloseController.verifiedSecondaryCandidate(
                both, 160001, 1080, 2340) == null, true);
        check("secondary needs original X", AdCloseController.verifiedSecondaryCandidate(
                java.util.Collections.singletonList(secondX), 135000, 1080, 2340) == null, true);
        a.A installCta = a.A.of("com.dubox.drive", "android.widget.Button",
                "android-product-view-install-button", "Install", true, true,
                60, 1000, 1010, 1120);
        check("product panel permits replacing first X without touching Install",
                AdCloseController.verifiedSecondaryCandidate(
                        java.util.Arrays.asList(secondX, installCta), 50000, 1080, 2340)
                        == secondX, true);
        check("product install CTA never close", AdCloseController.verifiedSecondaryCandidate(
                java.util.Arrays.asList(close, installCta), 136000, 1080, 2340) == null, true);
        a.A countdown = a.A.of("com.dubox.drive", "android.widget.TextView",
                "", "Reward in 9s", false, true, 150, 550, 470, 610);
        check("active reward countdown prevents early secondary close",
                AdCloseController.verifiedSecondaryCandidate(
                        java.util.Arrays.asList(close, secondX, countdown), 60000, 1080, 2340)
                        == null, true);
        secondX.f = false;
        check("secondary must be clickable", AdCloseController.verifiedSecondaryCandidate(
                both, 135000, 1080, 2340) == null, true);
        secondX.f = true;
        secondX.g = false;
        check("secondary must be enabled", AdCloseController.verifiedSecondaryCandidate(
                both, 135000, 1080, 2340) == null, true);
        secondX.g = true;
        secondX.a = "com.android.vending";
        check("never close Play Store", AdCloseController.verifiedSecondaryCandidate(
                both, 135000, 1080, 2340) == null, true);
        secondX.a = "com.dubox.drive";
        secondX.b = "android.widget.ImageView";
        check("untrusted class rejected", AdCloseController.verifiedSecondaryCandidate(
                both, 135000, 1080, 2340) == null, true);
        secondX.b = "android.widget.Button";
        secondX.i = 120;
        secondX.k = 165;
        check("wrong corner rejected", AdCloseController.verifiedSecondaryCandidate(
                both, 135000, 1080, 2340) == null, true);
        secondX.i = 984;
        secondX.k = 1029;
        check("duplicate X ambiguous", AdCloseController.verifiedSecondaryCandidate(
                java.util.Arrays.asList(close, secondX, secondX), 135000, 1080, 2340) == null, true);
        check("null service is safe", AdCloseController.tryCloseSecondaryPanel(
                both, null, 135000), false);
        AdCloseController.resetVungleCloseAttempts();
        check("new ad has no second X eligibility",
                AdCloseController.secondaryActionEligible(), false);
        check("first dispatch must be accepted, not merely attempted",
                AdCloseController.stableSecondaryX(secondX, 45000), false);
        check("second X is stable after two readings at least 400ms apart",
                AdCloseController.stableSecondaryX(secondX, 45399), false);
        check("second X stable on next snapshot",
                AdCloseController.stableSecondaryX(secondX, 45400), true);
        check("still not eligible until real primary X accepted",
                AdCloseController.secondaryActionEligible(), false);
        AdCloseController.noteAcceptedPrimaryForTest();
        check("primary X accepted permits stable second X",
                AdCloseController.secondaryActionEligible(), true);
        check("missing second X clears snapshot confirmation",
                AdCloseController.stableSecondaryX(null, 46000), false);
        check("reappearance needs another two-snapshot confirmation",
                AdCloseController.stableSecondaryX(secondX, 47000), false);
        check("reappearance confirmed only after 400ms",
                AdCloseController.stableSecondaryX(secondX, 47400), true);
        AdCloseController.resetVungleCloseAttempts();
        check("per-ad reset prevents stale second-stage action",
                AdCloseController.secondaryActionEligible(), false);
        check("new ad must not perform early touch",
                AdCloseController.earlyGestureEligible(55000, -1), false);
        AdCloseController.noteAcceptedPrimaryForTest();
        check("early gesture not allowed too soon",
                AdCloseController.earlyGestureEligible(47499, -1), false);
        check("early gesture eligible after 2.5s unchanged verified X",
                AdCloseController.earlyGestureEligible(47500, -1), true);
        check("visible reward countdown blocks early gesture",
                AdCloseController.earlyGestureEligible(47500, 9), false);
        check("one last-resort late attempt still has its own gate",
                AdCloseController.earlyGestureEligible(118000, -1), false);
        check("first post-click primary sighting needs confirmation",
                AdCloseController.stableUndismissedPrimary(close, 46000), false);
        check("unchanged primary X after 399ms still unconfirmed",
                AdCloseController.stableUndismissedPrimary(close, 46399), false);
        check("unchanged primary X after 400ms is stable",
                AdCloseController.stableUndismissedPrimary(close, 46400), true);
        check("lost primary X clears readiness",
                AdCloseController.stableUndismissedPrimary(null, 47000), false);
        check("returned primary X requires another stable sample",
                AdCloseController.stableUndismissedPrimary(close, 48000), false);
        AdCloseController.noteEarlyGestureForTest();
        check("early finger gesture must be one-time",
                AdCloseController.earlyGestureEligible(50000, -1), false);
        // Samsung v0.9.216: Android-completed 79.449s mid gesture did not
        // dismiss; original 118s late retry still returned at 126.299s.
        // Do not re-enable the ineffective extra touch.
        AdCloseController.noteSecondaryAcceptedForTest();
        check("accepted second-stage X blocks redundant primary retry",
                AdCloseController.shouldDeferVungleClose(close, 118000), true);
        Automation.resetRewardCountdown();
        check("second-stage original X cannot be retried too soon",
                AdCloseController.postSecondaryPrimaryEligible(72999, -1, false), false);
        check("original X must not be retried while secondary X remains visible",
                AdCloseController.postSecondaryPrimaryEligible(73000, -1, true), false);
        check("reward countdown forbids post-secondary primary retry",
                AdCloseController.postSecondaryPrimaryEligible(73000, 9, false), false);
        check("same primary X eligible once after second panel disappears",
                AdCloseController.postSecondaryPrimaryEligible(73000, -1, false), true);
        Automation.markRewardCountdownSeen();
        check("recent reward countdown even if hidden prevents postroll retry",
                AdCloseController.postSecondaryPrimaryEligible(73000, -1, false), false);
        Automation.resetRewardCountdown();
        check("after countdown safety marker cleared the original X can be verified",
                AdCloseController.postSecondaryPrimaryEligible(73000, -1, false), true);
        AdCloseController.notePostSecondaryPrimaryAttemptForTest();
        check("post-secondary retry cannot repeat on subsequent scans",
                AdCloseController.postSecondaryPrimaryEligible(87000, -1, false), false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteSecondaryAcceptedForTest();
        AdCloseController.cancelSecondaryTouchForTest();
        check("cancelled secondary touch cannot trigger original X retry",
                AdCloseController.postSecondaryPrimaryEligible(80000, -1, false), false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.resetPostSecondaryPolicyForTest();
        Automation.resetRewardCountdown();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteSecondaryAcceptedForTest();
        AdCloseController.notePostSecondaryPendingForTest();
        AdCloseController.onRewardVerdict(false);
        check("unpaid post-secondary retry disables future attempts",
                AdCloseController.postSecondaryPrimaryEligible(80000, -1, false), false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteSecondaryAcceptedForTest();
        check("unpaid retry disable persists across subsequent ads",
                AdCloseController.postSecondaryPrimaryEligible(80000, -1, false), false);
        AdCloseController.resetPostSecondaryPolicyForTest();
        check("fresh isolated test session may assess post-secondary followup",
                AdCloseController.postSecondaryPrimaryEligible(80000, -1, false), true);
        AdCloseController.notePostSecondaryPendingForTest();
        AdCloseController.onRewardVerdict(true);
        check("a credited followup does not disable the policy",
                AdCloseController.postSecondaryPrimaryEligible(80000, -1, false), true);
        AdCloseController.resetVungleCloseAttempts();
        check("new ad resets early/secondary X state",
                AdCloseController.shouldDeferVungleClose(close, 45000), false);
        // Real v0.9.200 Vungle final actions: 119.861s, 125.440s, 125.454s.
        // Their fallback recovery was ~165s. This policy waits >=130s and
        // >=12s after the final accepted action, then verifies actual payment.
        // The previously experimental 130s deadline actually missed a reward
        // in the v0.9.202 real-device batch. Production must default to the
        // full 160s deadline even when every touch request completed.
        AdCloseController.resetVungleCloseAttempts();
        Automation.resetRewardCountdown();
        Automation.markVungleCloseSeen();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteVungleLateAttemptForTest();
        check("short recovery disabled by default despite accepted X gestures",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.resetShortRecoveryPolicyForTest();
        Automation.resetRewardCountdown();
        Automation.markVungleCloseSeen();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteRejectedEarlyGestureForTest();
        AdCloseController.noteVungleLateAttemptForTest();
        check("rejected physical retry cannot shorten the Vungle timeout",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.resetVungleCloseAttempts();
        check("ordinary Vungle X retains complete timeout before final retry",
                AdCloseController.extendVungleWatchDeadline(136000L, 1000L)
                        == 161000L, true);
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        check("early touch alone cannot shorten the timeout",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.noteVungleLateAttemptForTest();
        check("full verified late retry uses 130s exhausted budget",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == 130000L, true);
        check("already extended 160s deadline can be shortened after retry",
                AdCloseController.extendVungleWatchDeadline(161000L, 1000L)
                        == 131000L, true);
        AdCloseController.onExpiredWatchRecovery();
        AdCloseController.onRewardVerdict(true);
        AdCloseController.resetVungleCloseAttempts();
        Automation.markVungleCloseSeen();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(125440L);
        check("125.44s actual retry receives full 12s grace",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == 137440L, true);
        AdCloseController.markVungleRewardCountdownSeen();
        check("even a disappeared countdown vetoes early recovery",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(125454L);
        AdCloseController.markVungleSecondarySeenForTest();
        check("two-stage product panel vetoes shortened recovery",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(149000L);
        check("very late first X does not cut the original 160s cap",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteVungleLateAttemptForTest();
        check("eligible shortened trial starts at 130s",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == 130000L, true);
        int currentGeneration = AdCloseController.gestureGenerationForTest();
        AdCloseController.requireLateGestureCompletionForTest();
        check("queued late touch cannot shorten watch before onCompleted",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.noteGestureResultForTest(true, true, false,
                currentGeneration - 1);
        check("late callback from previous ad cannot unblock new ad",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.noteGestureResultForTest(false, true, false,
                currentGeneration);
        check("Android onCancelled vetoes shortened recovery",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.noteGestureResultForTest(true, true, false,
                currentGeneration);
        check("Android onCompleted restores validated late-retry deadline",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == 130000L, true);
        AdCloseController.noteGestureResultForTest(false, false, false,
                currentGeneration);
        check("cancelled early touch vetoes shortened recovery",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        AdCloseController.noteGestureResultForTest(true, false, false,
                currentGeneration);
        check("completed early touch restores validated timeout",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == 130000L, true);
        AdCloseController.extendVungleWatchDeadline(161000L, 1000L);
        AdCloseController.onExpiredWatchRecovery();
        AdCloseController.onRewardVerdict(false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteVungleLateAttemptForTest();
        check("one uncredited recovery disables shortening for this session",
                AdCloseController.exhaustedVungleDeadlineAgeMs() == -1L, true);
        check("uncredited trial restores full 160s budget",
                AdCloseController.extendVungleWatchDeadline(161000L, 1000L)
                        == 161000L, true);
        AdCloseController.resetShortRecoveryPolicyForTest();
        AdCloseController.resetVungleCloseAttempts();
        Automation.resetAdPatternTracking();
        Automation.resetRewardCountdown();
        // The verified Samsung pilot at 130.146s / 133.715s returned to
        // TeraBox and separately credited Gold. A full 160s timeout remains
        // the safe alternative: Back is strictly opt-in per ad only when the
        // 118s physical gesture completed and no countdown/panel was seen.
        AdCloseController.resetOneBackPolicyForTest();
        AdCloseController.resetVungleCloseAttempts();
        Automation.resetRewardCountdown();
        check("never Back a Vungle without a verified original X",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        check("never Back without actual late Android delivery callback",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        int backGestureGeneration = AdCloseController.gestureGenerationForTest();
        AdCloseController.requireLateGestureCompletionForTest();
        check("queued late gesture is not yet completed",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.noteGestureResultForTest(true, true, false,
                backGestureGeneration - 1);
        check("stale previous-ad delivery callback cannot authorize Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.noteGestureResultForTest(false, true, false,
                backGestureGeneration);
        check("cancelled Android gesture must not authorize Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.noteGestureResultForTest(true, true, false,
                backGestureGeneration);
        check("Back never before 130s regardless of X completion",
                AdCloseController.verifiedOneBackEligible(129999L, -1), false);
        check("Back at 130s only after exact late X delivered",
                AdCloseController.verifiedOneBackEligible(130000L, -1), true);
        check("Back never after the 150s pilot evidence window",
                AdCloseController.verifiedOneBackEligible(150001L, -1), false);
        check("active reward countdown blocks Back",
                AdCloseController.verifiedOneBackEligible(136000L, 9), false);
        AdCloseController.markVungleRewardCountdownSeen();
        check("previous reward countdown blocks even if now hidden",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        AdCloseController.markVungleSecondarySeenForTest();
        check("second-stage product panel X vetoes automatic Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(127000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        check("late gesture must age >=7s before Back",
                AdCloseController.verifiedOneBackEligible(133999L, -1), false);
        check("seven-second grace allows eligible Back",
                AdCloseController.verifiedOneBackEligible(134000L, -1), true);
        AdCloseController.noteOneBackAcceptedForTest();
        check("Back is strictly once per advertisement",
                AdCloseController.verifiedOneBackEligible(141000L, -1), false);
        AdCloseController.onRewardVerdict(true);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        check("credited Back allows a later independently verified ad",
                AdCloseController.verifiedOneBackEligible(136000L, -1), true);
        AdCloseController.noteOneBackAcceptedForTest();
        AdCloseController.onRewardVerdict(false);
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        check("a non-credited Back disables next Back for this session",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.resetOneBackPolicyForTest();
        AdCloseController.noteOneBackAcceptedForTest();
        AdCloseController.resetVungleCloseAttempts();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        check("unjudged previous Back also disables later Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.resetOneBackPolicyForTest();
        AdCloseController.resetVungleCloseAttempts();
        // Vungle countdown-gone signal: measured 2026-11-24, across 158 X
        // sightings the X never appeared while the countdown was positive.
        AdCloseController.resetCountdownGoneSignal();
        check("first countdown-gone snapshot is not enough",
                AdCloseController.stableCountdownGone(31000, false, true), false);
        check("second agreeing snapshot confirms",
                AdCloseController.stableCountdownGone(31500, false, true), true);
        AdCloseController.resetCountdownGoneSignal();
        check("a visible countdown vetoes the signal",
                AdCloseController.stableCountdownGone(31000, true, true), false);
        check("missing exact X vetoes the signal",
                AdCloseController.stableCountdownGone(31000, false, false), false);
        AdCloseController.resetCountdownGoneSignal();
        check("countdown disappearing then reappearing resets",
                AdCloseController.stableCountdownGone(31000, false, true), false);
        check("reappeared countdown clears the armed signal",
                AdCloseController.stableCountdownGone(31500, true, true), false);
        check("re-arm needs two fresh snapshots",
                AdCloseController.stableCountdownGone(32000, false, true), false);
        AdCloseController.resetCountdownGoneSignal();
        check("hard 5s floor blocks a fresh ad",
                AdCloseController.countdownExpiredSignal(4999, false, true), false);
        check("a countdown never seen on this ad cannot 'expire'",
                AdCloseController.countdownExpiredSignal(45000, false, true), false);
        // Observing a visible countdown arms the "was seen" memory.
        AdCloseController.countdownExpiredSignal(6000, true, false);
        check("first snapshot after the countdown vanishes is not enough",
                AdCloseController.countdownExpiredSignal(8000, false, true), false);
        check("the second agreeing snapshot allows the early close",
                AdCloseController.countdownExpiredSignal(8500, false, true), true);
        AdCloseController.resetCountdownGoneSignal();
        check("reset forgets the seen countdown too",
                AdCloseController.countdownExpiredSignal(45000, false, true), false);
        // exactVungleCloseIgnoringAge lets tryVungleRewardEarlyClose recognise
        // the X before the 45s gate, which is the whole point of that path.
        a.A earlyX = a.A.of("com.dubox.drive", "android.widget.Button",
                "close-or-skip-button", "", true, true, 970, 142, 1026, 198);
        check("age floor still rejects at 20s on the normal path",
                AdCloseController.exactVungleClose(earlyX, 20000, 1080, 2340), false);
        check("but the early path can identify it by shape",
                AdCloseController.exactVungleCloseIgnoringAge(earlyX, 1080, 2340), true);
        a.A ctaEarly = a.A.of("com.dubox.drive", "android.widget.Button",
                "lcec-cta", "받기", true, true, 402, 1416, 677, 1590);
        check("a CTA is never the early close target",
                AdCloseController.exactVungleCloseIgnoringAge(ctaEarly, 1080, 2340), false);

        // Reward-countdown memory must expire. MEASURED 2026-12-10 round 5: a
        // 61 s countdown was seen at age 0.8 s, the X was clicked at 69 s and
        // 120 s and stayed up; the verified Back was vetoed for the rest of
        // the ad only because of that early sighting, and the ad timed out with
        // the X visible from 120 s to 164 s.
        AdCloseController.resetOneBackPolicyForTest();
        AdCloseController.resetVungleCloseAttempts();
        Automation.resetRewardCountdown();
        AdCloseController.noteAcceptedPrimaryForTest();
        AdCloseController.noteEarlyGestureForTest();
        AdCloseController.noteAcceptedLateAttemptAtAgeForTest(118000L);
        AdCloseController.requireLateGestureCompletionForTest();
        AdCloseController.noteGestureResultForTest(true, true, false,
                AdCloseController.gestureGenerationForTest());
        check("Back eligible before any countdown memory",
                AdCloseController.verifiedOneBackEligible(136000L, -1), true);
        AdCloseController.markVungleRewardCountdownSeenAtAgeForTest(110000L);
        check("countdown seen 26s ago still blocks Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), false);
        AdCloseController.markVungleRewardCountdownSeenAtAgeForTest(60000L);
        check("countdown gone for 76s no longer blocks Back",
                AdCloseController.verifiedOneBackEligible(136000L, -1), true);

        System.out.println("AD_CLOSE_CONTROLLER_OK cases=" + checks);
    }
}
