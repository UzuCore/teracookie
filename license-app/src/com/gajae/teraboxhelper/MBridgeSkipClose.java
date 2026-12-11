package com.gajae.teraboxhelper;

import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.accessibility.AccessibilityNodeInfo;

import java.util.ArrayDeque;
import java.util.List;

/**
 * Bounded, reward-safe MBridge playable end-card dismissal.
 *
 * Real Samsung runs observed an exact m-playable-skip near 32s that remained
 * until a 110s+ timeout. The generic close matcher cannot use this control.
 * Only after 90s, with no active reward timer, and after two stable snapshots
 * do we use the exact, currently visible node. No guessing or CTA touches.
 */
public final class MBridgeSkipClose {
    private static final String HOST = "com.dubox.drive";
    private static final String ID = "m-playable-skip";
    static final long SAFE_WATCH_MS = 90000L;
    static final long STABLE_MS = 450L;
    static final long FALLBACK_MS = 2800L;
    static final long REWARD_COUNTDOWN_GRACE_MS = 7000L;
    // Measured 2026-12-04 04:22 on the Motorola device: the skip gesture was
    // accepted at 97.669s and the SDK still held the ad to the 136.5s wall -
    // 38.8s of nothing. One accepted dispatch is not proof of dismissal (the
    // same distinction the Vungle paths already record), so allow one bounded
    // second attempt instead of waiting out the wall.
    //
    // Bounded twice: at most MAX_SKIP_ATTEMPTS dispatches per ad, and no two
    // closer than RETRY_AFTER_MS. The node must still match the exact observed
    // bounds through findLive(), so a moved or replaced control is never guessed.
    //
    // RETRY_AFTER_MS is short on purpose. Measured 2026-12-04 09:13 on 0.9.245:
    // the first gesture landed at 97.644s, the next observation was 102.4s, and
    // the round wall arrived at 105.9s - only 8.3s of room. A 6s retry gap plus
    // stable()'s 450ms re-detection did not fit, so no second dispatch happened.
    // 1500ms still separates the two taps clearly (the SDK needs a moment to
    // process the first) while fitting inside the remaining budget.
    static final int MAX_SKIP_ATTEMPTS = 2;
    static final long RETRY_AFTER_MS = 1500L;

    private static long firstAge = -1L;
    private static long verifiedRewardNotBeforeAge = -1L;
    private static int firstX = -1;
    private static int firstY = -1;
    private static long lastActionAge = -1L;
    private static boolean nativeAttempted;
    private static int skipAttempts;
    private static boolean pendingCredit;
    private static boolean disabledForSession;

    private MBridgeSkipClose() { }

    static synchronized void resetForNewAd() {
        if (pendingCredit) {
            pendingCredit = false;
            disabledForSession = true;
        }
        firstAge = -1L;
        verifiedRewardNotBeforeAge = -1L;
        firstX = firstY = -1;
        lastActionAge = -1L;
        nativeAttempted = false;
        skipAttempts = 0;
    }

    static synchronized void onRewardVerdict(boolean credited) {
        if (!pendingCredit) return;
        pendingCredit = false;
        if (!credited) disabledForSession = true;
        try {
            android.util.Log.i("TBHelper",
                    "event mbridge_skip_credit_checked {\"credited\":" + credited
                    + ",\"futureActionsDisabled\":" + disabledForSession + "}");
        } catch (RuntimeException ignored) { }
    }

    private static boolean idMatches(String id) {
        return ID.equals(id) || (HOST + ":id/" + ID).equals(id);
    }

    /**
     * The generic Automation.rewardCountdownActive marker intentionally stays
     * true for 180s to protect the ad timeout. It is NOT a live reward timer.
     * This specialized MBridge path may dismiss only after a separately
     * observed, explicit reward countdown has expired plus a 7s safety grace.
     * We never shorten the 90s base floor. A new/later countdown can only
     * push the deadline forward, never move it backward.
     */
    static synchronized void noteVerifiedRewardCountdown(int seconds, long ageMs) {
        if (seconds < 0 || seconds > 600 || ageMs < 0L) return;
        if (seconds == 0 && verifiedRewardNotBeforeAge >= 0L) return;
        long deadline = ageMs + seconds * 1000L + REWARD_COUNTDOWN_GRACE_MS;
        verifiedRewardNotBeforeAge = Math.max(verifiedRewardNotBeforeAge, deadline);
    }

    static synchronized boolean safeAfterCountdown(long ageMs,
                                                    int currentVisibleSeconds,
                                                    boolean genericCountdownActive) {
        if (ageMs < SAFE_WATCH_MS || currentVisibleSeconds > 0) return false;
        if (verifiedRewardNotBeforeAge >= 0L) {
            return ageMs >= verifiedRewardNotBeforeAge;
        }
        // An unrecognised/ambiguous countdown cannot be treated as expired.
        return !genericCountdownActive && currentVisibleSeconds < 0;
    }

    static boolean eligible(a.A n, long age, int w, int h) {
        if (n == null || age < SAFE_WATCH_MS || w <= 0 || h <= 0
                || !HOST.equals(n.a) || !idMatches(n.c) || !n.h || !n.g) return false;
        int nw = n.k - n.i;
        int nh = n.l - n.j;
        int x = n.a();
        int y = n.b();
        return nw >= 16 && nw <= 160 && nh >= 16 && nh <= 160
                && x >= w * 8 / 10 && x <= w && y >= 0 && y <= h / 5;
    }

    private static boolean liveMatches(AccessibilityNodeInfo n, a.A observed, int w, int h) {
        if (!n.isVisibleToUser() || !n.isEnabled()
                || !idMatches(n.getViewIdResourceName())) return false;
        CharSequence pkg = n.getPackageName();
        if (pkg == null || !HOST.contentEquals(pkg)) return false;
        Rect r = new Rect();
        n.getBoundsInScreen(r);
        return r.width() >= 16 && r.width() <= 160
                && r.height() >= 16 && r.height() <= 160
                && r.centerX() >= w * 8 / 10 && r.centerX() <= w
                && r.centerY() >= 0 && r.centerY() <= h / 5
                && Math.abs(r.centerX() - observed.a()) <= 24
                && Math.abs(r.centerY() - observed.b()) <= 24;
    }

    /** Returns exactly one live skip, never a guessed location. */
    private static AccessibilityNodeInfo findLive(RewardAccessibilityService service,
                                                   a.A observed, int w, int h) {
        AccessibilityNodeInfo root = service.getRootInActiveWindow();
        if (root == null) return null;
        ArrayDeque<AccessibilityNodeInfo> pending = new ArrayDeque<>();
        pending.add(root);
        AccessibilityNodeInfo matched = null;
        try {
            int visited = 0;
            while (!pending.isEmpty() && visited++ < 160) {
                AccessibilityNodeInfo n = pending.removeFirst();
                boolean exact = liveMatches(n, observed, w, h);
                int count = Math.min(n.getChildCount(), 48);
                for (int i = 0; i < count && pending.size() < 160; i++) {
                    AccessibilityNodeInfo child = n.getChild(i);
                    if (child != null) pending.add(child);
                }
                if (exact) {
                    if (matched != null) {
                        matched.recycle();
                        n.recycle();
                        return null;
                    }
                    matched = n;
                } else {
                    n.recycle();
                }
            }
            return matched;
        } catch (RuntimeException ignored) {
            if (matched != null) matched.recycle();
            return null;
        } finally {
            while (!pending.isEmpty()) {
                try { pending.removeFirst().recycle(); }
                catch (RuntimeException ignored) { }
            }
        }
    }

    /**
     * Whether another skip dispatch is allowed for this ad.
     *
     * Cap and spacing together bound the retries: at most MAX_SKIP_ATTEMPTS
     * per ad, and no two dispatches closer than RETRY_AFTER_MS. The first
     * attempt keeps its original FALLBACK_MS spacing so existing behaviour on
     * the native-click path is unchanged.
     *
     * Extracted as a pure function so the 2026-12-04 stall (one accepted
     * gesture at 97.669s, then 38.8s waiting out the 136.5s wall) cannot come
     * back unnoticed.
     */
    static boolean retryAllowed(int attempts, long lastActionAgeMs,
                                long watchedMs) {
        if (attempts >= MAX_SKIP_ATTEMPTS) return false;
        if (attempts == 0) return true;
        if (lastActionAgeMs < 0L || watchedMs < lastActionAgeMs) return false;
        return watchedMs - lastActionAgeMs >= RETRY_AFTER_MS;
    }

    private static boolean stable(a.A n, long age) {
        int x = n.a();
        int y = n.b();
        if (firstAge < 0L || age < firstAge
                || Math.abs(x - firstX) > 6 || Math.abs(y - firstY) > 6) {
            firstAge = age;
            firstX = x;
            firstY = y;
            return false;
        }
        return age - firstAge >= STABLE_MS;
    }

    public static synchronized boolean tryMatureSkip(List<a.A> nodes,
                                                      RewardAccessibilityService service,
                                                      long watchedMs) {
        if (nodes == null || service == null || disabledForSession
                || !HOST.equals(service.o)
                || !safeAfterCountdown(watchedMs,
                        AdCountdownProbe.fromSnapshot(nodes),
                        Automation.rewardCountdownActive())) return false;
        int w;
        int h;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            w = dm.widthPixels;
            h = dm.heightPixels;
        } catch (RuntimeException ignored) {
            return false;
        }
        a.A skip = null;
        for (a.A node : nodes) {
            if (!eligible(node, watchedMs, w, h)) continue;
            if (skip != null) return false;
            skip = node;
        }
        if (skip == null) {
            if (!nativeAttempted) firstAge = -1L;
            return false;
        }
        if (!stable(skip, watchedMs)) return false;
        if (!retryAllowed(skipAttempts, lastActionAge, watchedMs)) return false;

        AccessibilityNodeInfo live = findLive(service, skip, w, h);
        if (live == null) return false;
        boolean gesture = nativeAttempted || !live.isClickable();
        boolean accepted = false;
        try {
            if (gesture) accepted = service.J(skip);
            else accepted = live.performAction(AccessibilityNodeInfo.ACTION_CLICK);
        } catch (RuntimeException ignored) {
            accepted = false;
        } finally {
            try { live.recycle(); } catch (RuntimeException ignored) { }
        }
        nativeAttempted = true;
        skipAttempts++;
        lastActionAge = watchedMs;
        if (accepted) pendingCredit = true;
        try {
            android.util.Log.i("TBHelper",
                    "event mbridge_mature_skip_action {\"watchedMs\":" + watchedMs
                    + ",\"method\":\"" + (gesture ? "gesture" : "native_click") + "\""
                    + ",\"attempt\":" + skipAttempts
                    + ",\"dispatchAccepted\":" + accepted
                    + ",\"sdkDismissalConfirmed\":false,\"creditVerified\":false}");
        } catch (RuntimeException ignored) { }
        return accepted;
    }
}
