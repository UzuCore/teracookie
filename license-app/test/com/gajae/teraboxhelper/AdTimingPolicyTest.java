package com.gajae.teraboxhelper;

/** Pin exact verified timing gates during staged modularization. */
public final class AdTimingPolicyTest {
    private static int checks;

    private static void truth(String label, boolean actual, boolean expected) {
        if (actual != expected) throw new AssertionError(label + " expected " + expected);
        checks++;
    }

    private static void number(String label, long actual, long expected) {
        if (actual != expected) throw new AssertionError(label + " expected " + expected + ", got " + actual);
        checks++;
    }

    public static void main(String[] args) {
        truth("negative load", AdTimingPolicy.failedLoad(-1), false);
        truth("load 0", AdTimingPolicy.failedLoad(0), true);
        truth("load 4999", AdTimingPolicy.failedLoad(4999), true);
        truth("load 5000", AdTimingPolicy.failedLoad(5000), false);
        truth("return unknown", AdTimingPolicy.tooYoungToReturn(0, 1), false);
        truth("return too early", AdTimingPolicy.tooYoungToReturn(1000, 2999), true);
        // Raised 2s -> 6s. Measured live on 2026-12-04 12:05:21-12:05:27 by
        // sampling the screen directly: the AppLovin playable emptied its
        // accessibility tree for a moment at 2.848s, the watcher called that
        // "returned", and the run aborted three rounds later with
        // benefit_dialog_unavailable while the ad was still fullscreen at
        // 12:06:32-12:08:12 with no close control at all.
        truth("return at 2.8s is not a real return",
                AdTimingPolicy.tooYoungToReturn(1000, 3848), true);
        truth("return at 5.9s still too young",
                AdTimingPolicy.tooYoungToReturn(1000, 6899), true);
        truth("return at 6s accepted",
                AdTimingPolicy.tooYoungToReturn(1000, 7000), false);
        truth("return clock rollback", AdTimingPolicy.tooYoungToReturn(1000, 900), false);
        truth("close unknown", AdTimingPolicy.closeAllowed(0, 0), true);
        truth("close before 45s", AdTimingPolicy.closeAllowed(1000, 45999), false);
        truth("close at 45s", AdTimingPolicy.closeAllowed(1000, 46000), true);
        // 2026-11-24, 50-round run: 44.0-44.3s taps paid 7/9, all >=45s paid 41/41.
        truth("44.2s is not yet past the measured reward boundary",
                AdTimingPolicy.closeAllowed(1000, 45200), false);
        truth("close clock rollback", AdTimingPolicy.closeAllowed(1000, 900), true);
        truth("timeout unknown", AdTimingPolicy.tooYoungForTimeout(0, 80000), false);
        truth("timeout 74999", AdTimingPolicy.tooYoungForTimeout(1000, 75999), true);
        truth("timeout at 75s", AdTimingPolicy.tooYoungForTimeout(1000, 76000), false);
        number("base deadline", AdTimingPolicy.roundDeadlineMs(false, false), 120000L);
        number("pangle deadline", AdTimingPolicy.roundDeadlineMs(false, true), 300000L);
        number("countdown deadline", AdTimingPolicy.roundDeadlineMs(true, false), 300000L);
        number("Vungle alone gets extended round", AdTimingPolicy.roundDeadlineMs(false, false, true), 210000L);
        number("ordinary ad unchanged", AdTimingPolicy.roundDeadlineMs(false, false, false), 120000L);
        number("Pangle + Vungle no double extension", AdTimingPolicy.roundDeadlineMs(false, true, true), 300000L);
        number("countdown + Vungle no double extension", AdTimingPolicy.roundDeadlineMs(true, false, true), 300000L);
        number("watch slice", AdTimingPolicy.watchPollSliceMs(), 4000L);
        truth("countdown first", AdTimingPolicy.shouldSampleCountdown(10000, 0), true);
        truth("countdown skip", AdTimingPolicy.shouldSampleCountdown(10250, 10000), false);
        truth("countdown boundary", AdTimingPolicy.shouldSampleCountdown(11000, 10000), true);
        truth("countdown clock rollback", AdTimingPolicy.shouldSampleCountdown(9000, 10000), true);
        System.out.println("AD_TIMING_POLICY_OK checks=" + checks);
    }
}
