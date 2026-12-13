package com.dualcore.teracookie;

/**
 * Guards the stage-ledger sum that decides each account's daily count.
 *
 * The original one-pass implementation returned 99 for the ledger below
 * (5+10+15+70 are completed stages, 99 is the current stage), so the counter
 * stopped at 193/194 instead of 199/200. These cases pin the corrected sum.
 */
public final class StageLedgerTest {

    private static int failed = 0;

    public static void main(String[] args) {
        String today = "5:4|10:9|15:14|70:69|100:99";
        check("today floor", 199, Automation.stageFloorFromLedger(today));
        check("today one short", true, Automation.stageTopOneShort(today));

        String full = "5:5|10:10|15:15|70:70|100:100";
        check("full floor", 200, Automation.stageFloorFromLedger(full));
        check("full not one short", false, Automation.stageTopOneShort(full));

        String shortByTwo = "5:4|10:9|15:14|70:69|100:98";
        check("two short floor", 198, Automation.stageFloorFromLedger(shortByTwo));
        check("two short not final", false, Automation.stageTopOneShort(shortByTwo));

        check("unsorted same floor", 199,
                Automation.stageFloorFromLedger("100:99|5:4|10:9|15:14|70:69"));
        check("duplicate total keeps max", 104,
                Automation.stageFloorFromLedger("5:4|5:5|100:99"));
        check("completed earlier stages only", 100,
                Automation.stageFloorFromLedger("5:0|10:0|15:0|70:0|100:0"));
        check("single stage", 99, Automation.stageFloorFromLedger("100:99"));
        check("empty floor", 0, Automation.stageFloorFromLedger(""));
        check("null floor", 0, Automation.stageFloorFromLedger(null));
        check("malformed floor", 0, Automation.stageFloorFromLedger("x:y|100"));
        check("reject non-stage 200 total (359 bug)", 200,
                Automation.stageFloorFromLedger("5:5|10:10|15:15|70:70|100:100|200:159"));
        check("reject non-stage 300 total", 199,
                Automation.stageFloorFromLedger("5:4|10:9|15:14|70:69|100:99|300:159"));
        check("floor capped at daily target", 200,
                Automation.stageFloorFromLedger("50:50|60:60|70:70|100:100"));
        check("empty not final", false, Automation.stageTopOneShort(""));
        check("null not final", false, Automation.stageTopOneShort(null));

        check("cumulative 3/5", 3, StageLedger.cumulativeFloorFromReading(3, 5));
        check("cumulative 4/10", 9, StageLedger.cumulativeFloorFromReading(4, 10));
        check("cumulative 2/15", 17, StageLedger.cumulativeFloorFromReading(2, 15));
        check("cumulative 5/70", 35, StageLedger.cumulativeFloorFromReading(5, 70));
        check("cumulative 72/100", 172, StageLedger.cumulativeFloorFromReading(72, 100));
        check("cumulative 100/100", 200, StageLedger.cumulativeFloorFromReading(100, 100));
        check("cumulative unknown total", 0, StageLedger.cumulativeFloorFromReading(5, 200));
        check("cumulative invalid", 0, StageLedger.cumulativeFloorFromReading(-1, 100));
        check("known stage 5", true, StageLedger.isKnownStageTotal(5));
        check("known stage 70", true, StageLedger.isKnownStageTotal(70));
        check("known stage 100", true, StageLedger.isKnownStageTotal(100));
        check("unknown stage 200", false, StageLedger.isKnownStageTotal(200));

        if (failed == 0) {
            System.out.println("STAGE_LEDGER_OK");
        } else {
            System.out.println("STAGE_LEDGER_FAILED=" + failed);
            System.exit(1);
        }
    }

    private static void check(String name, int expected, int actual) {
        if (expected != actual) {
            failed++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }

    private static void check(String name, boolean expected, boolean actual) {
        if (expected != actual) {
            failed++;
            System.out.println("FAIL: " + name + " expected=" + expected + " actual=" + actual);
        }
    }
}
