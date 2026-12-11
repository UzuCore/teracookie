package com.gajae.teraboxhelper;

/** Regression tests for duplicate stages and safe account ledger merging. */
public final class StageLedgerCodecTest {
    private static void eq(String label, String expected, String actual) {
        if (!expected.equals(actual)) throw new AssertionError(label + ": " + actual);
    }

    private static void count(String label, int expected, int actual) {
        if (expected != actual) throw new AssertionError(label + ": " + actual);
    }

    public static void main(String[] args) {
        eq("empty", "", StageLedger.merge(null, ""));
        eq("sorted merge", "5:4|10:9|100:100",
                StageLedger.merge("100:99|5:4", "10:9|100:100"));
        eq("duplicate uses largest", "5:5|10:3",
                StageLedger.merge("5:2|5:5|10:3", "5:4|10:2"));
        eq("ignore invalid", "5:4|100:99",
                StageLedger.merge("junk|5:4|9:-1|9:10|200:159|300:10", "100:99"));
        count("missing early stages credited", 199,
                StageLedger.floor("5:4|10:9|15:14|70:69|100:99"));
        count("non-stage 200 ignored (no 359 inflation)", 200,
                StageLedger.floor("5:5|10:10|15:15|70:70|100:100|200:159"));
        count("duplicate max", 104, StageLedger.floor("5:4|5:5|100:99"));
        if (!StageLedger.topOneShort("100:99|5:5")) {
            throw new AssertionError("one short not recognized");
        }
        if (StageLedger.topOneShort("100:98|5:5")) {
            throw new AssertionError("false one short");
        }
        System.out.println("STAGE_LEDGER_CODEC_OK");
    }
}
