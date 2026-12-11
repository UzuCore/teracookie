package com.gajae.teraboxhelper;

public final class TimeoutRecoveryPolicyTest {
    public static void main(String[] args) {
        int checks = 0;
        if (TimeoutRecoveryPolicy.shouldEscalateAfterCleanHome(false, false, false)) {
            throw new AssertionError("never interfere with an active paid advertisement");
        }
        checks++;
        if (TimeoutRecoveryPolicy.shouldEscalateAfterCleanHome(true, true, false)) {
            throw new AssertionError("verified home cannot be force-stopped");
        }
        checks++;
        if (TimeoutRecoveryPolicy.shouldEscalateAfterCleanHome(true, false, true)) {
            throw new AssertionError("force stop must be at most once");
        }
        checks++;
        if (!TimeoutRecoveryPolicy.shouldEscalateAfterCleanHome(true, false, false)) {
            throw new AssertionError("expired unrecovered advertisement needs escalation");
        }
        checks++;
        System.out.println("TIMEOUT_RECOVERY_POLICY_OK checks=" + checks);
    }
}
