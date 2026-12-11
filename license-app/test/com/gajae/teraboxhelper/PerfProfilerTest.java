package com.gajae.teraboxhelper;

/** Pure logic tests - no Android runtime calls or active advertising needed. */
public final class PerfProfilerTest {
    public static void main(String[] args) {
        eq("progress_before", "prepare_ad");
        eq("web_benefit_entry_tapped", "entry_navigation");
        eq("benefit_entry_not_visible", "benefit_retry");
        eq("gold_centre_recovery_start", "gold_centre_recovery");
        eq("ad_started", "ad_watch");
        eq("ad_returned_naturally", "reward_settlement");
        eq("round_complete", "next_round");
        eq("round_failed", "next_round");
        eq("run_stopped", "idle");
        eq("run_complete", "idle");
        eq("run_cancelled", "idle");
        eq("run_failed", "idle");
        eq("run_daily_reward_done", "idle");
        if (!PerfProfiler.shouldReportPhase("idle", 14489L, 14419L)) {
            throw new AssertionError("UI-thread stop discarded final span");
        }
        if (PerfProfiler.shouldReportPhase("ad_watch", 14489L, 14419L)) {
            throw new AssertionError("UI-thread event contaminated worker span");
        }
        if (!PerfProfiler.shouldReportPhase("ad_watch", 14489L, 14489L)) {
            throw new AssertionError("worker event ignored");
        }
        eq("resource_clicked", null);
        testOther(5000, 3000, 700, 1300);
        testOther(1000, 1100, 300, 0);
        testOther(0, 0, 0, 0);
        testOther(1000, -100, -100, 1000);
        if (PerfProfiler.otherMs(5000, 3000, 700, 200) != 1100) {
            throw new AssertionError("gesture time was not separated");
        }
        if (PerfProfiler.otherMs(5000, 3000, 700, 200, 600) != 500) {
            throw new AssertionError("paced scans must not count as unexplained time");
        }
        if (PerfProfiler.scanPaceDelayMs(1000, 0) != 0
                || PerfProfiler.scanPaceDelayMs(1001, 1000) != 199
                || PerfProfiler.scanPaceDelayMs(1199, 1000) != 1
                || PerfProfiler.scanPaceDelayMs(1200, 1000) != 0
                || PerfProfiler.scanPaceDelayMs(200, 1000) != 0) {
            throw new AssertionError("ad-watch scan interval regression");
        }
        if (PerfProfiler.adaptiveScanIntervalMs(false, -1L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 0L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 2999L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 3000L) != 400
                || PerfProfiler.adaptiveScanIntervalMs(false, 39999L) != 400
                || PerfProfiler.adaptiveScanIntervalMs(false, 40000L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 44000L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 51999L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(false, 52000L) != 400
                || PerfProfiler.adaptiveScanIntervalMs(false, 155000L) != 400
                || PerfProfiler.adaptiveScanIntervalMs(true, 49999L) != 200
                || PerfProfiler.adaptiveScanIntervalMs(true, 50000L) != 650
                || PerfProfiler.adaptiveScanIntervalMs(true, 118000L) != 650) {
            throw new AssertionError("steady playback pacing and close gate regression");
        }
        if (PerfProfiler.scanPaceDelayMs(1200L, 1000L, 400) != 200
                || PerfProfiler.scanPaceDelayMs(1399L, 1000L, 400) != 1
                || PerfProfiler.scanPaceDelayMs(1400L, 1000L, 400) != 0) {
            throw new AssertionError("steady playback scan pacing regression");
        }
        if (PerfProfiler.scanPaceDelayMs(1200L, 1000L, 650) != 450
                || PerfProfiler.scanPaceDelayMs(1649L, 1000L, 650) != 1
                || PerfProfiler.scanPaceDelayMs(1650L, 1000L, 650) != 0
                || PerfProfiler.scanPaceDelayMs(1000L, 0L, 650) != 0) {
            throw new AssertionError("Vungle scan pacing regression");
        }
        System.out.println("PERF_PROFILER_OK");
    }

    private static void eq(String event, String expected) {
        String actual = PerfProfiler.phaseForEvent(event);
        if (expected == null ? actual != null : !expected.equals(actual)) {
            throw new AssertionError(event + " expected=" + expected + " actual=" + actual);
        }
    }

    private static void testOther(long wall, long sleep, long scan, long expected) {
        long actual = PerfProfiler.otherMs(wall, sleep, scan);
        if (expected != actual) {
            throw new AssertionError("otherMs expected=" + expected + " actual=" + actual);
        }
    }
}
