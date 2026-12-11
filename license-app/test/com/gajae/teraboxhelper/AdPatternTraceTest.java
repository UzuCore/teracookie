package com.gajae.teraboxhelper;

import java.util.Arrays;
import java.util.Collections;

public final class AdPatternTraceTest {
    private static void check(String name, boolean value) {
        if (!value) throw new AssertionError(name);
    }

    private static void putTraceField(String field, Object value) {
        try {
            java.lang.reflect.Field f = AdPatternTrace.class.getDeclaredField(field);
            f.setAccessible(true);
            f.set(null, value);
        } catch (ReflectiveOperationException e) {
            throw new AssertionError("trace field setup: " + field, e);
        }
    }

    private static Object getTraceField(String field) {
        try {
            java.lang.reflect.Field f = AdPatternTrace.class.getDeclaredField(field);
            f.setAccessible(true);
            return f.get(null);
        } catch (ReflectiveOperationException e) {
            throw new AssertionError("trace field read: " + field, e);
        }
    }

    public static void main(String[] args) {
        a.A vungleClose = a.A.of("com.dubox.drive", "android.widget.Button",
                "close-or-skip-button", "", true, true, 970, 142, 1026, 198);
        vungleClose.e = "Close button";
        a.A cta = a.A.of("com.dubox.drive", "android.widget.Button",
                "lcec-cta", "받기", true, true, 402, 1416, 677, 1590);
        AdPatternTrace.Pattern vungle = AdPatternTrace.classify(
                Arrays.asList(cta, vungleClose), "");
        check("Vungle family", "vungle".equals(vungle.family));
        check("Vungle type video", "video".equals(vungle.type));
        check("Vungle close", "explicit_close".equals(vungle.control));
        check("Vungle X", vungle.x == 998 && vungle.y == 170);
        check("Vungle id", "close-or-skip-button".equals(vungle.id));
        AdPatternTrace.Pattern ctaOnly = AdPatternTrace.classify(
                Arrays.asList(cta), "VungleActivity");
        check("CTA not close", "tree_unlabelled".equals(ctaOnly.control));
        AdPatternTrace.Pattern appLovin = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.webkit.WebView", "adFrame", "", false, true)),
                "AppLovinFullscreenActivity");
        check("AppLovin family", "applovin".equals(appLovin.family));
        check("AppLovin type video", "video".equals(appLovin.type));
        check("Image X not fabricated", "tree_unlabelled".equals(appLovin.control)
                && appLovin.x == -1);
        AdPatternTrace.Pattern appLovinPlayable = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.webkit.WebView", "interactive-html-stage", "", false, true)),
                "AppLovinFullscreenActivity");
        check("AppLovin playable type", "playable".equals(appLovinPlayable.type));
        AdPatternTrace.Pattern appLovinEndcard = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.widget.FrameLayout", "adxBox-1", "", false, true)),
                "AppLovinFullscreenActivity");
        check("AppLovin endcard type", "endcard".equals(appLovinEndcard.type));
        AdPatternTrace.Pattern pangle = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.widget.FrameLayout", "tt_video_ad_close_layout", "", false, true)), "");
        check("Pangle family", "pangle".equals(pangle.family));
        check("Pangle type video", "video".equals(pangle.type));
        check("Pangle close", "explicit_close".equals(pangle.control));
        a.A continueButton = a.A.of("com.dubox.drive", "Button", "alertview_cancel", "계속", true, true);
        AdPatternTrace.Pattern dialog = AdPatternTrace.classify(
                Collections.singletonList(continueButton), "MBRewardVideoActivity");
        check("Continue is not close", "resume_dialog".equals(dialog.control));
        check("MBridge family", "mbridge".equals(dialog.family));
        check("MBridge type video", "video".equals(dialog.type));
        AdPatternTrace.Pattern playingClose = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.widget.ImageView", "com.dubox.drive:id/mbridge_rl_playing_close",
                        "closeButton", true, true, 960, 100, 1030, 176)), "");
        check("MBridge exact playing close visible", "mbridge".equals(playingClose.family)
                && "explicit_close".equals(playingClose.control));
        // Real 0.9.205 round 7: the player's "m-playable-skip" was visible
        // before reward settlement but did not actually dismiss. A skip is
        // not an unconditional close; retain its distinct diagnostic kind.
        AdPatternTrace.Pattern playableSkip = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.widget.Button", "m-playable-skip",
                        "Skip", true, true, 968, 137, 1022, 195)), "MBRewardVideoActivity");
        check("MBridge playable skip retains separate marker",
                "mbridge".equals(playableSkip.family)
                && "skip".equals(playableSkip.control));
        check("MBridge playable skip is not an explicit close",
                !"explicit_close".equals(playableSkip.control));
        a.A markedSkip = a.A.of("com.dubox.drive", "android.widget.Button",
                "m-playable-skip", "Skip", true, true, 968, 47, 1022, 121);
        check("exact MBridge playable skip suppresses unrelated fallback",
                Automation.hasVerifiedMBridgePlayableSkip(Collections.singletonList(markedSkip)));
        check("visible MBridge skip must not be mistaken for a top-left stall",
                Automation.findStalledTopLeftControl(
                        Collections.singletonList(markedSkip), 1080, 2400) == null);
        a.A unrelatedTopLeft = a.A.of("com.dubox.drive",
                "android.widget.ImageView", "feedback-icon", "", true, true,
                43, 123, 93, 179);
        check("MBridge skip suppresses other clickable left-corner nodes",
                Automation.findStalledTopLeftControl(
                        Arrays.asList(unrelatedTopLeft, markedSkip), 1080, 2400) == null);
        Automation.markAdStarted();
        check("MBridge skip arms guard on the actual active advertisement",
                Automation.hasVerifiedMBridgePlayableSkip(
                        Collections.singletonList(markedSkip)));
        check("temporary disappearance retains MBridge guard in current ad",
                Automation.hasVerifiedMBridgePlayableSkip(
                        Collections.singletonList(unrelatedTopLeft)));
        check("MBridge postroll cannot open unrelated top-left fallback",
                Automation.findStalledTopLeftControl(
                        Collections.singletonList(unrelatedTopLeft), 1080, 2400) == null);
        Automation.resetAdPatternTracking();
        check("per-ad pattern reset removes stale MBridge marker",
                !Automation.hasVerifiedMBridgePlayableSkip(
                        Collections.singletonList(unrelatedTopLeft)));
        Automation.hasVerifiedMBridgePlayableSkip(Collections.singletonList(markedSkip));
        Automation.markAdStarted();
        check("new ad must not inherit previous MBridge skip",
                !Automation.hasVerifiedMBridgePlayableSkip(
                        Collections.singletonList(unrelatedTopLeft)));
        Automation.hasVerifiedMBridgePlayableSkip(Collections.singletonList(markedSkip));
        Automation.clearAdStart();
        check("on reward return MBridge marker no longer applies",
                !Automation.hasVerifiedMBridgePlayableSkip(
                        Collections.singletonList(unrelatedTopLeft)));
        Automation.resetAdPatternTracking();
        check("generic skip cannot suppress unrelated Cocos recovery",
                !Automation.hasVerifiedMBridgePlayableSkip(Collections.singletonList(
                        a.A.of("com.dubox.drive", "android.widget.Button",
                                "skip", "Skip", true, true, 968, 47, 1022, 121))));
        check("another package's skip must not suppress MBridge recovery",
                !Automation.hasVerifiedMBridgePlayableSkip(Collections.singletonList(
                        a.A.of("other.sdk", "android.widget.Button",
                                "m-playable-skip", "Skip", true, true, 968, 47, 1022, 121))));
        AdPatternTrace.Pattern secondaryClose = AdPatternTrace.classify(
                Collections.singletonList(a.A.of("com.dubox.drive",
                        "android.widget.Button", "android-product-view-close-button",
                        "", true, true, 984, 274, 1029, 319)), "VungleActivity");
        check("second-stage product panel X is a close",
                "explicit_close".equals(secondaryClose.control));
        check("no X retains original 1200ms watch cadence",
                AdPatternTrace.closeAwarePollMs(45000, -1, false) == 1200);
        check("visible X reduces latency without changing watch gate",
                AdPatternTrace.closeAwarePollMs(43999, 43000, false) == 550);
        check("visible X at 44s still gets short observation cadence",
                AdPatternTrace.closeAwarePollMs(44000, 43000, false) == 550);
        check("after any close dispatch restore slower safe cadence",
                AdPatternTrace.closeAwarePollMs(45000, 43000, true) == 1200);
        check("no endless fast scans on an unresponsive X",
                AdPatternTrace.closeAwarePollMs(60001, 49000, false) == 1200);
        // Two independent one-round runs reuse (round=1, attempt=1).
        // Older logic retained family='vungle', the first X and 'changed'
        // from run A, misclassifying the first screen in run B.
        putTraceField("observedRound", 1);
        putTraceField("observedAttempt", 1);
        putTraceField("lastKnownFamily", "vungle");
        putTraceField("lastSignature", "vungle|explicit_close|old-x");
        putTraceField("firstCloseVisibleAtAgeMs", 45950L);
        putTraceField("lastAcceptedTapMs", 1200L);
        putTraceField("noCloseStallLogged", true);
        Automation.resetAdPatternTracking();
        check("same round re-use invalidated at ad boundary",
                ((Integer) getTraceField("observedRound")) == -1
                        && ((Integer) getTraceField("observedAttempt")) == -1);
        check("old sdk family not inherited by new 1/1 ad",
                "unknown".equals(getTraceField("lastKnownFamily")));
        check("old X timestamp not inherited",
                ((Long) getTraceField("firstCloseVisibleAtAgeMs")) == -1L);
        check("old pattern change flag not inherited",
                "".equals(getTraceField("lastSignature")));
        check("old accepted tap not inherited",
                ((Long) getTraceField("lastAcceptedTapMs")) == 0L);
        check("old 60-second stall alarm not inherited",
                !(Boolean) getTraceField("noCloseStallLogged"));
        System.out.println("AD_PATTERN_TRACE_OK cases=37");
    }
}
