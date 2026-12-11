package com.gajae.teraboxhelper;

import android.util.Log;
import java.util.List;
import org.json.JSONObject;

/**
 * Low-overhead, monotonic diagnostics for the existing worker.
 *
 * F() walks the accessibility tree; m() is the worker's cancellable wait.
 * A phase record is emitted only when a meaningful workflow event arrives,
 * not at every 250ms sleep tick. No labels, emails or node contents are logged.
 * Profiling does not modify interaction or reward-deadline decisions.
 */
public final class PerfProfiler {
    private static final Object LOCK = new Object();
    private static final String TAG = "TBHelper";
    private static final long NS_PER_MS = 1000000L;
    private static final long SLOW_SCAN_NS = 200L * NS_PER_MS;
    private static final long SLOW_SCAN_REPORT_INTERVAL_NS = 30000L * NS_PER_MS;
    // 0.9.204 QA: 3,037 synchronous ad-watch tree scans in 10 credited rounds.
    // A 50s ad sometimes spent 24-31s scanning. Preserve 200ms detection
    // during ad load and the 44s earliest-close gate, but slow only *stable*
    // playback to 400ms. Never touch reward-settlement or navigation scans.
    private static final int AD_WATCH_SCAN_INTERVAL_MS = 200;
    private static final int STEADY_PLAYBACK_SCAN_INTERVAL_MS = 400;
    private static final long INITIAL_AD_OBSERVATION_MS = 3000L;
    private static final long EARLIEST_CLOSE_GUARD_START_MS = 40000L;
    private static final long EARLIEST_CLOSE_GUARD_END_MS = 52000L;
    // After an exact Vungle X has been attempted and the ad still occupies
    // the window past 50s, reduce redundant full accessibility-tree scans.
    // <=650ms polling still detects genuine screen returns or newly exposed X.
    private static final int PENDING_VUNGLE_SCAN_INTERVAL_MS = 650;
    private static final long PENDING_VUNGLE_MIN_AGE_MS = 50000L;

    private static String phase = "idle";
    private static long phaseStartNs = 0L;
    // Written under LOCK; sampled from the worker's hot path without locking.
    private static volatile long workerThreadId = -1L;
    private static int round = -1;
    private static long scanCount;
    private static long scanNs;
    private static long scanNodes;
    private static long maxScanNs;
    private static long sleepCount;
    private static long sleepNs;
    private static long waitCount;
    private static long waitNs;
    private static long requestedWaitMs;
    private static long cancelledWaitCount;
    private static long gestureCount;
    private static long gestureNs;
    private static long gestureFailed;
    private static long maxGestureNs;
    private static long lastSlowScanLoggedNs;
    private static volatile long lastAdWatchScanAtMs;
    private static volatile boolean vungleBackoffLogged;
    private static volatile boolean steadyBackoffLogged;
    private static long scanPaceNs;
    private static long scanPaceCount;
    private static int rewardPanelLoggedFlags;

    private PerfProfiler() {}

    /** Monotonic clock independent of device date/time or logcat wall time. */
    public static long begin() {
        return System.nanoTime();
    }

    private static long elapsedNs(long startNs) {
        long delta = System.nanoTime() - startNs;
        return delta < 0 ? 0 : delta;
    }

    private static boolean ownerThread() {
        return workerThreadId == Thread.currentThread().getId();
    }

    /** Pure deterministic delay calculation for the ad-watch scan rate cap. */
    static int scanPaceDelayMs(long nowMs, long previousMs) {
        return scanPaceDelayMs(nowMs, previousMs, AD_WATCH_SCAN_INTERVAL_MS);
    }

    static int adaptiveScanIntervalMs(boolean pendingVungleClose, long ageMs) {
        if (ageMs < 0L || ageMs < INITIAL_AD_OBSERVATION_MS) {
            return AD_WATCH_SCAN_INTERVAL_MS;
        }
        if (pendingVungleClose && ageMs >= PENDING_VUNGLE_MIN_AGE_MS) {
            return PENDING_VUNGLE_SCAN_INTERVAL_MS;
        }
        // Preserve a fast response when a verified X may first be legally
        // closed, including the original 44s minimum-watch threshold.
        if (ageMs >= EARLIEST_CLOSE_GUARD_START_MS
                && ageMs < EARLIEST_CLOSE_GUARD_END_MS) {
            return AD_WATCH_SCAN_INTERVAL_MS;
        }
        return STEADY_PLAYBACK_SCAN_INTERVAL_MS;
    }

    static int scanPaceDelayMs(long nowMs, long previousMs, int intervalMs) {
        if (previousMs <= 0L || nowMs < previousMs) return 0;
        long elapsed = nowMs - previousMs;
        int cap = Math.max(AD_WATCH_SCAN_INTERVAL_MS, Math.min(1000, intervalMs));
        return elapsed >= cap ? 0 : (int) (cap - elapsed);
    }

    /**
     * Only called before the worker's full accessibility tree query. During
     * valid advertising, yield to a bounded, age-dependent scan interval.
     * This never skips video time, changes reward rules or dismisses ads.
     */
    public static void paceAdWatchScan() {
        if (!ownerThread() || !"ad_watch".equals(phase)) return;
        long nowMs = android.os.SystemClock.uptimeMillis();
        int intervalMs = adaptiveScanIntervalMs(
                AdCloseController.hasPendingVungleCloseAttempt(),
                Automation.currentAdElapsedMs());
        if (intervalMs == STEADY_PLAYBACK_SCAN_INTERVAL_MS
                && !steadyBackoffLogged) {
            steadyBackoffLogged = true;
            Log.i(TAG, "event perf_ad_watch_steady_pacing {\"intervalMs\":"
                    + intervalMs + ",\"ageMs\":"
                    + Automation.currentAdElapsedMs() + "}");
        }
        if (intervalMs == PENDING_VUNGLE_SCAN_INTERVAL_MS && !vungleBackoffLogged) {
            vungleBackoffLogged = true;
            Log.i(TAG, "event perf_vungle_scan_backoff {\"intervalMs\":" + intervalMs
                    + ",\"afterFirstClose\":true,\"ageMs\":"
                    + Automation.currentAdElapsedMs() + "}");
        }
        int delayMs = scanPaceDelayMs(nowMs, lastAdWatchScanAtMs, intervalMs);
        if (delayMs > 0) {
            long beganNs = begin();
            android.os.SystemClock.sleep(delayMs);
            long spentNs = elapsedNs(beganNs);
            synchronized (LOCK) {
                if (phaseStartNs != 0L && "ad_watch".equals(phase)) {
                    scanPaceCount++;
                    scanPaceNs += spentNs;
                }
            }
        }
        lastAdWatchScanAtMs = android.os.SystemClock.uptimeMillis();
    }

    /** End of one complete F() traversal (including other app windows). */
    public static void endNodeScan(long startNs, List<?> nodes) {
        if (!ownerThread()) {
            return;
        }
        long elapsed = elapsedNs(startNs);
        String slow = null;
        String rewardPanel = null;
        synchronized (LOCK) {
            if (phaseStartNs == 0L) {
                return;
            }
            scanCount++;
            scanNs += elapsed;
            scanNodes += nodes == null ? 0 : nodes.size();
            maxScanNs = Math.max(maxScanNs, elapsed);
            long now = System.nanoTime();
            if (elapsed >= SLOW_SCAN_NS
                    && now - lastSlowScanLoggedNs >= SLOW_SCAN_REPORT_INTERVAL_NS) {
                lastSlowScanLoggedNs = now;
                slow = "event perf_slow_scan {\"phase\":\"" + phase
                        + "\",\"elapsedMs\":" + elapsed / NS_PER_MS
                        + ",\"nodes\":" + (nodes == null ? 0 : nodes.size()) + "}";
            }
            // Inspect only the F() result already obtained by the worker.
            // Extra uiautomator snapshots themselves took up to 16 seconds,
            // so no new tree scans or Android calls are made here.
            if ("reward_settlement".equals(phase) && nodes != null) {
                int flags = ScreenClassifier.rewardPanelFlags(nodes);
                if ((flags & 3) != 0 && (flags & ~rewardPanelLoggedFlags) != 0) {
                    rewardPanelLoggedFlags |= flags;
                    rewardPanel = "event perf_reward_panel_seen {\"round\":" + round
                            + ",\"ageMs\":" + Math.max(0L, now - phaseStartNs) / NS_PER_MS
                            + ",\"flags\":" + flags + "}";
                }
            }
        }
        if (slow != null) {
            Log.i(TAG, slow);
        }
        if (rewardPanel != null) {
            Log.i(TAG, rewardPanel);
        }
    }

    /** Actual time blocked by Thread.sleep, not the requested wait duration. */
    public static void endSleep(long startNs) {
        if (!ownerThread()) {
            return;
        }
        long elapsed = elapsedNs(startNs);
        synchronized (LOCK) {
            if (phaseStartNs != 0L) {
                sleepCount++;
                sleepNs += elapsed;
            }
        }
    }

    /** Inclusive duration of one m(J) invocation; includes checks and sleeps. */
    public static void endWait(long startNs, long requestedMs, boolean completed) {
        if (!ownerThread()) {
            return;
        }
        long elapsed = elapsedNs(startNs);
        synchronized (LOCK) {
            if (phaseStartNs != 0L) {
                waitCount++;
                waitNs += elapsed;
                requestedWaitMs += Math.max(0L, requestedMs);
                if (!completed) {
                    cancelledWaitCount++;
                }
            }
        }
    }

    /** Time to dispatch a node tap through RewardAccessibilityService.J(). */
    public static void endGesture(long startNs, boolean dispatched) {
        if (!ownerThread()) {
            return;
        }
        long elapsed = elapsedNs(startNs);
        synchronized (LOCK) {
            if (phaseStartNs != 0L) {
                gestureCount++;
                gestureNs += elapsed;
                maxGestureNs = Math.max(maxGestureNs, elapsed);
                if (!dispatched) gestureFailed++;
            }
        }
    }

    /**
     * Event-driven phase transitions. Ignore unrecognized events so 4,000
     * background tree scans do not turn into 4,000 log lines.
     */
    public static void onEvent(String name, JSONObject details) {
        String nextPhase = phaseForEvent(name);
        if (nextPhase == null) {
            return;
        }
        long now = System.nanoTime();
        long callingThread = Thread.currentThread().getId();
        int nextRound = details == null ? -1 : details.optInt("round", -1);
        String report = null;
        synchronized (LOCK) {
            // A new round is always associated with the worker's current
            // thread. Avoid counting service callbacks from the UI thread.
            if ("prepare_ad".equals(nextPhase)
                    || (nextRound >= 0 && workerThreadId != callingThread)) {
                if (workerThreadId != callingThread) {
                    phaseStartNs = 0L;
                }
                workerThreadId = callingThread;
            }
            // A manual stop is emitted by the UI thread (old logs: UI 14419,
            // worker 14489). Closing the last span must not depend on the
            // event being emitted by the worker, otherwise the final phase
            // goes missing precisely when the user cancels a slow run.
            if (phaseStartNs != 0L
                    && shouldReportPhase(nextPhase, workerThreadId, callingThread)) {
                report = summarize(now);
            }
            if ("idle".equals(nextPhase)) {
                phaseStartNs = 0L;
                workerThreadId = -1L;
                phase = "idle";
                round = -1;
            } else {
                phase = nextPhase;
                phaseStartNs = now;
                if ("ad_watch".equals(nextPhase)) {
                    lastAdWatchScanAtMs = 0L;
                    vungleBackoffLogged = false;
                    steadyBackoffLogged = false;
                }
                if (workerThreadId == -1L) {
                    workerThreadId = callingThread;
                }
            }
            if (!"idle".equals(nextPhase) && nextRound >= 0) {
                round = nextRound;
            }
            clearMetrics();
        }
        if (report != null) {
            Log.i(TAG, report);
        }
    }

    /** A stop may come from UI; normal phase changes belong to the worker. */
    static boolean shouldReportPhase(String nextPhase, long ownerId, long senderId) {
        return "idle".equals(nextPhase) || ownerId == senderId;
    }

    /** Fixed vocabulary makes logs compact and prevents leaking user data. */
    static String phaseForEvent(String name) {
        if ("target_verified".equals(name)) return "open_benefits";
        if ("web_benefit_entry_tapped".equals(name)) return "entry_navigation";
        if ("benefit_entry_not_visible".equals(name)) return "benefit_retry";
        if ("gold_centre_recovery_start".equals(name)) return "gold_centre_recovery";
        if ("gold_centre_video_entry_tapped".equals(name)) return "await_benefit_panel";
        if ("benefit_dialog_unavailable".equals(name)) return "benefit_error";
        if ("progress_before".equals(name)) return "prepare_ad";
        if ("watch_requested".equals(name)) return "ad_loading";
        if ("ad_started".equals(name)) return "ad_watch";
        if ("ad_returned_naturally".equals(name)) return "reward_settlement";
        if ("target_promo_dismissed".equals(name)) return "post_promo";
        if ("reward_judged".equals(name)) return "reward_verdict";
        if ("round_complete".equals(name) || "round_failed".equals(name)) return "next_round";
        if ("no_approved_ad_close".equals(name)) return "ad_stall_recovery";
        // A successful run also terminates the profiler. Otherwise the
        // final next_round span stays open during the user's idle time
        // and is incorrectly attributed to the next independent run.
        if ("run_complete".equals(name) || "run_stopped".equals(name) || "run_cancelled".equals(name)
                || "run_failed".equals(name) || "run_daily_reward_done".equals(name)) return "idle";
        return null;
    }

    /** Not CPU time; wall time not explained by blocking sleeps and tree reads. */
    static long otherMs(long elapsedMs, long sleptMs, long scannedMs) {
        return otherMs(elapsedMs, sleptMs, scannedMs, 0L);
    }

    static long otherMs(long elapsedMs, long sleptMs, long scannedMs, long gestureMs) {
        return otherMs(elapsedMs, sleptMs, scannedMs, gestureMs, 0L);
    }

    static long otherMs(long elapsedMs, long sleptMs, long scannedMs,
                        long gestureMs, long scanPaceMs) {
        return Math.max(0L, elapsedMs - Math.max(0L, sleptMs)
                - Math.max(0L, scannedMs) - Math.max(0L, gestureMs)
                - Math.max(0L, scanPaceMs));
    }

    /** Construct the report under LOCK. The Log.i call happens outside it. */
    private static String summarize(long nowNs) {
        long wallMs = Math.max(0L, nowNs - phaseStartNs) / NS_PER_MS;
        long sleptMs = sleepNs / NS_PER_MS;
        long scansMs = scanNs / NS_PER_MS;
        return "event perf_phase {\"phase\":\"" + phase + "\",\"round\":" + round
                + ",\"wallMs\":" + wallMs + ",\"sleepMs\":" + sleptMs
                + ",\"scansMs\":" + scansMs + ",\"otherMs\":"
                + otherMs(wallMs, sleptMs, scansMs, gestureNs / NS_PER_MS,
                        scanPaceNs / NS_PER_MS)
                + ",\"scanCount\":" + scanCount + ",\"scanNodes\":" + scanNodes
                + ",\"maxScanMs\":" + maxScanNs / NS_PER_MS
                + ",\"sleepCount\":" + sleepCount
                + ",\"waitCount\":" + waitCount + ",\"waitMs\":" + waitNs / NS_PER_MS
                + ",\"waitRequestedMs\":" + requestedWaitMs
                + ",\"waitCancelled\":" + cancelledWaitCount
                + ",\"gestureCount\":" + gestureCount
                + ",\"gestureMs\":" + gestureNs / NS_PER_MS
                + ",\"gestureFailed\":" + gestureFailed
                + ",\"maxGestureMs\":" + maxGestureNs / NS_PER_MS
                + ",\"scanPaceMs\":" + scanPaceNs / NS_PER_MS
                + ",\"scanPaceCount\":" + scanPaceCount + "}";
    }

    private static void clearMetrics() {
        scanCount = scanNs = scanNodes = maxScanNs = 0L;
        sleepCount = sleepNs = 0L;
        waitCount = waitNs = requestedWaitMs = cancelledWaitCount = 0L;
        gestureCount = gestureNs = gestureFailed = maxGestureNs = 0L;
        scanPaceCount = scanPaceNs = 0L;
        rewardPanelLoggedFlags = 0;
    }
}
