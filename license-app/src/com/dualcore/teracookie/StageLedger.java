package com.dualcore.teracookie;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;

/**
 * Pure parser and aggregator for stage-local reward counts.
 *
 * The stages 5, 10, 15, 70 and 100 are separate reward counters. Completing
 * a smaller stage contributes its full size to the cumulative floor; taking
 * just the largest value loses earlier credited progress. Shared by account
 * reconciliation and display without access to Android or persistent state.
 */
final class StageLedger {
    /** Daily reward allowance across all stages; no single stage reaches this. */
    static final int MAX_DAILY_TOTAL = 200;

    private StageLedger() { }

    static LinkedHashMap<Integer, Integer> parse(String ledger) {
        LinkedHashMap<Integer, Integer> totals = new LinkedHashMap<>();
        if (ledger == null || ledger.isEmpty()) return totals;
        for (String part : ledger.split("\\|")) {
            String[] kv = part.split(":");
            if (kv.length != 2) continue;
            int total;
            int value;
            try {
                total = Integer.parseInt(kv[0]);
                value = Integer.parseInt(kv[1]);
            } catch (NumberFormatException ignored) {
                continue;
            }
            if (total <= 0 || total >= MAX_DAILY_TOTAL || value < 0 || value > total) continue;
            Integer previous = totals.get(total);
            if (previous == null || value > previous) totals.put(total, value);
        }
        return totals;
    }

    static int floor(String ledger) {
        Map<Integer, Integer> stages = parse(ledger);
        int largest = 0;
        for (Integer total : stages.keySet()) {
            if (total > largest) largest = total;
        }
        if (largest <= 0) return 0;
        int sum = stages.get(largest);
        for (Map.Entry<Integer, Integer> entry : stages.entrySet()) {
            if (entry.getKey() < largest) sum += entry.getKey();
        }
        return Math.min(MAX_DAILY_TOTAL, sum);
    }

    /**
     * Cumulative daily floor implied by a single live TeraBox stage reading (value/total).
     * TeraBox unlocks the five fixed stages sequentially (5 -> 10 -> 15 -> 70 -> 100 = 200),
     * so seeing e.g. 72/100 proves at least 5+10+15+70+72 = 172 rewards were already credited
     * even if this app missed earlier stages.
     */
    static boolean isKnownStageTotal(int total) {
        return total == 5 || total == 10 || total == 15 || total == 70 || total == 100;
    }

    static int cumulativeFloorFromReading(int value, int total) {
        if (value < 0 || total <= 0 || value > total) return 0;
        int prior;
        if (total == 5) prior = 0;
        else if (total == 10) prior = 5;
        else if (total == 15) prior = 15;
        else if (total == 70) prior = 30;
        else if (total == 100) prior = 100;
        else return 0;
        return Math.min(MAX_DAILY_TOTAL, prior + value);
    }

    static boolean topOneShort(String ledger) {
        Map<Integer, Integer> stages = parse(ledger);
        int largest = 0;
        for (Integer total : stages.keySet()) {
            if (total > largest) largest = total;
        }
        return largest > 0 && stages.get(largest) == largest - 1;
    }

    static String merge(String a, String b) {
        TreeMap<Integer, Integer> merged = new TreeMap<>();
        mergeInto(merged, parse(a));
        mergeInto(merged, parse(b));
        StringBuilder result = new StringBuilder();
        for (Map.Entry<Integer, Integer> entry : merged.entrySet()) {
            if (result.length() > 0) result.append('|');
            result.append(entry.getKey()).append(':').append(entry.getValue());
        }
        return result.toString();
    }

    private static void mergeInto(TreeMap<Integer, Integer> target, Map<Integer, Integer> from) {
        for (Map.Entry<Integer, Integer> entry : from.entrySet()) {
            Integer previous = target.get(entry.getKey());
            if (previous == null || entry.getValue() > previous) {
                target.put(entry.getKey(), entry.getValue());
            }
        }
    }
}
