package com.gajae.teraboxhelper;

import android.os.Handler;
import android.os.Looper;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * One outstanding progress capture per accessibility-service instance.
 * Previously every window/content event allocated its own Handler/Runnable,
 * even though captureTeraboxRewardProgress already rejects scans <1s apart.
 *
 * The first event schedules a capture in 500ms. Events while it is pending
 * are coalesced (leading-edge); continuous events cannot postpone it.
 * Cancel on service destruction so stale callbacks cannot scan a dead service.
 * Weak keys and weak Runnable references avoid retaining the Android service.
 */
public final class ProgressCaptureScheduler {
    private static final long DELAY_MS = 500L;
    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<RewardAccessibilityService, Pending> PENDING =
            new WeakHashMap<>();

    private ProgressCaptureScheduler() { }

    private static final class Pending {
        final CaptureRequestGate gate = new CaptureRequestGate();
        Runnable task;
    }

    public static void schedule(RewardAccessibilityService service) {
        if (service == null) return;
        synchronized (LOCK) {
            Pending state = PENDING.get(service);
            if (state == null) {
                state = new Pending();
                PENDING.put(service, state);
            }
            final long token = state.gate.reserve();
            if (token == 0L) return;
            final Pending reserved = state;
            final WeakReference<RewardAccessibilityService> ref = new WeakReference<>(service);
            final Runnable task = new Runnable() {
                @Override public void run() {
                    RewardAccessibilityService live = ref.get();
                    synchronized (LOCK) {
                        if (!reserved.gate.complete(token)) return;
                        reserved.task = null;
                    }
                    if (live != null) live.captureTeraboxRewardProgress();
                }
            };
            reserved.task = task;
            if (!MAIN.postDelayed(task, DELAY_MS)) {
                reserved.gate.cancel();
                reserved.task = null;
                PENDING.remove(service);
            }
        }
    }

    public static void cancel(RewardAccessibilityService service) {
        if (service == null) return;
        synchronized (LOCK) {
            Pending state = PENDING.remove(service);
            if (state == null) return;
            state.gate.cancel();
            if (state.task != null) MAIN.removeCallbacks(state.task);
            state.task = null;
        }
    }
}
