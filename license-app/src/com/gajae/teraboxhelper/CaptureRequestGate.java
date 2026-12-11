package com.gajae.teraboxhelper;

/**
 * Small testable concurrency gate for leading-edge accessibility callbacks.
 * Coalesces many events into one pending capture without postponing that
 * capture forever when the window continues to produce events.
 */
final class CaptureRequestGate {
    private boolean pending;
    private long generation;

    /** Reserve one delayed job. Zero means a job was already reserved. */
    synchronized long reserve() {
        if (pending) return 0L;
        pending = true;
        return ++generation;
    }

    /** Mark a specific reservation complete. Late canceled jobs are ignored. */
    synchronized boolean complete(long token) {
        if (!pending || token != generation) return false;
        pending = false;
        return true;
    }

    /** Revoke an outstanding reservation, including its scheduled callback. */
    synchronized void cancel() {
        pending = false;
        generation++;
    }
}
