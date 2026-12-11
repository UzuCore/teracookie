package com.gajae.teraboxhelper;

import java.util.List;

/**
 * Low-volume, privacy-minimizing reward-ad pattern diagnostics.
 *
 * Records only structural resource identifiers and control kinds, never ad
 * text, personal data, full accessibility dumps, or tap targets other than
 * verified close control coordinates. Merely observing never sends a gesture.
 * A dispatched gesture is NOT considered a successful dismissal; success is
 * recorded separately when the existing watch loop confirms a screen return.
 */
public final class AdPatternTrace {
    private static int observedRound = -1;
    private static int observedAttempt = -1;
    private static String lastSignature = "";
    private static String lastKnownFamily = "unknown";
    private static boolean noCloseStallLogged;
    /** Last time the unlabelled-ad close was attempted, to keep it to 1 per 2s. */
    private static long lastStallCloseAttemptMs;
    /** Backoff between anonymous-close attempts; doubles on a miss, resets on a hit. */
    private static long stallCloseBackoffMs = 2000L;
    private static long lastPeriodicLogMs;
    private static long lastAcceptedTapMs;
    private static long lastAcceptedTapAgeMs;
    private static String lastTappedId = "";
    private static boolean stillPresentLogged;
    private static int lastRewardCountdownBucket = -1;
    private static long lastCountdownSampleMs;
    private static boolean vungleCountdownLogged;
    private static long firstCloseVisibleAtAgeMs = -1L;
    private static String firstVisibleCloseId = "";
    private static final long NORMAL_WATCH_POLL_MS = 1200L;
    private static final long VISIBLE_X_WATCH_POLL_MS = 550L;

    private AdPatternTrace() { }

    static final class Pattern {
        final String family;
        /** Creative format: video, playable, endcard, interstitial, unknown. */
        final String type;
        final String control;
        final String id;
        final int x;
        final int y;
        final int nodes;

        Pattern(String family, String type, String control, String id,
                int x, int y, int nodes) {
            this.family = family;
            this.type = type;
            this.control = control;
            this.id = id;
            this.x = x;
            this.y = y;
            this.nodes = nodes;
        }

        String signature() { return family + "/" + type + "/" + control + "/" + id; }
    }

    private static String safeId(String raw) {
        if (raw == null) return "";
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < raw.length() && out.length() < 72; i++) {
            char ch = raw.charAt(i);
            if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')
                    || (ch >= '0' && ch <= '9') || ch == '-' || ch == '_'
                    || ch == '.' || ch == '/' || ch == ':') out.append(ch);
        }
        return out.toString();
    }

    /** Classify only high-confidence marker structure. Do not infer hidden X. */
    static Pattern classify(List<a.A> nodes, String windowClass) {
        String cls = windowClass == null ? "" : windowClass;
        String clsLower = cls.toLowerCase(java.util.Locale.ROOT);
        String family = "unknown";
        if (cls.contains("Vungle")) family = "vungle";
        else if (cls.contains("AppLovin")) family = "applovin";
        else if (cls.contains("MBReward") || cls.contains("MBridge")) family = "mbridge";
        else if (cls.contains("Unity")) family = "unity";
        else if (cls.contains("Pangle") || cls.contains("TTFull")) family = "pangle";
        // Default creative format from the window class. Node evidence below can
        // upgrade it to endcard or playable.
        String type = "unknown";
        if (clsLower.contains("playable")) type = "playable";
        else if (clsLower.contains("interstitial")) type = "interstitial";
        else if (clsLower.contains("video") || clsLower.contains("reward")
                || clsLower.contains("fullscreen")
                || "vungle".equals(family) || "unity".equals(family)) {
            type = "video";
        }
        a.A best = null;
        String kind = "tree_unlabelled";
        if (nodes != null) {
            for (a.A node : nodes) {
                if (node == null || !node.h) continue;
                String id = node.c == null ? "" : node.c.toLowerCase();
                String description = node.e == null ? "" : node.e.toLowerCase();
                String label = node.d == null ? "" : node.d.toLowerCase();
                String nodeClass = node.b == null ? "" : node.b.toLowerCase();
                String nodePackage = node.a == null ? "" : node.a.toLowerCase();
                // AppLovin sometimes renders inside TeraBox's MainActivity and
                // exposes no applovin-prefixed id. The view class or package can
                // still name the SDK, so the family chip is not lost there.
                if (nodeClass.contains("applovin") || nodePackage.contains("applovin")) {
                    family = "applovin";
                }
                if (id.contains("tt_video_ad_close") || id.contains("tt_full_reward"))
                    family = "pangle";
                if (id.equals("close-or-skip-button") || id.equals("endcardiframe")
                        || id.equals("lcec")) family = "vungle";
                if (id.contains("mbridge") || id.contains("mbridge_vfpv")) family = "mbridge";
                if (id.contains("applovin")) family = "applovin";
                // Creative format. End card is the strongest signal; never let a
                // later video/playable node downgrade it. Playable beats video.
                if (id.contains("adxbox") || id.contains("adximage")
                        || id.contains("endcard") || nodeClass.contains("endcard")
                        || label.contains("end card") || label.contains("엔드카드")) {
                    type = "endcard";
                } else if (!"endcard".equals(type)
                        && (id.contains("interactive-html-stage")
                        || id.contains("playable") || id.contains("video-container")
                        || nodeClass.contains("playable"))) {
                    type = "playable";
                } else if (!"endcard".equals(type) && !"playable".equals(type)
                        && (nodeClass.contains("videoview") || nodeClass.contains("video")
                        || id.contains("mbridge_vfpv") || id.contains("tt_video_reward")
                        || id.contains("tt_video_ad_close")
                        || label.contains("reward in") || label.contains("보상"))) {
                    type = "video";
                }
                // Explicit close beats every other button. Never treat CTA text
                // such as install, open, get, or shop as a close candidate.
                boolean exactClose = id.equals("close-or-skip-button")
                        || id.equals("close") || id.endsWith(":id/close")
                        || id.equals("android-product-view-close-button")
                        || id.endsWith(":id/mbridge_rl_playing_close")
                        || id.contains("tt_video_ad_close_layout")
                        || id.contains("closebutton") || id.contains("close-or-skip")
                        || description.equals("close button") || label.equals("close")
                        || label.equals("닫기");
                if (exactClose) {
                    best = node;
                    kind = "explicit_close";
                    break;
                }
                boolean skip = id.contains("skip") || label.equals("skip ad")
                        || label.equals("건너뛰기");
                boolean next = id.contains("next_button") || id.contains("next-stage")
                        || label.equals("next") || label.equals("다음");
                boolean resume = label.equals("continue") || label.equals("계속")
                        || id.contains("alertview_cancel");
                if (best == null && (skip || next || resume)) {
                    best = node;
                    kind = skip ? "skip" : next ? "next_stage" : "resume_dialog";
                }
            }
        }
        if ("unknown".equals(type)) {
            // Family evidence from a node id (window class empty) still implies a
            // video creative for these networks.
            if ("vungle".equals(family) || "unity".equals(family)
                    || "mbridge".equals(family) || "pangle".equals(family)) {
                type = "video";
            }
        }
        return new Pattern(family, type, kind, best == null ? "" : safeId(best.c),
                best == null ? -1 : best.a(), best == null ? -1 : best.b(),
                nodes == null ? 0 : nodes.size());
    }

    private static void emit(String kind, String fields) {
        try {
            android.util.Log.i("TBHelper", "event " + kind + " {" + fields + "}");
        } catch (RuntimeException ignored) { }
    }

    private static String mainFields(int round, int attempt) {
        return "\"round\":" + round + ",\"attempt\":" + attempt;
    }

    /** Read-only adaptive watch polling, not an adjustment to reward watch
     * gates. Poll only a positively identified visible X more frequently while
     * it waits for the 44-second eligibility threshold. After any dispatched
     * action revert to the old 1.2s cadence to avoid rapid duplicate taps.
     */
    static long closeAwarePollMs(long adAgeMs, long visibleAgeMs, boolean alreadyClicked) {
        return !alreadyClicked && visibleAgeMs >= 0L
                && adAgeMs >= visibleAgeMs && adAgeMs - visibleAgeMs <= 10000L
                && adAgeMs >= 30000L
                ? VISIBLE_X_WATCH_POLL_MS : NORMAL_WATCH_POLL_MS;
    }

    public static synchronized long recommendedWatchPollMs() {
        return closeAwarePollMs(Automation.currentAdElapsedMs(),
                firstCloseVisibleAtAgeMs, lastAcceptedTapMs > 0L);
    }

    /**
     * An independent run can begin at (round=1, attempt=1) immediately after
     * the previous run ended at the same pair. Round/attempt equality alone
     * is NOT sufficient to identify an advertisement across separate runs.
     * Call explicitly at the start of EVERY new ad, including restarts.
     */
    public static synchronized void resetForNewAd() {
        observedRound = -1;
        observedAttempt = -1;
        clearTrackingFields();
    }

    private static void clearTrackingFields() {
        lastSignature = "";
        lastKnownFamily = "unknown";
        noCloseStallLogged = false;
        lastStallCloseAttemptMs = 0L;
        stallCloseBackoffMs = 2000L;
        lastPeriodicLogMs = 0L;
        lastAcceptedTapMs = 0L;
        lastAcceptedTapAgeMs = 0L;
        lastTappedId = "";
        stillPresentLogged = false;
        lastRewardCountdownBucket = -1;
        lastCountdownSampleMs = 0L;
        vungleCountdownLogged = false;
        firstCloseVisibleAtAgeMs = -1L;
        firstVisibleCloseId = "";
    }

    private static void reset(int round, int attempt) {
        if (round == observedRound && attempt == observedAttempt) return;
        observedRound = round;
        observedAttempt = attempt;
        clearTrackingFields();
    }

    /** Called on the active watch-loop snapshot, capped to one line per change. */
    public static synchronized void observe(List<a.A> nodes, Object service,
                                            int round, int attempt) {
        if (!(service instanceof RewardAccessibilityService) || round <= 0) return;
        RewardAccessibilityService s = (RewardAccessibilityService) service;
        // Remember the service so the per-ad verdict badge can be drawn on the ad
        // surface. This observer runs on every watch scan, so by the time an ad starts
        // the badge has a live service even though the ad-start call is argument-free.
        Automation.rememberService(service);
        reset(round, attempt);
        Pattern p = classify(nodes, s.n);
        if (!"unknown".equals(p.family)) {
            lastKnownFamily = p.family;
        } else if (!"unknown".equals(lastKnownFamily)) {
            p = new Pattern(lastKnownFamily, p.type, p.control, p.id, p.x, p.y, p.nodes);
        }
        // Name the network and creative type on screen. The call also removes a
        // stale chip when another family takes over.
        Automation.showAdFamilyLabel(s, p.family, p.type);
        if (firstCloseVisibleAtAgeMs < 0L && "explicit_close".equals(p.control)
                && !p.id.isEmpty()) {
            firstCloseVisibleAtAgeMs = Automation.currentAdElapsedMs();
            firstVisibleCloseId = p.id;
            emit("ad_visible_close_first_seen", mainFields(round, attempt)
                    + ",\"ageMs\":" + firstCloseVisibleAtAgeMs
                    + ",\"family\":\"" + p.family + "\""
                    + ",\"resourceId\":\"" + p.id + "\"");
        }
        // A store page can take over the host window while an ad is being watched.
        // Check it on every watch scan so the escape fires during the watch phase
        // too, not only from the landing-page path.
        if (Automation.isHostedStorePage(s)) {
            Automation.escapeHostedStorePage(s);
        }
        // Pangle express-video creatives page forward only when their top-right
        // ">>" control is tapped. Measured live 0.9.304, 2026-12-05 07:20:43: the
        // control is three unlabelled concentric nodes at the right edge, none
        // clickable, and it alternates between a ">>" glyph and a countdown. Without
        // this tap the ad sits on one page for the whole budget, which is the
        // "progress is slow" symptom. The predicate is narrow (Pangle container +
        // unlabelled + right 12%/top 15% + smaller than an X) and the budget is
        // capped per round.
        Automation.tryTapTopRightAdvance(s);
        if ("vungle".equals(p.family) && "com.dubox.drive".equals(s.o)) {
            // Recognize all Vungle variants to suppress unsafe generic taps,
            // but extend the budget ONLY when the precise clickable X exists.
            // Booking.com was a 183-node Vungle WebView with no visible X;
            // extending that screen just wastes an extra minute.
            Automation.markVungleAdSeen();
            if ("close-or-skip-button".equals(p.id)
                    && "explicit_close".equals(p.control)) {
                Automation.markVungleCloseSeen();
            }
        }
        long now = System.currentTimeMillis();
        if (lastCountdownSampleMs == 0L || now - lastCountdownSampleMs >= 1500L) {
            lastCountdownSampleMs = now;
            int remainingRewardSeconds = AdCountdownProbe.fromSnapshot(nodes);
            // Vungle exposes its countdown ONLY as resource-id="countdown" with a
            // bare number as text, which `fromLabel` deliberately refuses (a bare
            // "57s left" is also a CTA timer). Detect it by id instead, so the
            // "countdown was seen" memory in AdCloseController arms for Vungle.
            // Measured 2026-11-24: this node and close-or-skip-button never
            // coexisted across 284 observations.
            boolean vungleCountdown =
                    AdCountdownProbe.vungleCountdownVisible(nodes);
            if (remainingRewardSeconds >= 0) {
                if ("mbridge".equals(p.family)) {
                    MBridgeSkipClose.noteVerifiedRewardCountdown(
                            remainingRewardSeconds, Automation.currentAdElapsedMs());
                }
                // Preserve countdown evidence even before the ad family is
                // identified. A later missing label is never reward proof.
                AdCloseController.markVungleRewardCountdownSeen();
                int bucket = remainingRewardSeconds / 10;
                if (bucket != lastRewardCountdownBucket) {
                    lastRewardCountdownBucket = bucket;
                    emit("ad_reward_countdown_observed", mainFields(round, attempt)
                            + ",\"ageMs\":" + Automation.currentAdElapsedMs()
                            + ",\"remainingSeconds\":" + remainingRewardSeconds
                            + ",\"family\":\"" + p.family + "\""
                            + ",\"source\":\"visible_accessibility_node\"");
                }
            } else if (vungleCountdown && !vungleCountdownLogged) {
                // One diagnostic line per ad: proves the id-based detector ran.
                vungleCountdownLogged = true;
                emit("vungle_countdown_id_seen", mainFields(round, attempt)
                        + ",\"ageMs\":" + Automation.currentAdElapsedMs()
                        + ",\"source\":\"resource_id\"");
            }
        }
        // Reward-earned fast path. Runs on EVERY ad-watch scan, including before
        // the 45s gate - the only place a 10s Vungle creative can be caught,
        // because `tapVerifiedClose` refuses an X under MIN_CLOSE_MS.
        //
        // Placement matters twice over:
        //  - AFTER `markVungleCloseSeen()` above, or rewardEarlyCloseEligible()
        //    rejects the ad as "not a recent Vungle close" and the path is dead
        //    (0.9.229 live: X at 15.5s, first tap still at 45s);
        //  - AFTER the countdown block below, or `everSawVungleCountdownThisAd`
        //    never arms before the X appears and "countdown expired" can never
        //    hold.
        if ("vungle".equals(p.family) && "com.dubox.drive".equals(s.o)) {
            long earlyAgeMs = Automation.currentAdElapsedMs();
            if (earlyAgeMs >= 0L && "explicit_close".equals(p.control)) {
                AdCloseController.tryVungleRewardEarlyClose(s, earlyAgeMs);
            }
        }
        // No close control has ever been tapped while an ad plays. Measured on
        // 0.9.291, 2026-12-04 17:57:54-18:00:54: an AppLovin ad ran for 180 s with
        //     known_close_tapped        0
        //     ad_no_visible_close_60s  30   <- logged, then nothing
        //     round_timeout_detected   26
        // The accessibility tree DID contain a usable control the whole time:
        //     FrameLayout  clickable=true  id=""  text=""  bounds=[936,234][1019,317]
        // which is exactly what `findAnonymousTopRightClose` accepts (verified by
        // replaying its predicate on the live dump: ACCEPTED centre=(977,275)
        // size=83x83). The control was never tapped because this watcher only
        // logged at 60 s; `tapKnownCloseControl` was reached only from the
        // benefit-open path and from settlement, never from an ad watch.
        //
        // So attempt the close here, on every watch scan, gated by the same 45 s
        // reward gate the rest of the code uses (`mayCloseNow`). The cooldown keeps
        // it to one attempt every 2 s and the existing dedupe stops identical
        // coordinates from firing twice in a row.
        long watchAgeMs = Automation.currentAdElapsedMs();
        // Never treat the phone's own launcher or another app as an ad. Measured on
        // 0.9.293, 2026-12-04 22:31-22:34: `ad_unlabelled_close_attempt` reported
        // tapped=false twelve times, always with nodes=30, while every success came
        // from nodes=11..19. Dumping that 30-node screen showed
        //
        //     com.motorola.launcher3:id/launcher
        //     com.motorola.launcher3:id/workspace
        //
        // i.e. the phone's home screen, still reported by dumpsys as
        // AppLovinFullscreenActivity. Tapping a guessed corner there does nothing,
        // and the round then times out. The host must be in front for this to be an
        // ad at all.
        boolean hostInFront = "com.dubox.drive".equals(s.o);
        // A dead HTML stage offers nothing to tap and is not a live ad, so do not
        // spend a close attempt on it (measured 0.9.294, nodes=25/33/37, screenshot
        // showed the benefits page already restored plus a "load failed" toast).
        boolean deadStage = Automation.isDeadHtmlStage(nodes);
        if (hostInFront && !deadStage && "tree_unlabelled".equals(p.control)
                && watchAgeMs >= 0L
                && Automation.mayCloseNow(Automation.adStartForCloseGate())
                && now - lastStallCloseAttemptMs >= stallCloseBackoffMs) {
            lastStallCloseAttemptMs = now;
            boolean tapped = Automation.tapKnownCloseControl(s);
            emit("ad_unlabelled_close_attempt", mainFields(round, attempt)
                    + ",\"ageMs\":" + watchAgeMs
                    + ",\"family\":\"" + p.family + "\""
                    + ",\"nodes\":" + p.nodes
                    + ",\"tapped\":" + tapped);
            // A miss means there was no anonymous top-right control in the tree.
            // Retrying every 2 s produced 19 misses against 6 hits on 0.9.292
            // (18 of the misses were family=unknown), so widen the interval on a
            // miss and reset it on a hit. The ad clock still bounds the total.
            if (tapped) {
                stallCloseBackoffMs = 2000L;
            } else if (stallCloseBackoffMs < 8000L) {
                stallCloseBackoffMs *= 2L;
            }
        } else if (!hostInFront && watchAgeMs >= 0L
                && Automation.mayCloseNow(Automation.adStartForCloseGate())
                && now - lastStallCloseAttemptMs >= stallCloseBackoffMs) {
            // The host is not in front while an ad is supposedly playing. Measured
            // 0.9.293: the phone's launcher sat there with dumpsys still reporting
            // AppLovinFullscreenActivity, so the round could not progress. Ask for
            // TeraBox back instead of tapping a guessed corner.
            lastStallCloseAttemptMs = now;
            boolean restored = Automation.bringHostToFront(s);
            emit("ad_host_not_front", mainFields(round, attempt)
                    + ",\"ageMs\":" + watchAgeMs
                    + ",\"foreground\":\"" + (s.o == null ? "" : s.o) + "\""
                    + ",\"restored\":" + restored);
        }
        if (!noCloseStallLogged && watchAgeMs >= 60000L
                && firstCloseVisibleAtAgeMs < 0L && "tree_unlabelled".equals(p.control)) {
            noCloseStallLogged = true;
            emit("ad_no_visible_close_60s", mainFields(round, attempt)
                    + ",\"ageMs\":" + Automation.currentAdElapsedMs()
                    + ",\"lastKnownFamily\":\"" + lastKnownFamily + "\""
                    + ",\"nodes\":" + p.nodes
                    + ",\"interaction\":false");
        }
        boolean changed = !p.signature().equals(lastSignature);
        if (changed || now - lastPeriodicLogMs >= 12000L) {
            long age = Automation.currentAdElapsedMs();
            emit("ad_pattern_observed", mainFields(round, attempt)
                    + ",\"ageMs\":" + age
                    + ",\"family\":\"" + p.family + "\""
                    + ",\"control\":\"" + p.control + "\""
                    + ",\"resourceId\":\"" + p.id + "\""
                    + ",\"centerX\":" + p.x + ",\"centerY\":" + p.y
                    + ",\"nodes\":" + p.nodes
                    + ",\"changed\":" + changed);
            lastSignature = p.signature();
            lastPeriodicLogMs = now;
        }
        if (!stillPresentLogged && lastAcceptedTapMs > 0
                && now - lastAcceptedTapMs >= 2500L
                && !lastTappedId.isEmpty() && lastTappedId.equals(p.id)) {
            stillPresentLogged = true;
            emit("ad_close_still_visible_after_dispatch", mainFields(round, attempt)
                    + ",\"elapsedSinceTapMs\":" + (now - lastAcceptedTapMs)
                    + ",\"firstTapWatchMs\":" + lastAcceptedTapAgeMs
                    + ",\"family\":\"" + p.family + "\""
                    + ",\"resourceId\":\"" + p.id + "\"");
        }
    }

    /** Dispatch accepted is not evidence of a completed close. */
    public static synchronized void onCloseAttempt(a.A node, String path,
              boolean dispatched, int round, int attempt, long watchedMs) {
        if (round <= 0 || node == null) return;
        reset(round, attempt);
        String id = safeId(node.c);
        long visibleToDispatchMs = firstCloseVisibleAtAgeMs >= 0L
                && id.equals(firstVisibleCloseId)
                ? Math.max(0L, watchedMs - firstCloseVisibleAtAgeMs) : -1L;
        emit("ad_close_dispatch_observed", mainFields(round, attempt)
                + ",\"watchedMs\":" + watchedMs
                + ",\"visibleToDispatchMs\":" + visibleToDispatchMs
                + ",\"path\":\"" + safeId(path) + "\""
                + ",\"resourceId\":\"" + id + "\""
                + ",\"dispatchAccepted\":" + dispatched
                + ",\"dismissalConfirmed\":false");
        if (dispatched) {
            lastAcceptedTapMs = System.currentTimeMillis();
            lastAcceptedTapAgeMs = watchedMs;
            lastTappedId = id;
            stillPresentLogged = false;
        }
    }

    /** Only existing watcher-confirmed ad returns can mark a close completed. */
    public static synchronized void onReturned(int round, int attempt) {
        if (round <= 0) return;
        if (round != observedRound || attempt != observedAttempt) reset(round, attempt);
        long delta = lastAcceptedTapMs <= 0 ? -1
                : System.currentTimeMillis() - lastAcceptedTapMs;
        emit("ad_close_screen_return_confirmed", mainFields(round, attempt)
                + ",\"msAfterLastDispatch\":" + delta
                + ",\"dismissalConfirmed\":true");
        lastAcceptedTapMs = 0L;
        lastTappedId = "";
    }
}
