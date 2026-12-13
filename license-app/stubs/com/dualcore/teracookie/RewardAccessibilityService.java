package com.dualcore.teracookie;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.view.accessibility.AccessibilityEvent;

import java.util.List;

/** Compile-time stub of the accessibility service. Not packaged. */
public class RewardAccessibilityService extends AccessibilityService implements a.r {
    public volatile String n; // foreground window class
    public volatile String o; // foreground package
    public volatile int p;
    public volatile long q;
    public final java.util.concurrent.atomic.AtomicBoolean b = new java.util.concurrent.atomic.AtomicBoolean();
    public static final java.util.concurrent.atomic.AtomicLong t = new java.util.concurrent.atomic.AtomicLong(-1);

    public final List<a.A> F() { return null; }

    /** Event-triggered progress capture, implemented by the original service. */
    public final void captureTeraboxRewardProgress() { }

    /** Nodes from a window owned by another package; F() only covers TeraBox. */
    public final List<a.A> readForeignWindow(String pkg) { return null; }

    /** Coordinate tap; last arg is the expected foreground package. */
    public final boolean m(int x, int y, String expectedPkg) { return false; }

    /** Existing verified node tap; the real implementation lives in smali. */
    public final boolean J(a.A node) { return false; }

    /** Coordinate tap with no node-tree check; for windows accessibility cannot see. */
    public final boolean tapBlind(int x, int y) { return false; }

    /** Kills a foreground store/browser and pulls TeraBox back to the front. */
    public final boolean closeStoreIfForeground() { return false; }

    public final boolean t(int globalAction) { return false; }

    public static boolean s(Context c) { return false; }

    public static void z(Context c) { }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent e) { }

    @Override
    public void onInterrupt() { }
}
