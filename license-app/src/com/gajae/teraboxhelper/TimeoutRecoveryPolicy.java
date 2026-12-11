package com.gajae.teraboxhelper;

/**
 * A timed-out advertising Activity must not be treated as recovered merely
 * because launchHostCleanTask() returned true. Require a readable host home.
 * If that fails, allow at most one already-verified Settings force-stop
 * fallback. Never use this policy during ordinary paid ad playback.
 */
final class TimeoutRecoveryPolicy {
    private TimeoutRecoveryPolicy() { }

    static boolean shouldEscalateAfterCleanHome(boolean timedOutAd,
                                                 boolean homeReady,
                                                 boolean alreadyEscalated) {
        return timedOutAd && !homeReady && !alreadyEscalated;
    }
}
