package com.gajae.teraboxhelper;

public final class VunglePixelGateTest {
    private static int checked;
    private static void expect(String label, boolean actual) {
        checked++;
        if (!actual) throw new AssertionError(label);
    }

    public static void main(String[] args) {
        VunglePixelGate.resetForNewAd();
        expect("dark exact-X rectangle is a no-render candidate",
                VunglePixelGate.isClearlyUnrendered(3136, 27, 6.0, 2.0));
        expect("bright visible X must remain eligible",
                !VunglePixelGate.isClearlyUnrendered(3136, 245, 57.4, 99.2));
        expect("gray icon must not be assumed absent",
                !VunglePixelGate.isClearlyUnrendered(3136, 105, 17, 2));
        expect("tiny region cannot be considered a real screenshot",
                !VunglePixelGate.isClearlyUnrendered(5, 5, 4, 1));
        expect("saturated region cannot be considered missing X",
                !VunglePixelGate.isClearlyUnrendered(3136, 70, 62, 3));
        expect("dark screenshot temporarily defers touch",
                VunglePixelGate.shouldDeferAfterSample(true));
        expect("bright screenshot allows original close path",
                !VunglePixelGate.shouldDeferAfterSample(false));
        expect("only spaced, bounded retries",
                VunglePixelGate.darkRetryDelayMs() >= 5000);
        expect("exact Vungle primary X is accepted",
                VunglePixelGate.isExactPrimaryResourceId("close-or-skip-button"));
        expect("namespaced exact Vungle primary X is accepted",
                VunglePixelGate.isExactPrimaryResourceId(
                        "com.dubox.drive:id/close-or-skip-button"));
        expect("Vungle secondary X must not be classified as primary",
                !VunglePixelGate.isExactPrimaryResourceId(
                        "android-product-view-close-button"));
        expect("other close buttons must not be classified as Vungle primary",
                !VunglePixelGate.isExactPrimaryResourceId("close"));
        expect("missing id is not a Vungle primary X",
                !VunglePixelGate.isExactPrimaryResourceId(null));
        System.out.println("VUNGLE_PIXEL_GATE_OK checks=" + checked);
    }
}
