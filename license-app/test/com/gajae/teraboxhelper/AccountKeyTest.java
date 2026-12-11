package com.gajae.teraboxhelper;

/**
 * Guards the account identity rule.
 *
 * The live data on 11-09 showed the same account reading "accountD-storage", "30GB" and
 * "14.7TB", and two different accounts both reading "14.7TB". Keying rounds and
 * the stage ledger on the capacity therefore split one account's history across
 * ids and merged another account's history into it. REA inspection of TeraBox
 * 3.12.1 confirmed the masked address (PersonalInfoActivity -> Account.getEmail
 * -> AccountInfo.getBindEmail) is the stable value on screen, but it is masked,
 * so it may only LINK a new capacity to an id that already holds the history.
 */
public final class AccountKeyTest {

    private static int failed = 0;

    public static void main(String[] args) {
        // Nothing learned yet: the capacity is all we have.
        check("unknown account keeps capacity",
                "14.7TB", Automation.resolveAccountKey("14.7TB", "", "", "14.7TB"));

        // A capacity already paired with an address and unchanged: stay on it.
        check("same capacity stays put",
                "14.7TB", Automation.resolveAccountKey(
                        "14.7TB", "acco***tB@example.com", "14.7TB", "14.7TB"));

        // The real failure: bonus space moved accountD-storage to 30GB for the same account.
        // The address was seen with accountD-storage and accountD-storage is still the key in force,
        // so the reading must be filed under accountD-storage, not split onto 30GB.
        check("bonus space does not split the account",
                "accountD-storage", Automation.resolveAccountKey(
                        "30GB", "acco***tD@example.com", "accountD-storage", "accountD-storage"));

        // Shared storage capacity (e.g. two distinct 30GB accounts):
        check("shared storage keeps bare key when uncontested", "30GB",
                Automation.sharedStorageAccountId("30GB", "accountB@example.com", false));
        check("shared storage splits key when another email owns it",
                "30GB:accountd@example.com",
                Automation.sharedStorageAccountId("30GB", "AccountD@example.com", true));
        check("same storage switch succeeds when picked email differs", true,
                Automation.isAccountSwitchChanged("30GB", "30GB", "accountD@example.com", false));
        check("same storage switch fails when picked email matches current", false,
                Automation.isAccountSwitchChanged("30GB", "30GB", "accountB@example.com", true));
        check("different storage switch succeeds", true,
                Automation.isAccountSwitchChanged("10.8TB", "30GB", "accountD@example.com", false));
        check("empty after storage never counts as changed", false,
                Automation.isAccountSwitchChanged("30GB", "", "accountD@example.com", false));

        // Same shape, the other direction seen in the logs.
        check("renewed capacity does not split the account",
                "30GB", Automation.resolveAccountKey(
                        "14.7TB", "acco***tC@example.com", "30GB", "30GB"));

        // A stale pairing must not resurrect an id the ledger has left behind:
        // the account already moved to 30GB, so a accountD-storage reading is a different
        // account (or unlinked data) and must not pull the key back.
        check("stale pairing is ignored",
                "14.7TB", Automation.resolveAccountKey(
                        "14.7TB", "acco***tD@example.com", "accountD-storage", "30GB"));

        // Empty storage reads as unknown rather than inventing a key.
        check("empty storage", "", Automation.resolveAccountKey("", "a@b.c", "30GB", "30GB"));
        check("null storage", "", Automation.resolveAccountKey(null, "a@b.c", "30GB", "30GB"));

        // A null/absent current key cannot authorise relinking.
        check("no current key does not relink",
                "30GB", Automation.resolveAccountKey(
                        "30GB", "acco***tD@example.com", "accountD-storage", ""));

        // After the 0.9.87 backfill, an upgraded install resolves to the same key it
        // used before, which is what keeps the counters and ledger in one place.
        check("backfilled pairing relinks on the next capacity change",
                "accountD-storage", Automation.resolveAccountKey(
                        "30GB", "acco***tD@example.com", "accountD-storage", "accountD-storage"));

        // Shared storage capacity (e.g. two distinct 30GB accounts):
        check("shared storage keeps bare key when uncontested", "30GB",
                Automation.sharedStorageAccountId("30GB", "accountB@example.com", false));
        check("shared storage splits key when another email owns it",
                "30GB:accountd@example.com",
                Automation.sharedStorageAccountId("30GB", "AccountD@example.com", true));
        check("same storage switch succeeds when picked email differs", true,
                Automation.isAccountSwitchChanged("30GB", "30GB", "accountD@example.com", false));
        check("same storage switch fails when picked email matches current", false,
                Automation.isAccountSwitchChanged("30GB", "30GB", "accountB@example.com", true));
        check("different storage switch succeeds", true,
                Automation.isAccountSwitchChanged("10.8TB", "30GB", "accountD@example.com", false));
        check("empty after storage never counts as changed", false,
                Automation.isAccountSwitchChanged("30GB", "", "accountD@example.com", false));

        // Row text: the address must win over the display name, because three of the
        // four accounts on this device share the name "Account Holder".
        check("address beats the shared display name",
                "acco***tB@example.com", Automation.accountLabel(
                        "acco***tB@example.com", "\ubcc0\uc7ac\uc77c", "accountB-storage"));
        check("name used when no address yet",
                "\ubcc0\uc7ac\uc77c", Automation.accountLabel("", "\ubcc0\uc7ac\uc77c", "accountB-storage"));
        check("capacity used when neither is known",
                "accountB-storage", Automation.accountLabel("", "", "accountB-storage"));
        check("blank address falls through", "\ubcc0\uc7ac\uc77c",
                Automation.accountLabel("   ", "\ubcc0\uc7ac\uc77c", "accountB-storage"));

        // The account card builds two children per account (label + progress track)
        // and must not cap the count. The card used to declare exactly three rows in
        // the layout, and later four, so every account past that number was counted
        // in the heading but never drawn. These cases lock the arithmetic so a future
        // "just add another row" edit is caught here instead of on the device.
        check("no accounts still draws one placeholder row", 1, Automation.accountRowChildCount(0));
        check("one account draws 2 children", 2, Automation.accountRowChildCount(1));
        check("four accounts draw 8 children", 8, Automation.accountRowChildCount(4));
        check("five accounts draw 10 children", 10, Automation.accountRowChildCount(5));
        check("twelve accounts draw 24 children", 24, Automation.accountRowChildCount(12));

        // Email spelling: the picker gives the full address, the personal-info page
        // gives the masked one, and both feed the same storage pairing. The rule is
        // "keep the first (n-7) characters, then four stars, then the last three" and
        // needs at least 8 characters in the local part.
        check("mask accountA", "a****ntA@example.com",
                Automation.maskEmail("accountA@example.com"));
        check("mask accountB", "a****ntB@example.com",
                Automation.maskEmail("accountB@example.com"));
        check("mask accountC", "a****ntC@example.com",
                Automation.maskEmail("accountC@example.com"));
        check("mask accountD", "a****ntD@example.com",
                Automation.maskEmail("accountD@example.com"));
        // A long local part keeps more of its prefix.
        check("mask keeps the prefix", "longerlocal****ent@example.com",
                Automation.maskEmail("longerlocalpartent@example.com"));
        // Any address shape must work. Short local parts get a shorter mask instead
        // of "" so an account can never become unmatchable.
        check("mask 7 chars", "ab***4@example.com",
                Automation.maskEmail("abc1234@example.com"));
        check("mask 5 chars", "ab***e@example.com",
                Automation.maskEmail("abcde@example.com"));
        check("mask 4 chars", "a***d@example.com",
                Automation.maskEmail("abcd@example.com"));
        check("mask 3 chars", "a***@example.com",
                Automation.maskEmail("abc@example.com"));
        check("mask 2 chars", "a***@example.com",
                Automation.maskEmail("ab@example.com"));
        // Masked input unchanged, and unusable input rejected.
        check("masked input unchanged", "",
                Automation.maskEmail("acco***tD@example.com"));
        check("no domain unmmaskable", "", Automation.maskEmail("accountA"));
        check("null unmmaskable", "", Automation.maskEmail(null));
        // The mask must round-trip through the matcher for every shape.
        for (String addr : new String[]{
                "accountA@example.com", "a@b.co", "verylonglocalpart@x.y",
                "korean.user@example.kr", "x9@example.com"}) {
            String masked = Automation.maskEmail(addr);
            check("mask round-trip " + addr + " via " + masked, true,
                    Automation.emailMatches(addr, masked));
        }

        // The "보상 완료" panel means the reward is already granted. Measured on
        // 11-10: it is up 3.4s after the ad closes while the round waited 13.7s, so
        // recognising it is what allows the wait to be cut. Both nodes are required -
        // tv_gold_count alone also appears on the Gold shop page, and tv_get_success
        // alone on a failed-claim panel.
        check("both nodes confirm the reward", Boolean.TRUE,
                Automation.isRewardConfirmedScreen(java.util.Arrays.asList(
                        node("com.dubox.drive:id/tv_get_success"),
                        node("com.dubox.drive:id/tv_gold_count"))));
        check("gold count alone is not a confirmation", Boolean.FALSE,
                Automation.isRewardConfirmedScreen(java.util.Arrays.asList(
                        node("com.dubox.drive:id/tv_gold_count"))));
        check("success label alone is not a confirmation", Boolean.FALSE,
                Automation.isRewardConfirmedScreen(java.util.Arrays.asList(
                        node("com.dubox.drive:id/tv_get_success"))));
        check("empty tree is not a confirmation", Boolean.FALSE,
                Automation.isRewardConfirmedScreen(java.util.Collections.<a.A>emptyList()));

        // A creative that never loaded "returns" after a few seconds with nothing paid.
        // Measured on 11-10: 2-5s paid 0 of 9, 5-15s paid 1 of 1, 45-70s paid 140 of 150.
        // Those short ones must retry the ad instead of counting as a failed round.
        check("2.3s is a load failure", Boolean.TRUE, Automation.wasAdLoadFailure(2300L));
        check("143ms is a load failure", Boolean.TRUE, Automation.wasAdLoadFailure(143L));
        check("4.9s is a load failure", Boolean.TRUE, Automation.wasAdLoadFailure(4900L));
        check("5.0s is not a load failure", Boolean.FALSE,
                Automation.wasAdLoadFailure(Automation.loadFailureThresholdMs()));
        check("one ms under the threshold is a load failure", Boolean.TRUE,
                Automation.wasAdLoadFailure(Automation.loadFailureThresholdMs() - 1L));
        check("a long creative is not a failure", Boolean.FALSE,
                Automation.wasAdLoadFailure(Automation.loadFailureThresholdMs() + 50000L));

        // The smali guard calls this no-arg form, so pin its behaviour end to end.
        // A fresh process has no start time, so it must decline rather than retry.
        Automation.resetLoadCheckForTest();
        check("no start time declines", Boolean.FALSE,
                Automation.shouldRetryAsLoadFailure());

        // With a start time set and no delay, the watch is 0ms old -> a load failure.
        Automation.markAdStarted();
        int before = Automation.loadRetryCount();
        check("a just-started ad is a load failure", Boolean.TRUE,
                Automation.shouldRetryAsLoadFailure());
        check("a load-failure retry is counted", before + 1,
                Automation.loadRetryCount());
        Automation.resetLoadCheckForTest();

        // A screen with nothing tappable and no ids is inert: the only exit is Back.
        // Measured on 11-10: nodeCount=24, candidates="" -> three rounds failed in
        // 2.5s each. But a tree that has any clickable node or any id must be left to
        // the normal paths, or this would fire on the benefits page itself.
        check("no tags and nothing clickable is inert", Boolean.TRUE,
                Automation.isUntaggedSurface(java.util.Arrays.asList(
                        node(""), node(""), node(""))));
        check("one clickable node is not inert", Boolean.FALSE,
                Automation.isUntaggedSurface(java.util.Arrays.asList(
                        node(""), clickableNode(""), node(""))));
        check("one tagged node is not inert", Boolean.FALSE,
                Automation.isUntaggedSurface(java.util.Arrays.asList(
                        node(""), node("com.dubox.drive:id/watch"))));
        check("empty tree is not inert", Boolean.FALSE,
                Automation.isUntaggedSurface(java.util.Collections.<a.A>emptyList()));

        // The 400ms sampler caught the "보상 완료" panel 2.4s after the ad closed, with a
        // clickable id/close on it. Closing it there is what the round's 13.6s wait was
        // for a promo modal that has nothing to do with this reward. 11 rounds that took
        // this early path judged in a 1.7s median at 91% paid, versus 14.2s / 88% - so
        // the panel must be recognised, and a screen without it must not be acted on.
        check("both nodes confirm the reward panel", Boolean.TRUE,
                Automation.isRewardConfirmedScreen(java.util.Arrays.asList(
                        node("com.dubox.drive:id/tv_get_success"),
                        node("com.dubox.drive:id/tv_gold_count"))));
        check("a bare close button is not the reward panel", Boolean.FALSE,
                Automation.isRewardConfirmedScreen(java.util.Arrays.asList(
                        node("com.dubox.drive:id/close"))));

        // clearAdStart must NOT drop the load-check start: it runs at
        // ad_returned_naturally, before the verdict path reads the duration. Clearing it
        // there made every evaluation read watchedMs -1 (0.9.131 probe) and the guard
        // could never fire. The start is instead consumed by the guard itself.
        Automation.resetLoadCheckForTest();
        Automation.markAdStarted();
        Automation.clearAdStart();
        int beforeClear = Automation.loadRetryCount();
        check("clearAdStart keeps the load-check start", Boolean.TRUE,
                Automation.shouldRetryAsLoadFailure());
        check("a retry is counted once", beforeClear + 1, Automation.loadRetryCount());
        check("the start is consumed after the decision", Boolean.FALSE,
                Automation.shouldRetryAsLoadFailure());
        check("a second evaluation does not count again", beforeClear + 1,
                Automation.loadRetryCount());

        // A full-screen WebView with no id is the inert surface run25 hit: candidates was
        // exactly "android.webkit.WebView clk=true box=0,89-1080,2340", so taps landed on
        // the page body. A WebView that carries an id is a real TeraBox page, and any
        // other tappable node means a normal matcher can act.
        check("a bare full-screen WebView is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        webViewNode(""), node("android:id/statusBarBackground")), 1080, 2400));
        // MBridge leaves its video container behind after the ad ends; run34 showed it as
        // the only candidate and three attempts tapped it with no effect.
        check("a leftover MBridge container is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        clickableNode("com.dubox.drive:id/mbridge_vfpv"),
                        node("android:id/statusBarBackground")), 1080, 2400));
        // run1111 rounds 16-18: a tree of nothing but mlc_pre_loader nodes, all
        // clk=false, with the container vis=true (the icon's box was 0,89-14,176). Nothing
        // could be tapped and three rounds failed in eight seconds.
        check("a stuck preloader with nothing tappable is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        visibleOnlyNode("mlc_pre_loader_container"),
                        visibleOnlyNode("mlc_pre_loader_icon")), 1080, 2400));
        check("a stuck preloader reports its kind", "preloader",
                Automation.inertSurfaceKind(java.util.Arrays.asList(
                        visibleOnlyNode("mlc_pre_loader_container")), 1080, 2400));
        // The exact run42 tree: the container plus a sound toggle, countdown text, TikTok
        // artwork and feedback/privacy labels. None of those dismiss the ad, but the sound
        // toggle is clk=true, and treating that as "something tappable" made the matcher
        // bail out - the escape never fired even though mbridge_vfpv was on screen 3 times.
        check("run42's real tree (container + ad chrome) is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        clickableNode("com.dubox.drive:id/mbridge_vfpv"),
                        invisibleNode("com.dubox.drive:id/mbridge_top_control"),
                        adChromeNode("com.dubox.drive:id/mbridge_tv_count", "android.widget.TextView"),
                        adChromeNode("com.dubox.drive:id/mbridge_sound_switch", "android.widget.ImageView"),
                        adChromeNode("feedback", "android.widget.TextView")), 1080, 2400));
        // The exact run34 tree: mbridge_vfpv (tappable), mbridge_top_control (not tappable,
        // not visible) and a bare WebView (tappable). Both tappable nodes are allowed, so
        // the matcher must report the surface rather than bail out on the WebView.
        check("run34's exact tree (mbridge + bare WebView) is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        clickableNode("com.dubox.drive:id/mbridge_vfpv"),
                        invisibleNode("com.dubox.drive:id/mbridge_top_control"),
                        webViewNode("")), 1080, 2400));
        // Pangle's container, observed in run35 round 7: tt_video_reward_container.
        check("a leftover Pangle container is inert", Boolean.TRUE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        clickableNode("tt_video_reward_container"),
                        node("android:id/statusBarBackground")), 1080, 2400));
        check("a WebView with an id is a real page", Boolean.FALSE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        webViewNode("com.dubox.drive:id/web_view")), 1080, 2400));
        check("a WebView plus a close button is not inert", Boolean.FALSE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        webViewNode(""), clickableNode("com.dubox.drive:id/close")), 1080, 2400));
        check("no WebView at all is not inert", Boolean.FALSE,
                Automation.isWebViewOnlySurface(java.util.Arrays.asList(
                        clickableNode(""), node("")), 1080, 2400));
        check("empty tree is not a WebView surface", Boolean.FALSE,
                Automation.isWebViewOnlySurface(java.util.Collections.<a.A>emptyList(), 1080, 2400));

        // A round's promo counter starts at its FIRST attempt. Clearing it only at round
        // end carried the previous round's count across the boundary: run36 logged
        // target_promo_dismissed for round 14 while the abandonment event still reported
        // round 13.

        // The "2-promo" banner keys on (round, attempt). It must fire on the SECOND popup
        // of one ad and never on the first - an earlier build stopped the run on a first
        // popup: 1112-2 logged the stop right after target_promo_dismissed {"promos":1}.
        check("first popup of an attempt is not 2-promo", Boolean.FALSE,
                Automation.promoDismissedThisAttempt(1, 1));
        Automation.notePromoDismissedThisAttempt();
        check("second popup of the same attempt is 2-promo", Boolean.TRUE,
                Automation.promoDismissedThisAttempt(1, 1));
        // One popup in attempt 1 plus one popup in attempt 2 is two ordinary ads, not the
        // ad the user means, so the counter has to reset across attempts.
        check("attempt 2 starts from zero", Boolean.FALSE,
                Automation.promoDismissedThisAttempt(1, 2));
        Automation.notePromoDismissedThisAttempt();
        check("attempt 2 second popup is detected", Boolean.TRUE,
                Automation.promoDismissedThisAttempt(1, 2));
        // A new run restarts at attempt 1, so the round key has to reset the counter too;
        // otherwise the first popup of round 2 would look like a second one.
        check("round 2 attempt 1 starts from zero", Boolean.FALSE,
                Automation.promoDismissedThisAttempt(2, 1));

        // miBridge labels its counter "28s left to be rewarded" (mbridge_tv_count), not a
        // bare "28s". It matched the English-phrase branch, which used to return true
        // without marking the countdown - so roundDeadlineMs stayed at 120s instead of
        // 300s and a live Temu ad was force-stopped mid-watch (1113-run7 round 5).
        check("miBridge counter text is a countdown", Boolean.TRUE,
                Automation.hasRewardCountdown(java.util.Arrays.asList(
                        textNode("mbridge_tv_count", "28s left to be rewarded"))));
        check("a bare Pangle ticker is a countdown", Boolean.TRUE,
                Automation.hasRewardCountdown(java.util.Arrays.asList(textNode("", "242s"))));
        check("a Korean ticker is a countdown", Boolean.TRUE,
                Automation.hasRewardCountdown(java.util.Arrays.asList(textNode("", "28초"))));
        check("ordinary text is not a countdown", Boolean.FALSE,
                Automation.hasRewardCountdown(java.util.Arrays.asList(
                        textNode("", "오늘 선택 완료"))));

        // A Pangle creative on 11-17 held its X in the top-right corner as three nested
        // untagged nodes, every one clickable=false, so no click matcher saw it and a live
        // ad burned the whole deadline. Coordinates are the exact ones from that dump.
        check("a top-right untagged X is detected", Boolean.TRUE,
                Automation.hasTopRightCloseIcon(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                                908, 159, 1035, 294),
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                956, 207, 1009, 263)), 1080, 2400));
        int[] centre = Automation.topRightCloseCentre(java.util.Arrays.asList(
                a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                        908, 159, 1035, 294),
                a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                        956, 207, 1009, 263)), 1080, 2400);
        check("the wrapper centre is reported", Boolean.TRUE, centre != null);
        if (centre != null) {
            // The glyph (Image 956,207-1009,263 -> 982,235), not the wrapper's 971,226:
            // tapping the wrapper centre did nothing on a live ad.
            check("centre x is the glyph's 982", Boolean.TRUE, Math.abs(centre[0] - 982) <= 2);
            check("centre y is the glyph's 235", Boolean.TRUE, Math.abs(centre[1] - 235) <= 2);
        }
        check("a top-right X without its wrapper is not detected", Boolean.FALSE,
                Automation.hasTopRightCloseIcon(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                956, 207, 1009, 263)), 1080, 2400));
        check("the surface is classified as top_right_x", "top_right_x",
                Automation.inertSurfaceKind(java.util.Arrays.asList(
                        a.A.of("com.dubox.teraboxhelper", "android.widget.FrameLayout",
                                "com.dubox.drive:id/tt_video_reward_container", "",
                                true, true, 0, 89, 1080, 2340),
                        a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                                908, 159, 1035, 294),
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                956, 207, 1009, 263)), 1080, 2400));

        // A failed creative load must not spend an attempt: on 11-20 three rounds hit
        // ad_load_failed_retrying on attempt 3 and went straight to round_failed in the
        // same millisecond. The cap keeps a never-arriving creative from looping forever.
        Automation.resetLoadRetryBudget();
        check("load retry 1 allowed", Boolean.TRUE, Automation.loadRetryAllowedThisRound());
        check("load retry 2 allowed", Boolean.TRUE, Automation.loadRetryAllowedThisRound());
        check("load retry 3 allowed", Boolean.TRUE, Automation.loadRetryAllowedThisRound());
        check("load retry 4 refused", Boolean.FALSE, Automation.loadRetryAllowedThisRound());
        Automation.resetLoadRetryBudget();
        check("a new round refills the allowance", Boolean.TRUE,
                Automation.loadRetryAllowedThisRound());

        // Only "취소" is the popup that means 2-promo. The same matcher also catches other
        // dismiss buttons, and 1112-4 fired on "나중에".
        check("취소 is the 2-promo label", Boolean.TRUE,
                Automation.isManualCheckPromoLabel("취소"));
        check("나중에 is not the 2-promo label", Boolean.FALSE,
                Automation.isManualCheckPromoLabel("나중에"));
        check("a null label is not the 2-promo label", Boolean.FALSE,
                Automation.isManualCheckPromoLabel(null));

        // run2 had four timeouts on a screen whose only close affordance was an untagged
        // icon in the top-left corner: "View 28,105-126,243" plus
        // "Image 61,179-90,207", both clk=false. A tap at 77,174 closes it, and that is
        // the same coordinate_gesture that succeeds on the tagged controls.
        check("a corner X icon pair is detected", Boolean.TRUE,
                Automation.hasCornerCloseIcon(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                                28, 105, 126, 243),
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                61, 179, 90, 207)), 1080, 2400));
        check("a corner X reports its kind", "corner_x",
                Automation.inertSurfaceKind(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                                28, 105, 126, 243),
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                61, 179, 90, 207)), 1080, 2400));
        // The same shapes in the middle of the screen are ad artwork, not an X.
        check("a centred icon pair is not a corner X", Boolean.FALSE,
                Automation.hasCornerCloseIcon(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.view.View", "", "", false, true,
                                400, 900, 498, 1038),
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                433, 974, 462, 1002)), 1080, 2400));
        check("a lone glyph is not a corner X", Boolean.FALSE,
                Automation.hasCornerCloseIcon(java.util.Arrays.asList(
                        a.A.of("com.dubox.drive", "android.widget.Image", "", "", false, true,
                                61, 179, 90, 207)), 1080, 2400));

        if (failed > 0) {
            System.out.println("ACCOUNT_KEY_FAILED=" + failed);
            System.exit(1);
        }
        System.out.println("ACCOUNT_KEY_OK");
    }

    private static a.A node(String resourceId) {
        return a.A.of("com.dubox.drive", "android.widget.TextView", resourceId,
                "", false, true);
    }

    /** A visible text node carrying content, for label-based matchers. */
    private static a.A textNode(String resourceId, String label) {
        return a.A.of("com.dubox.drive", "android.widget.TextView", resourceId,
                label, false, true);
    }

    private static a.A clickableNode(String resourceId) {
        return a.A.of("com.dubox.drive", "android.widget.Button", resourceId,
                "", true, true);
    }

    private static a.A webViewNode(String resourceId) {
        return a.A.of("com.dubox.drive", "android.webkit.WebView", resourceId,
                "", true, true);
    }

    private static a.A invisibleNode(String resourceId) {
        return a.A.of("com.dubox.drive", "android.widget.RelativeLayout", resourceId,
                "", false, false);
    }

    /** Visible but not tappable - the stuck-preloader shape. */
    private static a.A visibleOnlyNode(String resourceId) {
        return a.A.of("com.dubox.drive", "android.widget.RelativeLayout", resourceId,
                "", false, true);
    }

    private static a.A adChromeNode(String resourceId, String className) {
        return a.A.of("com.dubox.drive", className, resourceId, "", true, true);
    }

    private static void check(String what, Boolean expected, boolean actual) {
        check(what, expected.booleanValue(), actual ? Boolean.TRUE : Boolean.FALSE);
    }

    private static void check(String what, boolean expected, boolean actual) {
        check(what, expected, actual ? Boolean.TRUE : Boolean.FALSE);
    }

    private static void check(String what, boolean expected, Boolean actual) {
        if (actual != null && expected == actual.booleanValue()) {
            return;
        }
        failed++;
        System.out.println("FAIL " + what + ": expected " + expected + " got " + actual);
    }

    private static void check(String what, String expected, String actual) {
        if (expected == null ? actual == null : expected.equals(actual)) {
            return;
        }
        failed++;
        System.out.println("FAIL " + what + ": expected " + expected + " got " + actual);
    }

    private static void check(String what, int expected, int actual) {
        if (expected == actual) {
            return;
        }
        failed++;
        System.out.println("FAIL " + what + ": expected " + expected + " got " + actual);
    }
}
