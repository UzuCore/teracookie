package com.gajae.teraboxhelper;

import android.accessibilityservice.AccessibilityService;
import android.graphics.Bitmap;
import android.hardware.HardwareBuffer;
import android.os.Build;
import android.os.Looper;
import android.view.Display;
import android.util.Log;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;

/**
 * Experimental, narrowly scoped Vungle close-X framebuffer verification.
 *
 * A *real Samsung screenshot* had an accessible X at (998,170), but that
 * 56x56 rectangle was uniformly dark. Another Vungle creative exposed the
 * same accessible X when dark at 50s and actually bright at 111s. Android
 * performAction / dispatchGesture can succeed on the dark, undrawn node
 * without the SDK closing. Only defer the already-verified primary X while
 * its corresponding rendered pixels are conclusively uniform dark.
 *
 * Never stores, logs, transmits or encodes a screenshot: only a 56x56
 * in-memory sample and coarse statistics. No activity / other package's
 * screen is inspected. If Android capture is denied, late, secure or fails,
 * FALL BACK to the original safe Vungle flow, including 160s recovery.
 */
public final class VunglePixelGate {
    private static final String TAG = "TBHelper";
    private static final String HOST = "com.dubox.drive";
    private static final long RETRY_DARK_MS = 5000L;
    private static final long KEEP_BRIGHT_MS = 1800L;
    private static final long SCREENSHOT_TIMEOUT_MS = 650L;
    private static final int MAX_CAPTURES_PER_AD = 26;
    private static long lastCaptureAgeMs = -1L;
    private static boolean lastSampleDark;
    private static boolean unavailableForAd;
    private static int capturesThisAd;
    private static int generation;

    private VunglePixelGate() { }

    public static synchronized void resetForNewAd() {
        generation++;
        lastCaptureAgeMs = -1L;
        lastSampleDark = false;
        unavailableForAd = false;
        capturesThisAd = 0;
    }

    /** Pure classification. Inputs are RGB maximum-channel pixel statistics. */
    static boolean isClearlyUnrendered(int pixelCount, int brightest,
                                       double meanMax, double stdMax) {
        return pixelCount >= 500 && brightest < 85
                && meanMax < 35.0 && stdMax < 15.0;
    }

    static int darkRetryDelayMs() { return (int) RETRY_DARK_MS; }

    static boolean shouldDeferAfterSample(boolean dark) {
        return dark;
    }

    /** Single cropped pixel summary; returned integer[bright,max,mean,std,count]. */
    private static int[] analyze(AccessibilityService.ScreenshotResult screenshot,
                                 int x, int y) {
        HardwareBuffer hardware = null;
        Bitmap hardwareBitmap = null;
        Bitmap pixels = null;
        try {
            hardware = screenshot.getHardwareBuffer();
            hardwareBitmap = Bitmap.wrapHardwareBuffer(hardware,
                    screenshot.getColorSpace());
            if (hardwareBitmap == null) return null;
            // ScreenshotResult is a hardware bitmap. Use a temporary
            // software copy for exact getPixel; both are recycled promptly.
            pixels = hardwareBitmap.copy(Bitmap.Config.ARGB_8888, false);
            if (pixels == null || x < 28 || y < 28
                    || x + 28 > pixels.getWidth()
                    || y + 28 > pixels.getHeight()) return null;
            int bright = 0;
            int centerBright = 0;
            int borderBright = 0;
            int top = 0;
            long sum = 0L;
            long sumSquare = 0L;
            int count = 0;
            for (int yy = y - 28; yy < y + 28; yy++) {
                for (int xx = x - 28; xx < x + 28; xx++) {
                    int color = pixels.getPixel(xx, yy);
                    int max = Math.max((color >>> 16) & 0xff,
                            Math.max((color >>> 8) & 0xff, color & 0xff));
                    if (max > 150) {
                        bright++;
                        if (Math.abs(xx - x) < 10 && Math.abs(yy - y) < 10) centerBright++;
                        if (Math.abs(xx - x) >= 20 || Math.abs(yy - y) >= 20) borderBright++;
                    }
                    top = Math.max(top, max);
                    sum += max;
                    sumSquare += (long) max * max;
                    count++;
                }
            }
            double mean = (double) sum / count;
            double variance = Math.max(0.0,
                    ((double) sumSquare / count) - mean * mean);
            return new int[] { bright, top, (int) Math.round(mean * 100),
                    (int) Math.round(Math.sqrt(variance) * 100), count,
                    centerBright, borderBright };
        } finally {
            if (pixels != null) pixels.recycle();
            if (hardwareBitmap != null) hardwareBitmap.recycle();
            if (hardware != null) hardware.close();
        }
    }

    private static int[] screenshotPixelStats(RewardAccessibilityService service,
                                               int x, int y) throws InterruptedException {
        final CountDownLatch complete = new CountDownLatch(1);
        final AtomicReference<AccessibilityService.ScreenshotResult> got =
                new AtomicReference<>();
        final AtomicBoolean timedOut = new AtomicBoolean(false);
        final AtomicBoolean failed = new AtomicBoolean(false);
        service.takeScreenshot(Display.DEFAULT_DISPLAY, service.getMainExecutor(),
                new AccessibilityService.TakeScreenshotCallback() {
                    @Override
                    public void onSuccess(AccessibilityService.ScreenshotResult result) {
                        if (timedOut.get()) {
                            try { result.getHardwareBuffer().close(); }
                            catch (RuntimeException ignored) { }
                        } else {
                            got.set(result);
                        }
                        complete.countDown();
                    }
                    @Override
                    public void onFailure(int errorCode) {
                        failed.set(true);
                        complete.countDown();
                    }
                });
        if (!complete.await(SCREENSHOT_TIMEOUT_MS, TimeUnit.MILLISECONDS)) {
            timedOut.set(true);
            // A callback may finish exactly as the wait expires. If it already
            // supplied the result, consume and release the buffer here.
            AccessibilityService.ScreenshotResult late = got.getAndSet(null);
            if (late != null) {
                try { late.getHardwareBuffer().close(); }
                catch (RuntimeException ignored) { }
            }
            return null;
        }
        if (failed.get()) return null;
        AccessibilityService.ScreenshotResult screenshot = got.getAndSet(null);
        if (screenshot == null) return null;
        return analyze(screenshot, x, y);
    }

    /**
     * Called only for the positively verified native Vungle primary-X path.
     * Unknown / screenshot permission denied => retain original tapping.
     * Uniform-dark => avoid wasting input, resample after >=5s.
     */
    public static boolean allowPrimaryXTouch(RewardAccessibilityService service,
                                              a.A x, long watchedMs) {
        if (service == null || x == null || watchedMs < AdTimingPolicy.MIN_CLOSE_MS
                || Build.VERSION.SDK_INT < 30 || !HOST.equals(service.o)
                // Samsung's accessibility service sometimes reports an EMPTY
                // windowClass for com.vungle.warren.ui.VungleActivity, even
                // while the exact, clickable X is positively identified.
                // The old class-name check silently bypassed every screenshot
                // in the real v0.9.209 Vungle QA. Use the verified, per-ad
                // Vungle resource-ID marker instead of an optional class string.
                || !Automation.isVungleCloseRecent()
                || !isExactPrimaryResourceId(x.c)
                || Looper.myLooper() == Looper.getMainLooper()) {
            return true;
        }
        final int myGeneration;
        synchronized (VunglePixelGate.class) {
            if (unavailableForAd || capturesThisAd >= MAX_CAPTURES_PER_AD) {
                return true;
            }
            if (lastCaptureAgeMs >= 0L && watchedMs >= lastCaptureAgeMs
                    && watchedMs - lastCaptureAgeMs
                            < (lastSampleDark ? RETRY_DARK_MS : KEEP_BRIGHT_MS)) {
                return !lastSampleDark;
            }
            capturesThisAd++;
            lastCaptureAgeMs = watchedMs;
            myGeneration = generation;
        }
        int[] stats = null;
        try {
            stats = screenshotPixelStats(service, x.a(), x.b());
        } catch (RuntimeException | InterruptedException | OutOfMemoryError ignored) {
            // No inaccessible screen capture may change the original close
            // policy. If this device denies capture, do not retry it each scan.
            if (ignored instanceof InterruptedException) {
                Thread.currentThread().interrupt();
            }
        }
        boolean dark = stats != null && isClearlyUnrendered(
                stats[4], stats[1], stats[2] / 100.0, stats[3] / 100.0);
        synchronized (VunglePixelGate.class) {
            if (myGeneration != generation) return false;
            if (stats == null) unavailableForAd = true;
            lastSampleDark = dark;
        }
        try {
            Log.i(TAG, "event vungle_x_pixel_gate {\"watchedMs\":" + watchedMs
                    + ",\"pixelsSampled\":" + (stats == null ? 0 : stats[4])
                    + ",\"brightPixels\":" + (stats == null ? -1 : stats[0])
                    + ",\"centerBrightPixels\":" + (stats == null ? -1 : stats[5])
                    + ",\"borderBrightPixels\":" + (stats == null ? -1 : stats[6])
                    + ",\"darkCandidate\":" + dark
                    + ",\"touchDeferred\":" + dark
                    + ",\"rawScreenshotStored\":false}");
        } catch (RuntimeException ignored) { }
        return !shouldDeferAfterSample(dark);
    }

    static boolean isExactPrimaryResourceId(String id) {
        return "close-or-skip-button".equals(id)
                || (id != null && id.endsWith(":id/close-or-skip-button"));
    }
}
