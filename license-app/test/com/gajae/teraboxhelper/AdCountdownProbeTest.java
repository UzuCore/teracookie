package com.gajae.teraboxhelper;

import java.util.Arrays;

/** Do not confuse reward countdowns with generic clocks or install CTAs. */
public final class AdCountdownProbeTest {
    private static int checks;
    private static void check(String name, String text, int expected) {
        int actual = AdCountdownProbe.fromLabel(text);
        if (actual != expected) throw new AssertionError(name + " expected " + expected
                + ", actual " + actual);
        checks++;
    }
    public static void main(String[] args) {
        check("MBridge visual", "57s left to be rewarded", 57);
        check("reward uppercase", "12S Left To Be Rewarded", 12);
        check("plural second", "7 seconds left for the reward", 7);
        check("reward in", "Reward in 45s", 45);
        check("Korean reward", "보상까지 42초", 42);
        check("Korean reward after", "30초 후 보상", 30);
        check("zero reward", "0s left to be rewarded", 0);
        check("Pangle long countdown", "242s left to be rewarded", 242);
        check("generic skip countdown", "Skip in 5 seconds", -1);
        check("CTA countdown", "Install now! 57s left", -1);
        check("generic timer", "57s left", -1);
        check("ad artwork text", "WATCH NOW", -1);
        check("too long", "999s left to be rewarded", -1);
        check("null", null, -1);
        a.A node = a.A.of("com.dubox.drive", "TextView", null,
                "57s left to be rewarded", false, true);
        a.A hidden = a.A.of("com.dubox.drive", "TextView", null,
                "999s left to be rewarded", false, false);
        if (AdCountdownProbe.fromSnapshot(Arrays.asList(node, hidden)) != 57) {
            throw new AssertionError("visible-node sample failed");
        }
        checks++;
        // Vungle exposes the countdown only as resource-id="countdown" with a
        // bare number as text. `fromLabel` must keep refusing that number, but
        // presence detection must see the id. Measured 2026-11-24: the X never
        // appears while this node is present (158 sightings, 0 exceptions).
        a.A vungleCd = a.A.of("com.dubox.drive", "android.widget.TextView",
                "countdown", "39", false, true);
        if (AdCountdownProbe.fromLabel("39") != -1) {
            throw new AssertionError("a bare number must not parse as a countdown");
        }
        checks++;
        if (!AdCountdownProbe.vungleCountdownVisible(Arrays.asList(vungleCd))) {
            throw new AssertionError("Vungle countdown id must be detected");
        }
        checks++;
        a.A otherId = a.A.of("com.dubox.drive", "android.widget.TextView",
                "video_0", "39", false, true);
        if (AdCountdownProbe.vungleCountdownVisible(Arrays.asList(otherId))) {
            throw new AssertionError("unrelated ids must not be a countdown");
        }
        checks++;
        a.A hiddenCd = a.A.of("com.dubox.drive", "android.widget.TextView",
                "countdown", "39", false, false);
        if (AdCountdownProbe.vungleCountdownVisible(Arrays.asList(hiddenCd))) {
            throw new AssertionError("a hidden countdown must not count");
        }
        checks++;
        if (AdCountdownProbe.vungleCountdownVisible(null)) {
            throw new AssertionError("null nodes must be false");
        }
        checks++;
        System.out.println("AD_COUNTDOWN_PROBE_OK cases=" + checks);
    }
}
