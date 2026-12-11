package com.gajae.teraboxhelper;

import java.util.List;

/**
 * Stateless screen-shape detection based on a detached accessibility snapshot.
 * It never performs gestures, starts another app, or changes run counters.
 * Existing Automation entrypoints delegate here to retain Smali compatibility.
 */
final class ScreenClassifier {
    private static final String HOST_PACKAGE = "com.dubox.drive";
    private static final String SELF_PACKAGE = "com.gajae.teraboxhelper";

    /** Reasons returned by {@link #bonusBagStopReason}; stable for logging. */
    static final String STOP_FOREIGN_APP = "foreign_app";
    static final String STOP_GOLD_CENTRE = "gold_centre";
    static final String STOP_REWARD_PANEL = "reward_panel";
    static final String STOP_DEAD_WEBVIEW = "dead_webview";
    static final String STOP_HOST_LOADING = "host_loading";

    private ScreenClassifier() { }

    private static String label(a.A node) {
        if (node.d != null && !node.d.isEmpty()) return node.d;
        return node.e == null ? "" : node.e;
    }

    static boolean pangleLoading(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return false;
        for (a.A node : nodes) {
            if (node == null || node.c == null) continue;
            String id = node.c;
            if (id.contains("tt_full_reward_video_loading")
                    || id.contains("tt_loading_progressbar")
                    || id.contains("tt_loading_icon")
                    || id.contains("tt_loading_appname")) return true;
        }
        return false;
    }

    static boolean hostLoadingDialog(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return false;
        boolean loading = false;
        boolean pangleLoading = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            if (node.c != null && (node.c.contains("tt_full_reward_video_loading")
                    || node.c.contains("tt_loading_progressbar")
                    || node.c.contains("tt_loading_icon"))) pangleLoading = true;
            if (!HOST_PACKAGE.equals(node.a)) return false;
            if (loadingLabel(node.d) || loadingLabel(node.e)) loading = true;
        }
        return loading || pangleLoading;
    }

    private static boolean loadingLabel(String raw) {
        if (raw == null) return false;
        String text = raw.trim();
        if (text.isEmpty() || text.length() > 32) return false;
        String lower = text.toLowerCase();
        return text.startsWith("로딩중") || text.startsWith("로딩 중")
                || lower.startsWith("loading");
    }

    static boolean goldCentreCheckIn(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return false;
        boolean checkIn = false;
        boolean benefitPanel = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            String text = label(node);
            if (text.isEmpty()) continue;
            if (text.contains("출석체크")) checkIn = true;
            if (text.contains("일일 혜택") || text.contains("영상을 시청하시면")) {
                benefitPanel = true;
            }
        }
        return checkIn && !benefitPanel;
    }

    /** Exact, privacy-safe accessibility markers: no labels or balances. */
    static int rewardPanelFlags(List<?> nodes) {
        if (nodes == null) return 0;
        int flags = 0;
        for (Object entry : nodes) {
            if (!(entry instanceof a.A)) continue;
            a.A node = (a.A) entry;
            if (!node.h || !HOST_PACKAGE.equals(node.a) || node.c == null) continue;
            if (node.c.endsWith("/tv_get_success")) flags |= 1;
            if (node.c.endsWith("/tv_gold_count")) flags |= 2;
            if (node.c.endsWith("/fl_continue")) flags |= node.f ? 12 : 4;
        }
        return flags;
    }

    /**
     * A home-screen-only bonus bag cannot exist on either the received-reward
     * panel or the Gold Centre check-in page. Skipping its twelve-second
     * polling loop changes NO taps and preserves all payout confirmation.
     */
    static boolean skipHomeBonusBagSearch(List<a.A> nodes) {
        return (rewardPanelFlags(nodes) & 3) == 3 || goldCentreCheckIn(nodes);
    }

    /**
     * The existing worker already accepts these exact TeraBox gift-card / Gold
     * centre links as a fallback after the home chest times out. If the same
     * visible host-app entry is present during the home search, there is no
     * reason to poll for the chest for a full twelve seconds. This ONLY finds
     * an alternative; it does not tap, count credit, or start an advertisement.
     */
    static boolean safeGiftCardFallbackVisible(List<a.A> nodes) {
        if (nodes == null) return false;
        for (a.A node : nodes) {
            if (node == null || !node.h || !node.g
                    || !HOST_PACKAGE.equals(node.a)) continue;
            String name = label(node).trim().toLowerCase(java.util.Locale.ROOT);
            if (name.equals("\uae30\ud504\ud2b8\uce74\ub4dc")
                    || name.equals("gift card")
                    || name.equals("gold \uc13c\ud130")) {
                return node.a() > 0 && node.b() > 0;
            }
        }
        return false;
    }

    /** Require a stable, visible alternative on a settled home screen. */
    static boolean giftCardFallbackReady(long elapsedMs, int snapshots,
                                         boolean visible, boolean recovering) {
        return visible && !recovering && elapsedMs >= 8000L && snapshots >= 2;
    }

    static boolean rewardConfirmed(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return false;
        boolean success = false;
        boolean gold = false;
        for (a.A node : nodes) {
            if (node == null || !node.h || node.c == null) continue;
            if (node.c.endsWith("/tv_get_success")) success = true;
            else if (node.c.endsWith("/tv_gold_count")) gold = true;
            if (success && gold) return true;
        }
        return false;
    }

    static boolean untaggedSurface(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return false;
        int visible = 0;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            visible++;
            if (node.f) return false;
            String id = node.c == null ? "" : node.c;
            if (!id.isEmpty()) return false;
        }
        return visible > 0;
    }

    static boolean blankWebView(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty() || nodes.size() > 14) return false;
        boolean sawWebView = false;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            if (node.f) return false;
            String id = node.c == null ? "" : node.c.trim();
            if (!id.isEmpty()) return false;
            String text = label(node);
            if (!text.trim().isEmpty()) return false;
            String cls = node.b == null ? "" : node.b;
            if (cls.endsWith("WebView")) sawWebView = true;
            else if (!cls.startsWith("android.widget.")
                    && !cls.startsWith("android.view.")
                    && !cls.startsWith("android.webkit.")) return false;
        }
        return sawWebView;
    }

    /**
     * True for a content surface whose nodes are all smaller than the screen and
     * which carries no close/skip text. The size must be the LIVE screen box: a
     * literal 1000x2000 test made a 720x1600 full-screen ad look "compact".
     */
    static boolean noCloseAdSurface(List<a.A> nodes, int screenW, int screenH) {
        if (nodes == null || nodes.isEmpty() || nodes.size() > 24) return false;
        if (screenW <= 0 || screenH <= 0) return false;
        boolean fullScreenOnly = true;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            String id = node.c == null ? "" : node.c.toLowerCase();
            String text = label(node).toLowerCase();
            if (id.contains("close") || id.contains("skip") || id.contains("dismiss")
                    || id.contains("tt_video_ad_close") || text.contains("close")
                    || text.contains("skip") || text.contains("닫기")
                    || text.contains("건너뛰기")) return false;
            int width = node.k - node.i;
            int height = node.l - node.j;
            if (width < screenW * 90 / 100 || height < screenH * 90 / 100) {
                fullScreenOnly = false;
            }
        }
        return !fullScreenOnly;
    }

    /**
     * Why {@code tapBonusBag} should stop waiting for the home chest, or null
     * to keep polling.
     *
     * Measured 2026-11-25 (TBHelper-20261125-0001.log, round 1): after a
     * force-stop the worker called tapBonusBag while TeraBox was still painting
     * its splash. The chest cannot exist yet, so the loop burned its whole
     * twelve-second budget and then escalated again:
     *
     *   +23.55s host_force_stop_relaunched
     *   +39.09s bonus_bag_search_timeout   <- 15.5s of nothing
     *
     * Every branch below is a page on which a home-only chest provably cannot
     * appear. Returning early changes no taps and no payout decision: the
     * caller falls back to the gift-card entry, which it verifies on its own.
     *
     * @return a stable reason string, or null to keep polling
     */
    static String bonusBagStopReason(List<a.A> nodes, boolean hostLoading) {
        if (nodes == null || nodes.isEmpty()) {
            // A failed snapshot is not evidence of anything.
            return null;
        }
        for (a.A node : nodes) {
            if (node == null || !node.h) {
                continue;
            }
            String pkg = node.a;
            // The helper's own window is not evidence about the host. After a
            // run starts, MainActivity is still the top window for a moment and
            // tapBonusBag saw it as a foreign app: the 2026-11-25 Motorola run
            // logged reason=foreign_app after 5.2s while TeraBox's own ad was
            // opening underneath. Ignore ourselves, judge only other apps.
            if (pkg != null && pkg.equals(SELF_PACKAGE)) {
                continue;
            }
            if (!HOST_PACKAGE.equals(pkg)) {
                return STOP_FOREIGN_APP;
            }
        }
        if (goldCentreCheckIn(nodes)) {
            return STOP_GOLD_CENTRE;
        }
        if ((rewardPanelFlags(nodes) & 3) == 3) {
            return STOP_REWARD_PANEL;
        }
        // Reuse the two existing host-surface detectors instead of a private
        // guess. The 2026-11-25 Motorola run burned the full 12.4s budget on a
        // surface that had ids AND text yet could never hold the chest, so the
        // earlier "no id and no text" test was too narrow.
        //
        // blankWebView: at most 14 nodes, no id, no text, a WebView, only
        // framework classes. ad_encountered_while_opening reported exactly this
        // shape (nodeCount=12) right before the timeout.
        // untaggedSurface: no id and nothing clickable on any visible node.
        if (blankWebView(nodes) || untaggedSurface(nodes)) {
            return STOP_DEAD_WEBVIEW;
        }
        if (hostLoading) {
            return STOP_HOST_LOADING;
        }
        return null;
    }
}
