package com.gajae.teraboxhelper;

/** No Android runtime needed: verifies duplicate, cancel and stale tokens. */
public final class CaptureRequestGateTest {
    public static void main(String[] args) throws Exception {
        final CaptureRequestGate gate = new CaptureRequestGate();
        long first = gate.reserve();
        if (first <= 0 || gate.reserve() != 0) throw new AssertionError("failed coalescing");
        if (!gate.complete(first)) throw new AssertionError("first completion lost");
        if (gate.complete(first)) throw new AssertionError("duplicate completed twice");
        long second = gate.reserve();
        if (second <= first) throw new AssertionError("generation not advanced");
        gate.cancel();
        if (gate.complete(second)) throw new AssertionError("stale canceled callback executed");
        long third = gate.reserve();
        if (third <= second || !gate.complete(third)) throw new AssertionError("unable to restart");

        // Two callers competing for a slot must never schedule two jobs.
        final java.util.concurrent.atomic.AtomicInteger won =
                new java.util.concurrent.atomic.AtomicInteger();
        final java.util.concurrent.CountDownLatch go = new java.util.concurrent.CountDownLatch(1);
        Thread[] threads = new Thread[20];
        for (int i = 0; i < threads.length; i++) {
            threads[i] = new Thread(new Runnable() {
                @Override public void run() {
                    try { go.await(); } catch (InterruptedException e) { return; }
                    if (gate.reserve() != 0) won.incrementAndGet();
                }
            });
            threads[i].start();
        }
        go.countDown();
        for (Thread thread : threads) thread.join();
        if (won.get() != 1) throw new AssertionError("parallel reservations=" + won.get());
        System.out.println("CAPTURE_GATE_OK callers=" + threads.length);
    }
}
