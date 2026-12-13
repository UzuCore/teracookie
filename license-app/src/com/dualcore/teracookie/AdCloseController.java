package com.dualcore.teracookie;

import android.accessibilityservice.GestureDescription;
import android.accessibilityservice.AccessibilityService;
import android.graphics.Path;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.accessibility.AccessibilityNodeInfo;

import java.util.ArrayDeque;
import java.util.List;
import java.util.Locale;

/**
 * Narrow, evidence-based alternative to gesture dispatch for Vungle WebView X.
 *
 * On the Samsung test device the exact clickable Vungle
 * `close-or-skip-button` persisted after two dispatchGesture() calls returned
 * true. A physical tap at those bounds later changed the activity. This path
 * first asks the LIVE accessibility node to ACTION_CLICK, only for that exact
 * verified button, when the existing >=44s safe-watch gate has already passed.
 * It never clicks CTA, store, skip, unlabelled artwork, or other ad families.
 * A successful performAction() is still only a DISPATCH, not proof of closing.
 */
public final class AdCloseController {
    private static final String HOST = "com.dubox.drive";
    private static final String VUNGLE_CLOSE = "close-or-skip-button";
    private static final String VUNGLE_SECONDARY_CLOSE = "android-product-view-close-button";
    private static final String MBRIDGE_PLAYING_CLOSE =
            "com.dubox.drive:id/mbridge_rl_playing_close";
    // On two observed Liftoff creatives, a clickable X remained visible
    // after accepted early Android node clicks. A physical tap at ~111-115s
    // also failed; a different Vungle creative closed at ~119s.
    static final long VUNGLE_LATE_RETRY_MS = 118000L;
    // v0.9.216 LIVE: attempted an additional finger on the exact original X
    // at 79.449s and Android completed it, but the ad remained at 110.668s.
    // The existing 118.491s late finger was followed by verified return at
    // 126.299s and Gold +6. Remove the ineffective mid-watch experiment;
    // do not repeat inputs that cost scans and cannot bypass SDK close rules.
    // Allow 42s after the late retry without the old blanket 300s wait.
    static final long VUNGLE_WATCH_LIMIT_MS = 160000L;
    // Keep at least 12s after the last verified retry and >=130s total.
    // Ads with reward countdowns or second-stage panels retain 160s.
    static final long VUNGLE_EXHAUSTED_FLOOR_MS = 130000L;
    static final long VUNGLE_POST_LATE_RETRY_GRACE_MS = 12000L;
    // Two actual Samsung trials: one Back at 130.146s / 133.715s returned
    // from Vungle and both credited Gold/progress. The no-Back case timed
    // out at 165.984s. Use a narrow one-shot gate, not global early Back.
    static final long VUNGLE_ONE_BACK_FLOOR_MS = 130000L;
    static final long VUNGLE_ONE_BACK_CEILING_MS = 150000L;
    static final long VUNGLE_ONE_BACK_LATE_GRACE_MS = 7000L;
    /**
     * How long a reward countdown must be gone before an old sighting stops
     * vetoing the verified Back path.
     *
     * Measured 2026-12-10, round 5: a Vungle creative showed a 61 s reward
     * countdown at age 0.8 s and an X at 69 s. The X was clicked at 69 s and
     * 120 s, both accepted, yet the SDK kept the ad up. The verified Back was
     * then blocked for the rest of the ad only because a countdown had been
     * seen at the start - it had been gone for over a minute. The X stayed on
     * screen from 120 s to the 164 s timeout, which is exactly the case the
     * 130-150 s Back window exists for. Thirty seconds of silence is well past
     * the longest measured countdown tail and still leaves the full gate.
     */
    static final long VUNGLE_COUNTDOWN_QUIET_MS = 30000L;
    private static int vungleCloseAttemptCount;
    private static boolean lateCloseAttempted;
    private static long lastAcceptedLateRetryAgeMs;
    private static boolean rewardCountdownEverSeen;
    /** Ad age when the reward countdown was last visible; -1 when unknown. */
    private static long rewardCountdownLastSeenAgeMs = -1L;
    private static boolean secondaryXEverSeen;
    private static boolean exhaustedRecoverySelected;
    private static boolean exhaustedRecoveryLogged;
    private static boolean shortRecoveryPendingCredit;
    private static boolean shortRecoveryDisabledForSession;
    // v0.9.202 live case: both Android touch callbacks completed, yet
    // the 136s safe recovery was not credited. The 130s experiment was
    // therefore NOT reliable enough for production. Keep the verified
    // 160s limit by default. A test-only opt-in exercises the historic
    // shorter policy without enabling it on the real device.
    private static boolean shortRecoveryEnabledForTests;
    private static boolean secondaryXAttempted;
    private static boolean primaryXDispatchAccepted;
    private static long firstPrimaryAcceptedAtAgeMs;
    private static boolean earlyGestureAttempted;
    private static boolean earlyGestureDispatchAccepted;
    private static boolean secondaryDispatchAccepted;
    private static long secondaryDispatchAgeMs;
    private static boolean postSecondaryPrimaryAttempted;
    private static boolean postSecondaryPrimaryPendingCredit;
    private static boolean postSecondaryPrimaryDisabledForSession;
    // An Android gesture accepted into the queue is NOT necessarily run.
    // Only GestureResultCallback.onCompleted() is proof that Android
    // finished synthesizing the touch; even then SDK dismissal is separate.
    private static int gestureGeneration;
    private static boolean lateGestureCompletionRequired;
    private static boolean lateGestureExecutionCompleted;
    private static boolean oneBackAttempted;
    private static boolean oneBackPendingCredit;
    private static boolean oneBackDisabledForSession;
    private static boolean genericSecondarySuppressionLogged;
    private static long unchangedPrimaryFirstSeenAgeMs;
    private static int unchangedPrimaryX;
    private static int unchangedPrimaryY;
    private static long secondaryFirstObservedAtAgeMs;
    private static int secondaryFirstX;
    private static int secondaryFirstY;
    // A second-stage X is not enough by itself: require the exact control
    // to remain in place for two different accessibility snapshots.
    static final long SECONDARY_STABILITY_MS = 400L;
    static final long EARLY_GESTURE_AFTER_FIRST_MS = 2500L;

    private AdCloseController() { }

    public static synchronized void resetVungleCloseAttempts() {
        // Delayed callbacks from an old advertising Activity must never
        // authorize a shorter deadline on the next advertisement.
        gestureGeneration++;
        VunglePixelGate.resetForNewAd();
        MBridgeSkipClose.resetForNewAd();
        resetCountdownGoneSignal();
        if (oneBackPendingCredit) {
            // Never use an unverified Back outcome to authorize the next ad.
            oneBackPendingCredit = false;
            oneBackDisabledForSession = true;
        }
        oneBackAttempted = false;
        vungleCloseAttemptCount = 0;
        lateCloseAttempted = false;
        lastAcceptedLateRetryAgeMs = -1L;
        rewardCountdownEverSeen = false;
        rewardCountdownLastSeenAgeMs = -1L;
        secondaryXEverSeen = false;
        exhaustedRecoverySelected = false;
        exhaustedRecoveryLogged = false;
        secondaryXAttempted = false;
        primaryXDispatchAccepted = false;
        firstPrimaryAcceptedAtAgeMs = -1L;
        earlyGestureAttempted = false;
        earlyGestureDispatchAccepted = false;
        secondaryDispatchAccepted = false;
        secondaryDispatchAgeMs = -1L;
        postSecondaryPrimaryAttempted = false;
        lateGestureCompletionRequired = false;
        lateGestureExecutionCompleted = false;
        genericSecondarySuppressionLogged = false;
        unchangedPrimaryFirstSeenAgeMs = -1L;
        unchangedPrimaryX = -1;
        unchangedPrimaryY = -1;
        secondaryFirstObservedAtAgeMs = -1L;
        secondaryFirstX = -1;
        secondaryFirstY = -1;
    }

    private static boolean idIsVungleClose(a.A node) {
        if (node == null || node.c == null || !HOST.equals(node.a)) return false;
        String id = node.c.toLowerCase(Locale.ROOT);
        return id.equals(VUNGLE_CLOSE) || id.endsWith(":id/" + VUNGLE_CLOSE);
    }

    /** The second product-panel X must only be used by the stable, LIVE-node
     * verified secondary path. Generic close search must never click it first.
     */
    static boolean guardVungleSecondaryFromGenericTap(a.A observed) {
        return observed != null && HOST.equals(observed.a)
                && VUNGLE_SECONDARY_CLOSE.equals(observed.c);
    }

    private static synchronized boolean logSecondarySuppressionOnce() {
        if (genericSecondarySuppressionLogged) return false;
        genericSecondarySuppressionLogged = true;
        return true;
    }

    /** A previously dispatched X attempt must not be repeated on every scan. */
    public static synchronized boolean shouldDeferVungleClose(a.A observed, long watchedMs) {
        if (!idIsVungleClose(observed) || watchedMs < 0L) return false;
        // Once the late retry has been attempted there is no evidence that
        // further taps help. Keep watching for a verified screen return or
        // the original bounded timeout instead of hammering the same X.
        return secondaryDispatchAccepted || lateCloseAttempted || vungleCloseAttemptCount >= 2
                || (vungleCloseAttemptCount > 0 && watchedMs < VUNGLE_LATE_RETRY_MS);
    }

    /**
     * Read-only performance hint: an exact Vungle X has been attempted while
     * this same advertisement is still active. This does NOT mean the ad
     * closed or that a reward was issued.
     */
    public static synchronized boolean hasPendingVungleCloseAttempt() {
        return vungleCloseAttemptCount > 0 && Automation.isVungleCloseRecent();
    }

    /** Limit only the positively identified Vungle ad, not other networks. */
    public static synchronized long extendVungleWatchDeadline(long originalDeadline,
                                                               long adStartedAt) {
        if (!Automation.isVungleCloseRecent() || adStartedAt <= 0L) return originalDeadline;
        long fullDeadline = Math.max(originalDeadline, adStartedAt + VUNGLE_WATCH_LIMIT_MS);
        long exhaustedAge = exhaustedVungleDeadlineAgeMs();
        if (exhaustedAge < 0L) return fullDeadline;
        // The caller carries the previously extended deadline across loop
        // iterations. MIN is required to make the new exhausted stage work.
        exhaustedRecoverySelected = true;
        if (!exhaustedRecoveryLogged) {
            exhaustedRecoveryLogged = true;
            try {
                android.util.Log.i("TBHelper",
                        "event vungle_exhausted_retry_deadline {\"ageMs\":"
                        + exhaustedAge + ",\"originalBudgetMs\":"
                        + VUNGLE_WATCH_LIMIT_MS + ",\"creditVerified\":false}");
            } catch (RuntimeException ignored) { }
        }
        return Math.min(fullDeadline, adStartedAt + exhaustedAge);
    }

    /**
     * Suppress unrelated top-left stall probes when a real close control already
     * exists in the opposite (top-right) corner.
     *
     * Originally only the Vungle X was recognised. A live 0.9.216 round then
     * showed an MBridge `close` TextView at (995,172) on screen while the stall
     * probe tapped (244,172) instead - a control on the far side of the same
     * row. That tap did nothing, and the real X was only pressed ~13s later.
     * The probe is a last resort for a frozen creative, so it must never fire
     * while any positively identified close control is available.
     */
    public static boolean shouldAvoidStallProbe(List<a.A> nodes) {
        if (nodes != null) {
            // Derive the screen box from the tree itself. The old one-argument
            // corner test assumed 1080x2400, so on a 720-wide phone it never
            // saw the real top-right X and the stall probe could tap the far
            // side of the same row.
            int screenW = 0;
            int screenH = 0;
            for (a.A node : nodes) {
                if (node == null || !node.h) continue;
                if (node.k > screenW) screenW = node.k;
                if (node.l > screenH) screenH = node.l;
            }
            for (a.A node : nodes) {
                if (node == null || !node.h || !node.g) continue;
                if (idIsVungleClose(node)
                        || isVerifiedTopRightClose(node, screenW, screenH)) {
                    return true;
                }
            }
        }
        return Automation.isVungleAdRecent();
    }

    /**
     * True for the close controls this helper already trusts elsewhere, with the
     * corner test scaled to the real screen.
     *
     * The caller must pass the live screen box. Zero or negative values return
     * false rather than assuming one measured resolution: a fallback of
     * 1080x2400 made the same X invisible on a 720-wide phone.
     */
    static boolean isVerifiedTopRightClose(a.A node, int screenW, int screenH) {
        if (node == null || !node.h || !node.g
                || !HOST.equals(node.a) || node.c == null
                || screenW <= 0 || screenH <= 0) {
            return false;
        }
        String id = node.c.toLowerCase(Locale.ROOT);
        // MBridge WebView endcards (e.g. TikTok) render the DOM close button as
        // bare id="close" with clickable=false (JS handles touch events directly).
        boolean bareWebClose = id.equals("close");
        boolean named = bareWebClose || id.endsWith(":id/close")
                || id.endsWith(":id/mbridge_rl_playing_close");
        if (!named) return false;
        if (!node.f && !bareWebClose) return false;
        int w = node.k - node.i;
        int h = node.l - node.j;
        if (!closeSized(w, h, screenW, screenH, 15, 150)) return false;
        // Right-hand side of the screen, near the top. Expressed as a fraction so a
        // 1080-wide phone and a 1440-wide one both match; the measured shape sat at
        // x>=900 and y<=400 on 1080x2400, i.e. the right 17% and top 17%.
        return node.i >= screenW * 83 / 100 && node.j >= 0
                && node.l <= screenH * 17 / 100;
    }

    /**
     * Size gate in per-mille of the live screen, not fixed pixels.
     *
     * The measured close boxes are 44-100 px on a 1080-wide phone. A fixed
     * 18-150 px window rejects the same control on a 1440-wide phone, where it
     * scales to ~60-135 px, and accepts a tiny unrelated icon on a 720-wide one.
     */
    private static boolean closeSized(int w, int h, int screenW, int screenH,
                                      int minPermille, int maxPermille) {
        if (screenW <= 0 || screenH <= 0) return false;
        int minW = Math.max(10, screenW * minPermille / 1000);
        int minH = Math.max(10, screenH * minPermille / 1000);
        int maxW = screenW * maxPermille / 1000;
        int maxH = screenH * maxPermille / 1000;
        return w >= minW && w <= maxW && h >= minH && h <= maxH;
    }

    static synchronized void noteVungleAttemptForTest() {
        vungleCloseAttemptCount++;
    }

    static synchronized void noteVungleLateAttemptForTest() {
        vungleCloseAttemptCount++;
        lateCloseAttempted = true;
        lastAcceptedLateRetryAgeMs = VUNGLE_LATE_RETRY_MS;
    }

    static synchronized void noteAcceptedLateAttemptAtAgeForTest(long ageMs) {
        vungleCloseAttemptCount++;
        lateCloseAttempted = true;
        lastAcceptedLateRetryAgeMs = ageMs;
    }

    /** Pure state gate used by the runtime and regression tests. */
    static synchronized boolean secondaryActionEligible() {
        return primaryXDispatchAccepted && !secondaryXAttempted
                && vungleCloseAttemptCount > 0;
    }

    static synchronized void noteAcceptedPrimaryForTest() {
        vungleCloseAttemptCount++;
        primaryXDispatchAccepted = true;
        firstPrimaryAcceptedAtAgeMs = AdTimingPolicy.MIN_CLOSE_MS;
    }

    static synchronized void noteEarlyGestureForTest() {
        earlyGestureAttempted = true;
        earlyGestureDispatchAccepted = true;
    }

    static synchronized void requireLateGestureCompletionForTest() {
        lateGestureCompletionRequired = true;
        lateGestureExecutionCompleted = false;
    }

    static synchronized int gestureGenerationForTest() {
        return gestureGeneration;
    }

    /** Native gesture result, distinct from the SDK's actual screen return. */
    private static synchronized void onVungleTouchResult(boolean completed,
                                                         boolean lateRetry,
                                                         boolean secondary,
                                                         int generation) {
        if (generation != gestureGeneration) return;
        if (secondary) {
            secondaryDispatchAccepted = completed;
        } else if (lateRetry) {
            lateGestureExecutionCompleted = completed;
        } else {
            earlyGestureDispatchAccepted = completed;
        }
    }

    static void noteGestureResultForTest(boolean completed,
                                         boolean lateRetry,
                                         boolean secondary,
                                         int generation) {
        onVungleTouchResult(completed, lateRetry, secondary, generation);
    }

    static synchronized void noteRejectedEarlyGestureForTest() {
        earlyGestureAttempted = true;
        earlyGestureDispatchAccepted = false;
    }

    static synchronized void noteSecondaryAcceptedForTest() {
        secondaryXAttempted = true;
        secondaryDispatchAccepted = true;
        secondaryDispatchAgeMs = 70000L;
    }

    /** After the product-panel X has completed, one still-visible original
     * X may need one more physical close. Never touch an Install CTA or
     * repeatedly hammer the original button. */
    static synchronized boolean postSecondaryPrimaryEligible(long watchedMs,
                                                               int rewardSecondsLeft,
                                                               boolean secondaryVisible) {
        return secondaryXAttempted && secondaryDispatchAccepted
                && !postSecondaryPrimaryAttempted
                && !postSecondaryPrimaryDisabledForSession
                && secondaryDispatchAgeMs >= AdTimingPolicy.MIN_CLOSE_MS
                && watchedMs >= secondaryDispatchAgeMs + 3000L
                && watchedMs < VUNGLE_WATCH_LIMIT_MS
                && rewardSecondsLeft <= 0 && !Automation.rewardCountdownActive()
                && !secondaryVisible && primaryXDispatchAccepted;
    }

    static synchronized void notePostSecondaryPrimaryAttemptForTest() {
        postSecondaryPrimaryAttempted = true;
    }

    static synchronized void resetPostSecondaryPolicyForTest() {
        postSecondaryPrimaryPendingCredit = false;
        postSecondaryPrimaryDisabledForSession = false;
    }

    static synchronized void notePostSecondaryPendingForTest() {
        postSecondaryPrimaryPendingCredit = true;
    }

    static synchronized void cancelSecondaryTouchForTest() {
        secondaryDispatchAccepted = false;
    }

    static synchronized void markVungleRewardCountdownSeen() {
        rewardCountdownEverSeen = true;
        long age = Automation.currentAdElapsedMs();
        if (age >= 0L) {
            rewardCountdownLastSeenAgeMs = age;
        }
    }

    /** Test hook: a countdown seen at a known ad age. */
    static synchronized void markVungleRewardCountdownSeenAtAgeForTest(long ageMs) {
        rewardCountdownEverSeen = true;
        rewardCountdownLastSeenAgeMs = ageMs;
    }

    /**
     * True when no countdown is live and any countdown seen earlier is old.
     *
     * A sighting with no recorded age is treated as recent (blocked): the
     * conservative choice when the service could not read the ad age.
     */
    private static synchronized boolean countdownQuietLongEnough(long watchedMs) {
        if (!rewardCountdownEverSeen) {
            return true;
        }
        if (rewardCountdownLastSeenAgeMs < 0L) {
            return false;
        }
        return watchedMs - rewardCountdownLastSeenAgeMs >= VUNGLE_COUNTDOWN_QUIET_MS;
    }

    static synchronized void markVungleSecondarySeenForTest() {
        secondaryXEverSeen = true;
    }

    static synchronized void resetShortRecoveryPolicyForTest() {
        shortRecoveryEnabledForTests = true;
        shortRecoveryDisabledForSession = false;
        shortRecoveryPendingCredit = false;
    }

    /** Two accepted primary actions, a separate touch retry, and an expired
     * final-action grace are prerequisites for bounded recovery. A countdown
     * ever observed on this ad vetoes shortening even after it disappears.
     */
    static synchronized long exhaustedVungleDeadlineAgeMs() {
        if (!shortRecoveryEnabledForTests
                || shortRecoveryDisabledForSession || rewardCountdownEverSeen
                || secondaryXEverSeen || Automation.rewardCountdownActive()
                || !primaryXDispatchAccepted || !earlyGestureDispatchAccepted
                || (lateGestureCompletionRequired && !lateGestureExecutionCompleted)
                || !lateCloseAttempted || vungleCloseAttemptCount < 2
                || lastAcceptedLateRetryAgeMs < VUNGLE_LATE_RETRY_MS) {
            return -1L;
        }
        long deadlineAge = Math.max(VUNGLE_EXHAUSTED_FLOOR_MS,
                lastAcceptedLateRetryAgeMs + VUNGLE_POST_LATE_RETRY_GRACE_MS);
        return deadlineAge < VUNGLE_WATCH_LIMIT_MS ? deadlineAge : -1L;
    }

    /**
     * The only permitted automatic Back test. The true Samsung experiments
     * were at 130-134s, after a late >=118s touch completed on a stable
     * original X. No live reward countdown or product-panel X may exist; a
     * countdown seen long ago no longer vetoes Back (see
     * VUNGLE_COUNTDOWN_QUIET_MS).
     */
    static synchronized boolean verifiedOneBackEligible(long watchedMs,
                                                         int rewardSecondsLeft) {
        return !oneBackAttempted && !oneBackDisabledForSession
                && watchedMs >= VUNGLE_ONE_BACK_FLOOR_MS
                && watchedMs <= VUNGLE_ONE_BACK_CEILING_MS
                && lateCloseAttempted && lastAcceptedLateRetryAgeMs >= VUNGLE_LATE_RETRY_MS
                && watchedMs >= lastAcceptedLateRetryAgeMs + VUNGLE_ONE_BACK_LATE_GRACE_MS
                && vungleCloseAttemptCount >= 2 && primaryXDispatchAccepted
                && firstPrimaryAcceptedAtAgeMs >= AdTimingPolicy.MIN_CLOSE_MS
                && earlyGestureDispatchAccepted
                && lateGestureCompletionRequired && lateGestureExecutionCompleted
                && countdownQuietLongEnough(watchedMs)
                && !Automation.rewardCountdownActive()
                && rewardSecondsLeft < 0
                && !secondaryXEverSeen && !secondaryXAttempted
                && !postSecondaryPrimaryAttempted;
    }

    static synchronized void resetOneBackPolicyForTest() {
        oneBackPendingCredit = false;
        oneBackDisabledForSession = false;
        oneBackAttempted = false;
    }

    static synchronized void noteOneBackAcceptedForTest() {
        oneBackAttempted = true;
        oneBackPendingCredit = true;
    }

    /**
     * One Android BACK, only on a *LIVE*, unchanged original Vungle X, after
     * the native late gesture callback actually completed. The service's
     * t(1) wrapper rechecks the root package before performGlobalAction.
     * Android accepting BACK does not prove the SDK dismissed or paid.
     */
    public static boolean tryOneBackAfterStalledVungleX(List<a.A> nodes,
                                                        RewardAccessibilityService service,
                                                        long watchedMs) {
        if (nodes == null || service == null || !HOST.equals(service.o)
                || !Automation.isVungleCloseRecent()
                || !verifiedOneBackEligible(watchedMs,
                        AdCountdownProbe.fromSnapshot(nodes))) return false;
        int w;
        int h;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            w = dm.widthPixels;
            h = dm.heightPixels;
        } catch (RuntimeException ignored) {
            return false;
        }
        a.A primary = null;
        for (a.A node : nodes) {
            if (node == null || !HOST.equals(node.a)) continue;
            if (VUNGLE_SECONDARY_CLOSE.equals(node.c)
                    || "android-product-view-install-button".equals(node.c)) return false;
            if (!exactVungleClose(node, watchedMs, w, h)) continue;
            if (primary != null) return false;
            primary = node;
        }
        if (primary == null || !stableUndismissedPrimary(primary, watchedMs)
                || !actOnExactLiveNode(service, primary, w, h, false)) return false;
        synchronized (AdCloseController.class) {
            if (!verifiedOneBackEligible(watchedMs,
                    AdCountdownProbe.fromSnapshot(nodes))) return false;
            oneBackAttempted = true;
        }
        boolean queued = false;
        try {
            queued = service.t(AccessibilityService.GLOBAL_ACTION_BACK);
        } catch (RuntimeException ignored) { }
        synchronized (AdCloseController.class) {
            if (queued) {
                oneBackPendingCredit = true;
            } else {
                oneBackDisabledForSession = true;
            }
        }
        try {
            android.util.Log.i("TBHelper",
                    "event vungle_one_back_after_late_x {\"watchedMs\":" + watchedMs
                            + ",\"dispatchAccepted\":" + queued
                            + ",\"liveExactXVerified\":true"
                            + ",\"sdkDismissalConfirmed\":false"
                            + ",\"creditVerified\":false}");
        } catch (RuntimeException ignored) { }
        return queued;
    }

    /** The worker calls this only after reaching its ad-watch deadline. */
    public static synchronized void onExpiredWatchRecovery() {
        if (oneBackPendingCredit) {
            // If the original 160s bound was still reached, Back did not
            // yield a verified timely return. Disable further Back probes.
            oneBackDisabledForSession = true;
            try {
                android.util.Log.i("TBHelper",
                        "event vungle_one_back_failed_to_return {\"futureBackDisabled\":true}");
            } catch (RuntimeException ignored) { }
        }
        if (!exhaustedRecoverySelected || exhaustedVungleDeadlineAgeMs() < 0L) return;
        shortRecoveryPendingCredit = true;
        try {
            android.util.Log.i("TBHelper",
                    "event vungle_exhausted_recovery_started {\"requiresGoldVerification\":true}");
        } catch (RuntimeException ignored) { }
    }

    /** Fail-safe: restore the full 160s timeout if any shortened ad was unpaid. */
    public static synchronized void onRewardVerdict(boolean credited) {
        MBridgeSkipClose.onRewardVerdict(credited);
        if (oneBackPendingCredit) {
            oneBackPendingCredit = false;
            if (!credited) oneBackDisabledForSession = true;
            try {
                android.util.Log.i("TBHelper",
                        "event vungle_one_back_credit_checked {\"credited\":" + credited
                                + ",\"futureBackDisabled\":"
                                + oneBackDisabledForSession + "}");
            } catch (RuntimeException ignored) { }
        }
        // A non-credit after our new postroll follow-up is ambiguous, but
        // it is sufficient to disable this experimental touch pattern
        // for the remainder of the run. A future app launch gets a fresh
        // conservative session; no payment is ever assumed from touch alone.
        if (postSecondaryPrimaryPendingCredit) {
            postSecondaryPrimaryPendingCredit = false;
            if (!credited) postSecondaryPrimaryDisabledForSession = true;
            try {
                android.util.Log.i("TBHelper",
                        "event vungle_post_secondary_credit_checked {\"credited\":"
                        + credited + ",\"followupDisabled\":"
                        + postSecondaryPrimaryDisabledForSession + "}");
            } catch (RuntimeException ignored) { }
        }
        if (!shortRecoveryPendingCredit) return;
        shortRecoveryPendingCredit = false;
        if (!credited) shortRecoveryDisabledForSession = true;
        try {
            android.util.Log.i("TBHelper",
                    "event vungle_exhausted_recovery_credit_checked {\"credited\":"
                    + credited + ",\"fullTimeoutRestored\":"
                    + shortRecoveryDisabledForSession + "}");
        } catch (RuntimeException ignored) { }
    }

    /** A single touch-style retry of the SAME exact X when node-click did not
     * dismiss it. Never acts before the normal minimum or during a visible
     * unfinished reward countdown. The 118s last-resort action stays intact.
     */
    static synchronized boolean earlyGestureEligible(long watchedMs, int rewardSecondsLeft) {
        return primaryXDispatchAccepted && firstPrimaryAcceptedAtAgeMs >= AdTimingPolicy.MIN_CLOSE_MS
                && !earlyGestureAttempted && !secondaryXAttempted
                && rewardSecondsLeft <= 0 && watchedMs >= AdTimingPolicy.MIN_CLOSE_MS
                && watchedMs >= firstPrimaryAcceptedAtAgeMs + EARLY_GESTURE_AFTER_FIRST_MS
                && watchedMs < VUNGLE_LATE_RETRY_MS;
    }

    /** Confirm the same primary X persisted across two post-click scans. */
    static synchronized boolean stableUndismissedPrimary(a.A primary, long ageMs) {
        if (primary == null || ageMs < 0L) {
            unchangedPrimaryFirstSeenAgeMs = -1L;
            unchangedPrimaryX = unchangedPrimaryY = -1;
            return false;
        }
        int x = primary.a();
        int y = primary.b();
        if (unchangedPrimaryFirstSeenAgeMs < 0L
                || ageMs < unchangedPrimaryFirstSeenAgeMs
                || Math.abs(x - unchangedPrimaryX) > 6
                || Math.abs(y - unchangedPrimaryY) > 6) {
            unchangedPrimaryFirstSeenAgeMs = ageMs;
            unchangedPrimaryX = x;
            unchangedPrimaryY = y;
            return false;
        }
        return ageMs - unchangedPrimaryFirstSeenAgeMs >= SECONDARY_STABILITY_MS;
    }

    static boolean exactVungleClose(a.A node, long watchedMs,
                                    int screenW, int screenH) {
        if (node == null || watchedMs < AdTimingPolicy.MIN_CLOSE_MS
                || screenW <= 0 || screenH <= 0) return false;
        if (!node.h || !node.g || !node.f || !HOST.equals(node.a)) return false;
        String id = node.c == null ? "" : node.c.toLowerCase(Locale.ROOT);
        if (!(id.equals(VUNGLE_CLOSE) || id.endsWith(":id/" + VUNGLE_CLOSE))) {
            return false;
        }
        int width = node.k - node.i;
        int height = node.l - node.j;
        if (width < 18 || width > 180 || height < 18 || height > 180) return false;
        int x = node.a();
        int y = node.b();
        return x >= screenW * 7 / 10 && x <= screenW
                && y >= 0 && y <= screenH / 4;
    }

    /** A barely-there but positively identified Vungle ad with the reward
     * countdown gone and the close X live. Two consecutive snapshots must agree
     * so a transient re-render cannot be mistaken for an expired countdown.
     *
     * Measured 2026-11-24: across 158 Vungle X sightings in 14 logs, the X was
     * never present while the countdown was positive. The SDK's own
     * `rewardGranted` fired 4.2-44.7s after ad start (mean 22.4s), always before
     * the 45s gate. This path therefore skips the gate for Vungle only.
     */
    private static boolean vungleCountdownGoneX;
    private static long vungleCountdownGoneFirstAgeMs = -1L;
    private static boolean rewardEarlyCloseAttempted;

    static synchronized void resetCountdownGoneSignal() {
        vungleCountdownGoneX = false;
        vungleCountdownGoneFirstAgeMs = -1L;
        rewardEarlyCloseAttempted = false;
        everSawVungleCountdownThisAd = false;
    }

    /**
     * Two-snapshot confirmation that the Vungle countdown has finished and the
     * exact X is live. Pure state machine so it can be unit tested.
     */
    static synchronized boolean stableCountdownGone(long watchedMs,
                                                     boolean countdownVisible,
                                                     boolean exactXVisible) {
        if (watchedMs < 0L || countdownVisible || !exactXVisible) {
            vungleCountdownGoneX = false;
            vungleCountdownGoneFirstAgeMs = -1L;
            return false;
        }
        if (!vungleCountdownGoneX || watchedMs < vungleCountdownGoneFirstAgeMs) {
            vungleCountdownGoneX = true;
            vungleCountdownGoneFirstAgeMs = watchedMs;
            return false;
        }
        return watchedMs - vungleCountdownGoneFirstAgeMs >= SECONDARY_STABILITY_MS;
    }

    /** Exposed for tests: is the reward-early-close signal armed? */
    static synchronized boolean countdownGoneSignalArmed() {
        return vungleCountdownGoneX;
    }

    /**
     * Vungle only: the reward countdown was OBSERVED and has now disappeared,
     * with the exact X live.
     *
     * This is the precise reward signal. MRAID/accessibility capture on
     * 2026-11-24 showed the tree has exactly two Vungle states:
     *
     *   countdown, video_0, watermark      -> still playing
     *   close-or-skip-button, video_0, ... -> video ended, X live
     *
     * `countdown` and `close-or-skip-button` never coexisted (0 of 158 X
     * sightings). The switch happened 4.2s after the SDK logged
     * `rewardGranted` in the one capture where both were recorded.
     *
     * Requiring "seen then gone" rather than merely "absent" matters: a Vungle
     * creative with no countdown at all would otherwise look eligible from the
     * first second. Two consecutive agreeing snapshots still guard a transient
     * re-render.
     */
    /**
     * Pure state machine for the countdown-expired signal, testable without the
     * runtime Vungle markers that {@link #rewardEarlyCloseEligible} also checks.
     */
    static synchronized boolean countdownExpiredSignal(long watchedMs,
                                                        boolean countdownVisible,
                                                        boolean exactXVisible) {
        if (countdownVisible || !exactXVisible) {
            if (countdownVisible) everSawVungleCountdownThisAd = true;
            stableCountdownGone(watchedMs, countdownVisible, exactXVisible);
            return false;
        }
        if (!everSawVungleCountdownThisAd) return false;
        return stableCountdownGone(watchedMs, false, true);
    }

    /**
     * Runtime gate around {@link #countdownExpiredSignal}: additionally requires
     * that this ad is a positively identified Vungle one.
     */
    static synchronized boolean rewardEarlyCloseEligible(long watchedMs,
                                                          boolean countdownVisible,
                                                          boolean exactXVisible) {
        if (!Automation.isVungleCloseRecent()) return false;
        return countdownExpiredSignal(watchedMs, countdownVisible, exactXVisible);
    }

    // Per-ad memory: was a Vungle reward countdown ever on screen?
    private static boolean everSawVungleCountdownThisAd;

    // Floor for the reward-earned path. Deliberately low: the real guard is
    // "a countdown was observed and has now gone", not elapsed time. Measured
    // 2026-11-24, the shortest Vungle creative was 7.8s and its countdown had
    // expired by 6.1s, so a fixed 30s floor would waste 24s on it. Keep only
    // enough of a floor to let the ad actually start.
    static final long COUNTDOWN_EARLY_FLOOR_MS = 5000L;

    /** MBridge ImageView close control; excludes CTA and wide artwork. */
    static boolean exactMBridgePlayingClose(a.A node, long watchedMs,
                                            int screenW, int screenH) {
        if (node == null || watchedMs < AdTimingPolicy.MIN_CLOSE_MS
                || screenW <= 0 || screenH <= 0) return false;
        if (!node.h || !node.g || !node.f || !HOST.equals(node.a)
                || !"android.widget.ImageView".equals(node.b)
                || !MBRIDGE_PLAYING_CLOSE.equals(node.c)) return false;
        int width = node.k - node.i;
        int height = node.l - node.j;
        int x = node.a();
        int y = node.b();
        return width >= 18 && width <= 150 && height >= 18 && height <= 150
                && x >= screenW * 8 / 10 && x <= screenW
                && y >= 0 && y <= screenH * 3 / 10;
    }

    /**
     * Samsung captured a second real X: android-product-view-close-button at
     * [984,274][1029,319]. It is NOT the `Install` CTA.
     * A product panel may replace its primary X, so accept either the original
     * verified close or the exact product-panel Install anchor (never clicked).
     * We still require the first verified X action and a stable second X at
     * the call site. This search is read-only.
     */
    static a.A verifiedSecondaryCandidate(List<a.A> nodes, long watchedMs,
                                           int screenW, int screenH) {
        if (nodes == null || watchedMs < AdTimingPolicy.MIN_CLOSE_MS
                || watchedMs > VUNGLE_WATCH_LIMIT_MS || screenW < 400 || screenH < 600) {
            return null;
        }
        // An explicit reward countdown means the ad is still earning credit.
        if (AdCountdownProbe.fromSnapshot(nodes) > 0) return null;
        boolean originalX = false;
        boolean productPanelAnchor = false;
        a.A candidate = null;
        for (a.A node : nodes) {
            if (node == null || !node.h || !node.g || !HOST.equals(node.a)) continue;
            if (exactVungleClose(node, watchedMs, screenW, screenH)) originalX = true;
            if ("android-product-view-install-button".equals(node.c)
                    && "android.widget.Button".equals(node.b)) {
                productPanelAnchor = true;
            }
            if (!VUNGLE_SECONDARY_CLOSE.equals(node.c) || !node.f
                    || !"android.widget.Button".equals(node.b)) continue;
            int width = node.k - node.i;
            int height = node.l - node.j;
            int x = node.a();
            int y = node.b();
            if (width < 18 || width > 90 || height < 18 || height > 90) continue;
            if (x < screenW * 85 / 100 || x > screenW
                    || y < screenH / 10 || y > screenH / 5) continue;
            if (candidate != null) return null;
            candidate = node;
        }
        return originalX || productPanelAnchor ? candidate : null;
    }

    /** Deterministic two-snapshot second-X confirmation, no extra Android reads. */
    static synchronized boolean stableSecondaryX(a.A second, long ageMs) {
        if (second == null || ageMs < 0L) {
            secondaryFirstObservedAtAgeMs = -1L;
            secondaryFirstX = -1;
            secondaryFirstY = -1;
            return false;
        }
        int x = second.a();
        int y = second.b();
        if (secondaryFirstObservedAtAgeMs < 0L
                || ageMs < secondaryFirstObservedAtAgeMs
                || Math.abs(x - secondaryFirstX) > 6
                || Math.abs(y - secondaryFirstY) > 6) {
            secondaryFirstObservedAtAgeMs = ageMs;
            secondaryFirstX = x;
            secondaryFirstY = y;
            return false;
        }
        return ageMs - secondaryFirstObservedAtAgeMs >= SECONDARY_STABILITY_MS;
    }

    private static boolean matchesLiveNode(AccessibilityNodeInfo live,
                                          a.A observed, int screenW, int screenH) {
        if (live == null || !live.isVisibleToUser() || !live.isEnabled()
                || !live.isClickable()) return false;
        CharSequence pkg = live.getPackageName();
        if (pkg == null || !HOST.contentEquals(pkg)) return false;
        String id = live.getViewIdResourceName();
        if (id == null) return false;
        boolean primary = id.equals(VUNGLE_CLOSE)
                || id.endsWith(":id/" + VUNGLE_CLOSE);
        boolean secondary = id.equals(VUNGLE_SECONDARY_CLOSE);
        boolean mbridge = MBRIDGE_PLAYING_CLOSE.equals(id);
        if (!(primary || secondary || mbridge)) return false;
        if (observed.c == null) return false;
        boolean observedPrimary = observed.c.equals(VUNGLE_CLOSE)
                || observed.c.endsWith(":id/" + VUNGLE_CLOSE);
        if (primary != observedPrimary
                || (secondary && !observed.c.equals(VUNGLE_SECONDARY_CLOSE))
                || (mbridge && !observed.c.equals(MBRIDGE_PLAYING_CLOSE))) return false;
        if (mbridge) {
            CharSequence cls = live.getClassName();
            if (cls == null || !"android.widget.ImageView".contentEquals(cls)) return false;
        }
        Rect bounds = new Rect();
        live.getBoundsInScreen(bounds);
        if (bounds.isEmpty()) return false;
        int x = bounds.centerX();
        int y = bounds.centerY();
        int width = bounds.width();
        int height = bounds.height();
        boolean location = mbridge
                ? width >= 18 && width <= 150 && height >= 18 && height <= 150
                  && x >= screenW * 8 / 10 && x <= screenW
                  && y >= 0 && y <= screenH * 3 / 10
                : primary
                ? width >= 18 && width <= 180 && height >= 18 && height <= 180
                  && x >= screenW * 7 / 10 && x <= screenW
                  && y >= 0 && y <= screenH / 4
                : width >= 18 && width <= 90 && height >= 18 && height <= 90
                  && x >= screenW * 85 / 100 && x <= screenW
                  && y >= screenH / 10 && y <= screenH / 5;
        return location && Math.abs(x - observed.a()) <= 28
                && Math.abs(y - observed.b()) <= 28;
    }

    private static boolean actOnExactLiveNode(RewardAccessibilityService service,
                                               a.A observed, int w, int h,
                                               boolean dispatchClick) {
        AccessibilityNodeInfo root = service.getRootInActiveWindow();
        if (root == null) return false;
        ArrayDeque<AccessibilityNodeInfo> queue = new ArrayDeque<>();
        queue.add(root);
        int visited = 0;
        boolean actionDispatched = false;
        try {
            while (!queue.isEmpty() && visited++ < 128) {
                AccessibilityNodeInfo current = queue.removeFirst();
                try {
                    if (!actionDispatched && matchesLiveNode(current, observed, w, h)) {
                        actionDispatched = !dispatchClick || current.performAction(
                                AccessibilityNodeInfo.ACTION_CLICK);
                    }
                    if (!actionDispatched) {
                        int count = Math.min(current.getChildCount(), 48);
                        for (int index = 0; index < count && queue.size() < 128; index++) {
                            AccessibilityNodeInfo child = current.getChild(index);
                            if (child != null) queue.add(child);
                        }
                    }
                } finally {
                    try { current.recycle(); } catch (RuntimeException ignored) { }
                }
                if (actionDispatched) break;
            }
        } catch (RuntimeException ignored) {
            actionDispatched = false;
        } finally {
            while (!queue.isEmpty()) {
                try { queue.removeFirst().recycle(); } catch (RuntimeException ignored) { }
            }
        }
        if (actionDispatched && dispatchClick) {
            showTapMarker(service, observed);
        }
        return actionDispatched;
    }

    /**
     * Shows the tap marker for node clicks and gestures, not only coordinate taps.
     *
     * MEASURED 2026-12-10, user report:
     *
     *     fail 광고를 방금 한편보고 있었는데 계속 x가 떠있어도 클릭안하던데
     *
     * The helper had already clicked the Vungle X at 69 s and 120 s through
     * ACTION_CLICK and a dispatched gesture. Both paths bypass `tapBlind`/`m()`,
     * which were the only places that drew TouchMarker, so the screen showed no
     * tap at all. The user reasonably concluded nothing was being clicked. Every
     * accepted close action now leaves the same 0.5 s marker.
     */
    private static void showTapMarker(RewardAccessibilityService service, a.A observed) {
        try {
            TouchMarker.show(service, observed.a(), observed.b());
            Automation.hideTouchMarkerAfterDelay();
        } catch (RuntimeException ignored) {
            // A missing marker must never disturb the close.
        }
    }

    private static boolean clickExactLiveNode(RewardAccessibilityService service,
                                               a.A observed, int w, int h) {
        return actOnExactLiveNode(service, observed, w, h, true);
    }

    /** A touch-like 150ms gesture, only on the verified LIVE Vungle close X. */
    private static boolean dispatchVerifiedLateGesture(RewardAccessibilityService service,
                                                        a.A observed, int w, int h,
                                                        boolean lateRetry,
                                                        boolean postSecondary) {
        if (!actOnExactLiveNode(service, observed, w, h, false)) return false;
        try {
            Path path = new Path();
            path.moveTo(observed.a(), observed.b());
            GestureDescription gesture = new GestureDescription.Builder()
                    .addStroke(new GestureDescription.StrokeDescription(path, 0L, 150L))
                    .build();
            // IMPORTANT: dispatchGesture() returning true means Android QUEUED
            // the request, not that any MotionEvent reached the SDK, nor that
            // the ad dismissed. The SDK-6.12.1 root-cause study needs the
            // actual delivery callback, which was missing in v0.9.201.
            final String control = observed.c != null
                    && observed.c.equals(VUNGLE_SECONDARY_CLOSE)
                    ? "secondary_x" : "primary_x";
            final boolean secondary = "secondary_x".equals(control);
            final String phase = postSecondary ? "post_secondary_primary"
                    : lateRetry ? "late" : secondary ? "secondary" : "early";
            final int generation;
            synchronized (AdCloseController.class) {
                generation = gestureGeneration;
                if (lateRetry) {
                    lateGestureCompletionRequired = true;
                    lateGestureExecutionCompleted = false;
                }
            }
            AccessibilityService.GestureResultCallback callback =
                    new AccessibilityService.GestureResultCallback() {
                @Override
                public void onCompleted(GestureDescription description) {
                    if (!postSecondary) {
                        onVungleTouchResult(true, lateRetry, secondary, generation);
                    }
                    android.util.Log.i("TBHelper", "event vungle_touch_delivery "
                            + "{\"result\":\"completed\",\"control\":\""
                            + control + "\",\"phase\":\""
                            + phase
                            + "\",\"sdkDismissalConfirmed\":false}");
                }

                @Override
                public void onCancelled(GestureDescription description) {
                    if (postSecondary) {
                        synchronized (AdCloseController.class) {
                            if (generation == gestureGeneration) {
                                postSecondaryPrimaryDisabledForSession = true;
                            }
                        }
                    } else {
                        onVungleTouchResult(false, lateRetry, secondary, generation);
                    }
                    android.util.Log.i("TBHelper", "event vungle_touch_delivery "
                            + "{\"result\":\"cancelled\",\"control\":\""
                            + control + "\",\"phase\":\""
                            + phase
                            + "\",\"sdkDismissalConfirmed\":false}");
                }
            };
            boolean queued = service.dispatchGesture(gesture, callback, null);
            if (queued) {
                showTapMarker(service, observed);
            }
            if (!queued && postSecondary) {
                synchronized (AdCloseController.class) {
                    if (generation == gestureGeneration) {
                        postSecondaryPrimaryDisabledForSession = true;
                    }
                }
            }
            if (!queued && lateRetry) {
                synchronized (AdCloseController.class) {
                    if (generation == gestureGeneration) {
                        lateGestureCompletionRequired = false;
                    }
                }
            }
            return queued;
        } catch (RuntimeException ignored) {
            if (lateRetry) {
                synchronized (AdCloseController.class) {
                    lateGestureCompletionRequired = false;
                }
            }
            return false;
        }
    }

    /**
     * One extra, positively verified *original* X after the second-stage
     * product-panel X is no longer on screen. The old policy blocked this
     * action forever once the secondary click had completed, even if its
     * dismissal returned the underlying primary X. Only an unchanged
     * exact X in two different snapshots is eligible; the action is never
     * repeated, never tries Install, and retains the normal reward gates.
     */
    private static boolean tryPostSecondaryPrimary(List<a.A> nodes,
                                                   RewardAccessibilityService service,
                                                   long watchedMs) {
        int w;
        int h;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            w = dm.widthPixels;
            h = dm.heightPixels;
        } catch (RuntimeException ignored) {
            return false;
        }
        int rewardSecondsLeft = AdCountdownProbe.fromSnapshot(nodes);
        boolean secondaryVisible = false;
        a.A primary = null;
        for (a.A node : nodes) {
            if (node == null || !HOST.equals(node.a) || !node.h) continue;
            if (VUNGLE_SECONDARY_CLOSE.equals(node.c)) secondaryVisible = true;
            if (!exactVungleClose(node, watchedMs, w, h)) continue;
            if (primary != null) {
                stableUndismissedPrimary(null, watchedMs);
                return false; // More than one matching X is ambiguous.
            }
            primary = node;
        }
        if (!postSecondaryPrimaryEligible(watchedMs, rewardSecondsLeft, secondaryVisible)
                || primary == null) {
            stableUndismissedPrimary(null, watchedMs);
            return false;
        }
        if (!stableUndismissedPrimary(primary, watchedMs)) return false;
        if (!VunglePixelGate.allowPrimaryXTouch(service, primary, watchedMs)) {
            return false;
        }
        synchronized (AdCloseController.class) {
            if (!postSecondaryPrimaryEligible(watchedMs, rewardSecondsLeft, secondaryVisible)) {
                return false;
            }
            postSecondaryPrimaryAttempted = true;
        }
        // The first ACTION_CLICK did not close this creative. Try a single
        // real 150ms touch on the re-verified live primary X and use the
        // Android callback for delivery diagnosis; this is NOT evidence of
        // SDK dismissal.
        boolean accepted = dispatchVerifiedLateGesture(service, primary, w, h,
                false, true);
        if (accepted) {
            synchronized (AdCloseController.class) {
                postSecondaryPrimaryPendingCredit = true;
            }
        }
        try {
            android.util.Log.i("TBHelper",
                    "event vungle_post_secondary_primary_retry {\"watchedMs\":"
                    + watchedMs + ",\"resourceId\":\"close-or-skip-button\""
                    + ",\"secondaryDisappeared\":true"
                    + ",\"dispatchAccepted\":" + accepted
                    + ",\"dismissalConfirmed\":false}");
        } catch (RuntimeException ignored) { }
        return accepted;
    }

    /**
     * Only the real, second-stage Vungle install-panel X may be touched.
     * Act as soon as the post-ad product-panel X is present and stable after
     * an accepted primary X, not only after the 118s late retry. Some creatives
     * require two different X controls to finish; waiting for the late retry
     * when the second X already exists wastes time. Exact LIVE-node validation
     * still guards the action.
     * This is never invoked on another SDK or an install/purchase CTA.
     */
    public static boolean tryCloseSecondaryPanel(List<a.A> nodes,
                                                  RewardAccessibilityService service,
                                                  long watchedMs) {
        if (nodes == null || service == null || !HOST.equals(service.o)
                || !Automation.isVungleCloseRecent()) return false;
        if (AdCountdownProbe.fromSnapshot(nodes) >= 0) {
            markVungleRewardCountdownSeen();
        }
        // Once Android has actually completed the second X touch, check
        // whether the product panel disappeared and the original primary
        // X returned. The generic close loop stays deferred; only this
        // bounded, two-snapshot verified path may act on it once.
        boolean secondaryAlreadyAttempted;
        synchronized (AdCloseController.class) {
            secondaryAlreadyAttempted = secondaryXAttempted;
        }
        if (secondaryAlreadyAttempted) {
            return tryPostSecondaryPrimary(nodes, service, watchedMs);
        }
        if (!secondaryActionEligible()) return false;
        a.A second = null;
        a.A primary = null;
        int w;
        int h;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            w = dm.widthPixels;
            h = dm.heightPixels;
            second = verifiedSecondaryCandidate(nodes, watchedMs, w, h);
            if (second != null) {
                synchronized (AdCloseController.class) {
                    secondaryXEverSeen = true;
                }
            }
            for (a.A node : nodes) {
                if (exactVungleClose(node, watchedMs, w, h)) {
                    if (primary != null) {
                        primary = null; // ambiguous primary; do not infer it
                        break;
                    }
                    primary = node;
                }
            }
        } catch (RuntimeException ignored) {
            return false;
        }
        if (second == null) {
            stableSecondaryX(null, watchedMs);
            boolean sameStableX = stableUndismissedPrimary(primary, watchedMs);
            int rewardSeconds = AdCountdownProbe.fromSnapshot(nodes);
            // Some ads ignore ACTION_CLICK yet accept a physical touch.
            // Only the unchanged exact original X is eligible, once, after
            // >=2.5s, and only when no visible reward countdown remains.
            if (!sameStableX || !earlyGestureEligible(watchedMs, rewardSeconds)) {
                return false;
            }
            if (!VunglePixelGate.allowPrimaryXTouch(service, primary, watchedMs)) {
                return false;
            }
            synchronized (AdCloseController.class) {
                if (earlyGestureAttempted) return false;
                earlyGestureAttempted = true;
            }
            boolean gestureAccepted = dispatchVerifiedLateGesture(service, primary, w, h,
                    false, false);
            android.util.Log.i("TBHelper", "event vungle_early_finger_gesture {\"watchedMs\":"
                    + watchedMs + ",\"dispatchAccepted\":" + gestureAccepted
                    + ",\"sameVerifiedX\":true,\"dismissalConfirmed\":false}");
            return gestureAccepted;
        }
        stableUndismissedPrimary(null, watchedMs);
        if (!stableSecondaryX(second, watchedMs)) return false;
        synchronized (AdCloseController.class) {
            if (secondaryXAttempted) return false;
            secondaryXAttempted = true;
        }
        boolean accepted = dispatchVerifiedLateGesture(service, second, w, h,
                false, false);
        synchronized (AdCloseController.class) {
            if (accepted) secondaryDispatchAgeMs = watchedMs;
        }
        try {
            android.util.Log.i("TBHelper", "event vungle_secondary_close_dispatch {\"watchedMs\":"
                    + watchedMs + ",\"resourceId\":\"android-product-view-close-button\""
                    + ",\"centerX\":" + second.a() + ",\"centerY\":" + second.b()
                    + ",\"dispatchAccepted\":" + accepted
                    + ",\"dismissalConfirmed\":false}");
        } catch (RuntimeException ignored) { }
        return accepted;
    }

    /**
     * Vungle reward-earned fast path, called by `La/t;->tryCloseEndcardImageX()`
     * BEFORE its 45s gate check.
     *
     * The SDK sets `rewardGranted` 4.2-44.7s after ad start (measured
     * 2026-11-24); waiting for a fixed gate therefore stalls 20-160s past the
     * point where the reward is already secured. This method closes early only
     * when the tree itself says the ad is finished earning:
     *
     *  - the positively identified Vungle X is live right now,
     *  - a `countdown`-id node was seen on this ad and has now disappeared
     *    (verified across two snapshots), and
     *  - the pixel gate does not report an unrendered X.
     *
     * Requiring the countdown to have been *observed* is what makes this safe on
     * a creative that never shows one: those are left to the normal gate.
     *
     * Returns false for every other ad family and for every condition above
     * that is not met, leaving the caller's normal gate path untouched.
     */
    public static boolean tryVungleRewardEarlyClose(RewardAccessibilityService service,
                                                     long watchedMs) {
        if (service == null || watchedMs < COUNTDOWN_EARLY_FLOOR_MS
                || !HOST.equals(service.o)
                || !Automation.isVungleCloseRecent()) return false;
        List<a.A> nodes;
        try {
            nodes = service.F();
        } catch (RuntimeException ignored) {
            return false;
        }
        if (nodes == null || nodes.isEmpty()) return false;
        int w;
        int h;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            w = dm.widthPixels;
            h = dm.heightPixels;
        } catch (RuntimeException ignored) {
            return false;
        }
        // Exactly one verified primary X, never ambiguous.
        a.A primary = null;
        for (a.A node : nodes) {
            if (node == null || !HOST.equals(node.a)) continue;
            if (!exactVungleClose(node, AdTimingPolicy.MIN_CLOSE_MS, w, h)
                    && !exactVungleCloseIgnoringAge(node, w, h)) continue;
            if (primary != null) return false;
            primary = node;
        }
        if (primary == null) {
            // No live X: still record a visible countdown so the memory arms.
            countdownExpiredSignal(watchedMs,
                    AdCountdownProbe.vungleCountdownVisible(nodes), false);
            return false;
        }
        boolean countdownVisible = AdCountdownProbe.vungleCountdownVisible(nodes);
        // Always let the state machine see the current countdown flag: when it is
        // true this arms `everSawVungleCountdownThisAd`, which is the precondition
        // for ever treating its later absence as "expired". Returning early here
        // left that memory permanently false and the whole path dead (0.9.225
        // live run: X at 15.5s, early close never fired).
        if (!rewardEarlyCloseEligible(watchedMs, countdownVisible, true)) return false;
        // One attempt per ad. A dispatched ACTION_CLICK is not proof the SDK
        // closed: live 0.9.223 round 2 accepted the click and the ad stayed up,
        // so the next scan fired again 2s later and repeated 82 times. The
        // normal gate path still owns later retries.
        synchronized (AdCloseController.class) {
            if (rewardEarlyCloseAttempted) return false;
            rewardEarlyCloseAttempted = true;
        }
        if (!VunglePixelGate.allowPrimaryXTouch(service, primary, watchedMs)) return false;
        boolean accepted = clickExactLiveNode(service, primary, w, h);
        if (!accepted) return false;
        synchronized (AdCloseController.class) {
            vungleCloseAttemptCount++;
            primaryXDispatchAccepted = true;
            if (firstPrimaryAcceptedAtAgeMs < 0L) firstPrimaryAcceptedAtAgeMs = watchedMs;
        }
        try {
            android.util.Log.i("TBHelper",
                    "event vungle_reward_early_close {\"watchedMs\":" + watchedMs
                    + ",\"countdownVisible\":false,\"gateBypassed\":true"
                    + ",\"dispatchConfirmed\":false}");
        } catch (RuntimeException ignored) { }
        return true;
    }

    /** Same shape test as {@link #exactVungleClose} without the age floor. */
    static boolean exactVungleCloseIgnoringAge(a.A node, int screenW, int screenH) {
        if (node == null || screenW <= 0 || screenH <= 0) return false;
        if (!node.h || !node.g || !node.f || !HOST.equals(node.a)) return false;
        String id = node.c == null ? "" : node.c.toLowerCase(Locale.ROOT);
        if (!(id.equals(VUNGLE_CLOSE) || id.endsWith(":id/" + VUNGLE_CLOSE))) return false;
        int width = node.k - node.i;
        int height = node.l - node.j;
        if (width < 18 || width > 180 || height < 18 || height > 180) return false;
        int x = node.a();
        int y = node.b();
        return x >= screenW * 7 / 10 && x <= screenW
                && y >= 0 && y <= screenH / 4;
    }

    /** Called by existing close candidate path. Fallback is the original J(). */
    public static boolean tapVerifiedClose(RewardAccessibilityService service,
                                          a.A observed, long watchedMs) {
        if (service == null || observed == null) return false;
        // The worker's Vungle branch reports the verdict through a no-argument
        // Automation call (its registers are all live there), so the service must
        // be remembered before that point.
        Automation.rememberService(service);
        if (guardVungleSecondaryFromGenericTap(observed)) {
            if (logSecondarySuppressionOnce()) {
                android.util.Log.i("TBHelper",
                        "event vungle_generic_secondary_tap_suppressed {\"safeSpecializedPath\":true}");
            }
            return false;
        }
        boolean exact = false;
        boolean accepted = false;
        boolean usedLateGesture = false;
        boolean lateFingerAccepted = false;
        try {
            DisplayMetrics dm = service.getResources().getDisplayMetrics();
            // Age-independent shape test first: a Vungle X that satisfies the
            // reward-earned conditions must not be rejected by the 45s gate.
            // `exact` below still enforces the gate for every other path.
            boolean shapeOk = exactVungleCloseIgnoringAge(observed,
                    dm.widthPixels, dm.heightPixels);
            if (shapeOk && watchedMs < AdTimingPolicy.MIN_CLOSE_MS) {
                List<a.A> fresh = null;
                try {
                    fresh = service.F();
                } catch (RuntimeException ignored) { }
                boolean cd = fresh != null && AdCountdownProbe.vungleCountdownVisible(fresh);
                if (rewardEarlyCloseEligible(watchedMs, cd, true)) {
                    synchronized (AdCloseController.class) {
                        // One attempt per ad: an accepted ACTION_CLICK is not
                        // proof the SDK closed (0.9.223 repeated 166 times).
                        if (rewardEarlyCloseAttempted) return false;
                        rewardEarlyCloseAttempted = true;
                    }
                    boolean earlyClick = clickExactLiveNode(service, observed,
                            dm.widthPixels, dm.heightPixels);
                    if (earlyClick) {
                        synchronized (AdCloseController.class) {
                            vungleCloseAttemptCount++;
                            primaryXDispatchAccepted = true;
                            if (firstPrimaryAcceptedAtAgeMs < 0L) {
                                firstPrimaryAcceptedAtAgeMs = watchedMs;
                            }
                        }
                        try {
                            android.util.Log.i("TBHelper",
                                    "event vungle_reward_early_close {\"watchedMs\":"
                                    + watchedMs + ",\"path\":\"tap_verified\""
                                    + ",\"countdownVisible\":false"
                                    + ",\"gateBypassed\":true"
                                    + ",\"dispatchConfirmed\":false}");
                        } catch (RuntimeException ignored) { }
                        return true;
                    }
                }
            }
            exact = exactVungleClose(observed, watchedMs, dm.widthPixels, dm.heightPixels);
            if (!exact && exactMBridgePlayingClose(observed, watchedMs,
                    dm.widthPixels, dm.heightPixels)) {
                boolean nodeActionAccepted = clickExactLiveNode(service, observed,
                        dm.widthPixels, dm.heightPixels);
                // A rejected node click is not necessarily proof that the
                // screen did not change. Reconfirm this exact live X before
                // falling back to one normal coordinate gesture.
                boolean gestureFallback = !nodeActionAccepted
                        && actOnExactLiveNode(service, observed, dm.widthPixels,
                                dm.heightPixels, false);
                boolean result = nodeActionAccepted
                        || (gestureFallback && service.J(observed));
                android.util.Log.i("TBHelper",
                        "event mbridge_verified_close_attempt {\"watchedMs\":"
                        + watchedMs + ",\"nodeActionAccepted\":" + nodeActionAccepted
                        + ",\"gestureFallback\":" + gestureFallback
                        + ",\"dispatchAccepted\":" + result
                        + ",\"dismissalConfirmed\":false}");
                return result;
            }
            if (exact) {
                // Vungle-only reward-earned path. The countdown marker is read
                // from a fresh tree snapshot, so this does not depend on a
                // guessed duration. Two snapshots must agree.
                boolean countdownVisible = true;
                try {
                    List<a.A> fresh = service.F();
                    if (fresh != null) {
                        countdownVisible = AdCountdownProbe.vungleCountdownVisible(fresh);
                    }
                } catch (RuntimeException ignored) {
                    // Unreadable tree: leave the countdown flag pessimistic.
                }
                if (rewardEarlyCloseEligible(watchedMs, countdownVisible, true)) {
                    boolean earlyAccepted = clickExactLiveNode(service, observed,
                            dm.widthPixels, dm.heightPixels);
                    if (earlyAccepted) {
                        synchronized (AdCloseController.class) {
                            vungleCloseAttemptCount++;
                            primaryXDispatchAccepted = true;
                            if (firstPrimaryAcceptedAtAgeMs < 0L) {
                                firstPrimaryAcceptedAtAgeMs = watchedMs;
                            }
                        }
                        try {
                            android.util.Log.i("TBHelper",
                                    "event vungle_countdown_gone_close {\"watchedMs\":"
                                    + watchedMs + ",\"countdownVisible\":false"
                                    + ",\"gateBypassed\":true"
                                    + ",\"dispatchConfirmed\":false}");
                        } catch (RuntimeException ignored) { }
                        return true;
                    }
                }
                if (!VunglePixelGate.allowPrimaryXTouch(service, observed, watchedMs)) {
                    // An accessible but uniformly dark, non-rendered X is
                    // not counted as an attempted close. Retry a screenshot
                    // after >=5s while keeping the original safe reward gate.
                    return false;
                }
                if (watchedMs >= VUNGLE_LATE_RETRY_MS) {
                    usedLateGesture = true;
                    lateFingerAccepted = dispatchVerifiedLateGesture(service, observed,
                            dm.widthPixels, dm.heightPixels, true, false);
                    accepted = lateFingerAccepted;
                }
                if (!accepted) {
                    accepted = clickExactLiveNode(service, observed,
                            dm.widthPixels, dm.heightPixels);
                }
            }
        } catch (RuntimeException ignored) {
            // Fail closed on an unfamiliar window and retain the old tap path.
            accepted = false;
        }
        if (!exact) return service.J(observed);
        boolean dispatched = accepted || service.J(observed);
        synchronized (AdCloseController.class) {
            vungleCloseAttemptCount++;
            if (watchedMs >= VUNGLE_LATE_RETRY_MS) lateCloseAttempted = true;
            if (dispatched) {
                primaryXDispatchAccepted = true;
                if (firstPrimaryAcceptedAtAgeMs < 0L) firstPrimaryAcceptedAtAgeMs = watchedMs;
                if (watchedMs >= VUNGLE_LATE_RETRY_MS) {
                    lastAcceptedLateRetryAgeMs = watchedMs;
                }
            }
        }
        try {
            android.util.Log.i("TBHelper", "event vungle_node_click_attempt {\"watchedMs\":"
                    + watchedMs + ",\"resourceId\":\"close-or-skip-button\""
                    + ",\"dispatchAccepted\":" + accepted
                    + ",\"lateFingerGestureAttempted\":" + usedLateGesture
                    + ",\"lateRetry\":" + (watchedMs >= VUNGLE_LATE_RETRY_MS)
                    + ",\"dismissalConfirmed\":false}");
        } catch (RuntimeException ignored) { }
        return dispatched;
    }
}
