package com.gajae.teraboxhelper;

import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Read-only, conservative reward-countdown recognition for debug logs.
 *
 * A visible X can precede reward eligibility by almost a minute. Only
 * text explicitly mentioning the reward is accepted; generic ad seconds,
 * CTA timers and elapsed playback are not enough. A miss returns -1 and
 * MUST NOT be interpreted as the end of the countdown.
 */
final class AdCountdownProbe {
    private static final Pattern REWARD_LEFT = Pattern.compile(
            "(?i)\\b(\\d{1,3})\\s*s(?:ec(?:ond)?s?)?\\s*left\\s*(?:to\\s+be\\s+rewarded|for\\s+(?:the\\s+)?reward)\\b");
    private static final Pattern REWARD_IN = Pattern.compile(
            "(?i)\\breward(?:s|ed)?\\s+(?:in|after)\\s+(\\d{1,3})\\s*s(?:ec(?:ond)?s?)?\\b");
    private static final Pattern KO_BEFORE = Pattern.compile(
            "보상(?:까지|은|을)?\\s*(\\d{1,3})\\s*초");
    private static final Pattern KO_AFTER = Pattern.compile(
            "(\\d{1,3})\\s*초\\s*(?:후\\s*보상|남(?:음|았습니다)\\s*.*?보상)");

    private AdCountdownProbe() { }

    static int fromLabel(String raw) {
        if (raw == null || raw.isEmpty() || raw.length() > 180) return -1;
        String text = raw.trim();
        for (Pattern pattern : new Pattern[]{REWARD_LEFT, REWARD_IN,
                KO_BEFORE, KO_AFTER}) {
            Matcher match = pattern.matcher(text);
            if (!match.find()) continue;
            try {
                int seconds = Integer.parseInt(match.group(1));
                if (seconds >= 0 && seconds <= 600) return seconds;
            } catch (NumberFormatException ignored) { }
        }
        return -1;
    }

    static int fromSnapshot(List<a.A> nodes) {
        if (nodes == null || nodes.isEmpty()) return -1;
        int remaining = -1;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            int fromText = fromLabel(node.d);
            int fromDescription = fromLabel(node.e);
            remaining = Math.max(remaining, Math.max(fromText, fromDescription));
        }
        return remaining;
    }

    /**
     * True when a visible node carries the Vungle reward-countdown marker.
     *
     * Measured on 2026-11-24: while this node is on screen Vungle never exposes
     * its close button, and the node disappears within a few seconds of the
     * SDK's own `rewardGranted`. Its absence plus a live
     * `close-or-skip-button` is therefore a real "reward earned" signal, unlike
     * the fixed 45s gate which waits an average 22s past that point.
     *
     * The resource id is the reliable marker. The node's text is only the
     * remaining seconds ("39", "14", "2"), which `fromLabel` deliberately
     * refuses to treat as a reward countdown - a bare "57s left" also appears on
     * ordinary CTAs. Matching `countdown` by id is therefore what makes this
     * signal safe; it never guesses from the number alone.
     *
     * Presence only. A transient re-render can drop the node for one snapshot,
     * so callers must require its absence across two consecutive snapshots
     * before acting.
     */
    static boolean vungleCountdownVisible(List<a.A> nodes) {
        if (nodes == null) return false;
        for (a.A node : nodes) {
            if (node == null || !node.h) continue;
            if (node.c != null && node.c.toLowerCase(Locale.ROOT).contains("countdown")) {
                return true;
            }
        }
        return false;
    }
}
