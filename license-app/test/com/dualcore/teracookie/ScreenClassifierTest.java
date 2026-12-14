package com.dualcore.teracookie;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** Screen-shape regression independent of the Android accessibility service. */
public final class ScreenClassifierTest {
    private static int count;

    private static void check(String caseName, boolean actual, boolean expected) {
        if (actual != expected) throw new AssertionError(caseName + ": " + actual);
        count++;
    }

    private static a.A node(String pkg, String cls, String id, String label,
                            boolean clickable, boolean visible) {
        return a.A.of(pkg, cls, id, label, clickable, visible);
    }

    public static void main(String[] args) {
        String pkg = "com.dubox.drive";
        a.A spinner = node(pkg, "android.widget.ProgressBar", "tt_loading_icon", "",
                false, true);
        a.A webview = node(pkg, "android.webkit.WebView", null, "", false, true);
        a.A layout = node(pkg, "android.widget.FrameLayout", null, "", false, true);
        a.A tappable = node(pkg, "android.widget.Button", null, "", true, true);
        a.A finish = node(pkg, "android.widget.TextView", "app:id/tv_get_success", "", false, true);
        a.A gold = node(pkg, "android.widget.TextView", "app:id/tv_gold_count", "", false, true);

        check("null pangle", ScreenClassifier.pangleLoading(null), false);
        check("loading element", ScreenClassifier.pangleLoading(Arrays.asList(spinner)), true);
        check("normal webview", ScreenClassifier.pangleLoading(Arrays.asList(webview)), false);
        check("loading dialog", ScreenClassifier.hostLoadingDialog(Arrays.asList(spinner)), true);
        check("foreign surface", ScreenClassifier.hostLoadingDialog(Arrays.asList(
                spinner, node("com.android.vending", "View", null, "Loading", false, true))), false);
        check("host loading text", ScreenClassifier.hostLoadingDialog(Arrays.asList(
                node(pkg, "TextView", null, "로딩 중", false, true))), true);
        check("reward needs both", ScreenClassifier.rewardConfirmed(Arrays.asList(finish)), false);
        check("reward both", ScreenClassifier.rewardConfirmed(Arrays.asList(finish, gold)), true);
        gold.h = false;
        check("reward hidden gold", ScreenClassifier.rewardConfirmed(Arrays.asList(finish, gold)), false);
        gold.h = true;
        check("foreign reward panel rejected", ScreenClassifier.rewardPanelFlags(Arrays.asList(
                node("com.android.vending", "TextView", "x/tv_get_success", "", false, true))) == 0, true);
        check("panel flags", ScreenClassifier.rewardPanelFlags(Arrays.asList(finish, gold,
                node(pkg, "FrameLayout", "app:id/fl_continue", "", true, true))) == 15, true);
        check("reward panel skips home-only bag", ScreenClassifier.skipHomeBonusBagSearch(
                Arrays.asList(finish, gold)), true);
        check("Gold centre skips home-only bag", ScreenClassifier.skipHomeBonusBagSearch(
                Arrays.asList(node(pkg, "TextView", "", "\ucd9c\uc11d\uccb4\ud06c", false, true))), true);
        check("home still scans for bag", ScreenClassifier.skipHomeBonusBagSearch(
                Arrays.asList(node(pkg, "View", "app:id/bonus_bag", "", false, true))), false);
        check("foreign fake panel not trusted", ScreenClassifier.skipHomeBonusBagSearch(
                Arrays.asList(node("com.android.vending", "TextView", "other/tv_get_success", "", false, true),
                              node("com.android.vending", "TextView", "other/tv_gold_count", "", false, true))), false);
        check("exact Korean gift card fallback", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node(pkg, "TextView", "", "\uae30\ud504\ud2b8\uce74\ub4dc", false, true))), true);
        check("exact Gold centre fallback", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node(pkg, "TextView", "", "gold \uc13c\ud130", false, true))), true);
        check("English gift card fallback", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node(pkg, "TextView", "", "Gift Card", false, true))), true);
        check("do not confuse foreign gift card", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node("com.android.vending", "TextView", "", "Gift Card", false, true))), false);
        check("no generic gift card subtitle", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node(pkg, "TextView", "", "Gift Card promotion", false, true))), false);
        check("no hidden gift card", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(node(pkg, "TextView", "", "Gift Card", false, false))), false);
        a.A disabledGift = node(pkg, "TextView", "", "Gift Card", false, true);
        disabledGift.g = false;
        check("no disabled gift card", ScreenClassifier.safeGiftCardFallbackVisible(
                Arrays.asList(disabledGift)), false);
        check("no link on empty screen", ScreenClassifier.safeGiftCardFallbackVisible(
                Collections.<a.A>emptyList()), false);
        check("fallback refuses one snapshot", ScreenClassifier.giftCardFallbackReady(
                8500L, 1, true, false), false);
        check("fallback refuses early loading", ScreenClassifier.giftCardFallbackReady(
                7999L, 10, true, false), false);
        check("fallback accepts stable home after eight seconds", ScreenClassifier.giftCardFallbackReady(
                8000L, 2, true, false), true);
        check("fallback refuses no link", ScreenClassifier.giftCardFallbackReady(
                8500L, 3, false, false), false);
        check("fallback refuses stuck recovery", ScreenClassifier.giftCardFallbackReady(
                8500L, 3, true, true), false);
        check("blank webview", ScreenClassifier.blankWebView(Arrays.asList(layout, webview)), true);
        check("blank refuses tap", ScreenClassifier.blankWebView(Arrays.asList(layout, webview, tappable)), false);
        check("inert empty", ScreenClassifier.untaggedSurface(Collections.<a.A>emptyList()), false);
        check("inert shape", ScreenClassifier.untaggedSurface(Arrays.asList(webview)), true);
        check("inert refuses tap", ScreenClassifier.untaggedSurface(Arrays.asList(webview, tappable)), false);
        check("gold checkin", ScreenClassifier.goldCentreCheckIn(Arrays.asList(
                node(pkg, "TextView", null, "출석체크", false, true))), true);
        check("benefit present", ScreenClassifier.goldCentreCheckIn(Arrays.asList(
                node(pkg, "TextView", null, "출석체크", false, true),
                node(pkg, "TextView", null, "일일 혜택", false, true))), false);
        check("compact no close", ScreenClassifier.noCloseAdSurface(
                Arrays.asList(webview), 1080, 2400), true);
        check("explicit close", ScreenClassifier.noCloseAdSurface(Arrays.asList(
                node(pkg, "Button", "app:id/close", "", true, true)), 1080, 2400), false);
        check("full screen only", ScreenClassifier.noCloseAdSurface(Arrays.asList(
                a.A.of(pkg, "WebView", null, "", false, true, 0, 0, 1080, 2340)),
                1080, 2400), false);
        // A full-screen node on a small phone must not look "compact": the old
        // fixed 1000x2000 test did exactly that on a 720x1600 screen.
        check("full screen on a small phone", ScreenClassifier.noCloseAdSurface(Arrays.asList(
                a.A.of(pkg, "WebView", null, "", false, true, 0, 0, 720, 1600)),
                720, 1600), false);

        // tapBonusBag early exit, measured 2026-11-25: after a force-stop the
        // worker waited the full twelve seconds for a chest that could not exist.
        check("bag: normal home keeps polling", ScreenClassifier.bonusBagStopReason(
                Arrays.asList(node(pkg, "TextView", "app:id/tv_title", "TeraBox", false, true)), false) == null, true);
        check("bag: host loading stops", ScreenClassifier.STOP_HOST_LOADING.equals(
                ScreenClassifier.bonusBagStopReason(
                        Arrays.asList(node(pkg, "TextView", "app:id/tv_title", "TeraBox", false, true)), true)), true);
        check("bag: dead webview stops", ScreenClassifier.STOP_DEAD_WEBVIEW.equals(
                ScreenClassifier.bonusBagStopReason(Arrays.asList(
                        node(pkg, "FrameLayout", null, "", false, true),
                        node(pkg, "WebView", null, "", false, true)), false)), true);
        check("bag: empty tree keeps polling", ScreenClassifier.bonusBagStopReason(
                Collections.<a.A>emptyList(), true) == null, true);
        check("bag: reward panel stops", ScreenClassifier.STOP_REWARD_PANEL.equals(
                ScreenClassifier.bonusBagStopReason(Arrays.asList(finish, gold), false)), true);
        check("bag: gold centre stops", ScreenClassifier.STOP_GOLD_CENTRE.equals(
                ScreenClassifier.bonusBagStopReason(Arrays.asList(
                        node(pkg, "TextView", null, "출석체크", false, true)), false)), true);
        check("bag: foreign app stops", ScreenClassifier.STOP_FOREIGN_APP.equals(
                ScreenClassifier.bonusBagStopReason(Arrays.asList(
                        node("com.android.settings", "TextView", "id/x", "Settings", false, true)), false)), true);
        // Regression, Motorola 2026-11-25: the helper's own MainActivity was the
        // top window, so this returned foreign_app after 5.2s while TeraBox's ad
        // was still opening. Our own package must never count as foreign.
        check("bag: own window is not foreign", ScreenClassifier.bonusBagStopReason(
                Arrays.asList(
                        node("com.dualcore.teracookie", "TextView", "app:id/title", "테라쫀쿠", false, true),
                        node(pkg, "TextView", "app:id/home", "TeraBox", false, true)), false) == null, true);
        check("bag: one clickable keeps polling", ScreenClassifier.bonusBagStopReason(
                Arrays.asList(node(pkg, "FrameLayout", null, "", false, true),
                        node(pkg, "WebView", null, "", false, true),
                        node(pkg, "Button", null, "", true, true)), false) == null, true);

        // Timeout diagnostics: the shape line must describe exactly the facts
        // that decide bonusBagStopReason, and never include label text.
        String shape = Automation.bonusBagShape(Arrays.asList(
                node(pkg, "WebView", "app:id/w", "secret text", false, true),
                node(pkg, "FrameLayout", null, "", true, true),
                node("com.android.settings", "TextView", null, "", false, true)));
        check("shape: visible count", shape.contains("nodes=3"), true);
        check("shape: ids", shape.contains("ids=1"), true);
        check("shape: labels", shape.contains("labels=1"), true);
        check("shape: clickable", shape.contains("clickable=1"), true);
        check("shape: webviews", shape.contains("webviews=1"), true);
        check("shape: foreign", shape.contains("foreign=1"), true);
        check("shape: no label text", shape.contains("secret text"), false);
        check("shape: null tree", "null".equals(Automation.bonusBagShape(null)), true);

        // Motorola App info page, measured 2026-11-25: the actions have no
        // resource ids; each label is a non-clickable TextView inside an
        // anonymous clickable View. findForceStopButton must resolve to that
        // container, and must never resolve to the adjacent Uninstall action.
        a.A openAction = a.A.of(pkg, "android.view.View", null, "", true, true, 49, 1104, 375, 1406);
        a.A uninstallAction = a.A.of(pkg, "android.view.View", null, "", true, true, 378, 1104, 703, 1406);
        a.A forceStopAction = a.A.of(pkg, "android.view.View", null, "", true, true, 706, 1104, 1031, 1406);
        a.A openLabel = a.A.of(pkg, "android.widget.TextView", null, "열기", false, true, 152, 1252, 273, 1344);
        a.A uninstallLabel = a.A.of(pkg, "android.widget.TextView", null, "제거", false, true, 480, 1252, 601, 1344);
        a.A forceStopLabel = a.A.of(pkg, "android.widget.TextView", null, "강제 종료", false, true, 739, 1252, 998, 1344);
        List<a.A> motoSettings = Arrays.asList(openAction, uninstallAction, forceStopAction,
                openLabel, uninstallLabel, forceStopLabel);
        check("moto: force-stop resolves to its container",
                Automation.smallestClickableContainer(motoSettings, forceStopLabel) == forceStopAction, true);
        check("moto: uninstall label resolves elsewhere",
                Automation.smallestClickableContainer(motoSettings, uninstallLabel) == uninstallAction, true);
        check("moto: own label is not clickable", forceStopLabel.f, false);
        check("moto: forbidden label recognized", Automation.isForbiddenAppInfoLabel("제거"), true);
        check("moto: force label recognized",
                Automation.matchesDialogRow("강제 종료", Automation.FORCE_STOP_LABELS), true);
        check("moto: no container for orphan", Automation.smallestClickableContainer(
                Arrays.asList(openAction), a.A.of(pkg, "TextView", null, "강제 종료", false, true,
                        2000, 2000, 2100, 2100)) == null, true);

        // Motorola confirmation dialog, dumped 2026-11-25: title "강제로
        // 종료하시겠습니까?", "취소"/"확인" labels are clickable=false TextViews
        // inside clickable anonymous Views, and there is no resource id at all.
        a.A dlgTitle = a.A.of(pkg, "TextView", null, "강제로 종료하시겠습니까?", false, true, 182, 745, 897, 1053);
        a.A cancelAction = a.A.of(pkg, "View", null, "", true, true, 450, 1455, 661, 1611);
        a.A cancelLabel = a.A.of(pkg, "TextView", null, "취소", false, true, 487, 1480, 624, 1586);
        a.A confirmAction = a.A.of(pkg, "View", null, "", true, true, 686, 1455, 897, 1611);
        a.A confirmLabel = a.A.of(pkg, "TextView", null, "확인", false, true, 723, 1480, 860, 1586);
        List<a.A> dialog = Arrays.asList(dlgTitle, cancelAction, cancelLabel,
                confirmAction, confirmLabel);
        check("dialog: confirm resolves to action",
                Automation.smallestClickableContainer(dialog, confirmLabel) == confirmAction, true);
        check("dialog: cancel resolves to action",
                Automation.smallestClickableContainer(dialog, cancelLabel) == cancelAction, true);
        check("dialog: cancel is not a confirm label",
                Automation.matchesDialogRow("취소", Automation.CONFIRM_LABELS), false);
        check("dialog: confirm is a confirm label",
                Automation.matchesDialogRow("확인", Automation.CONFIRM_LABELS), true);

        // Account handover, 2026-11-27: an account at "0/70" ended the run as
        // run_failed because dailyRewardDone only covers "no counter" and
        // "tiers claimed". These pin the new decision.
        check("progress: parse 0/70", Arrays.equals(
                Automation.parseProgress("0/70"), new int[] {0, 70}), true);
        check("progress: parse 11/200", Arrays.equals(
                Automation.parseProgress("11/200"), new int[] {11, 200}), true);
        check("progress: reject 5/4", Automation.parseProgress("5/4") == null, true);
        check("progress: reject 0/0", Automation.parseProgress("0/0") == null, true);
        check("progress: reject text", Automation.parseProgress("70") == null, true);
        check("progress: reject null", Automation.parseProgress(null) == null, true);
        check("zero progress detected", Automation.isZeroProgress("0/70"), true);
        check("nonzero is not zero", Automation.isZeroProgress("1/70"), false);
        check("spent: daily flag", "daily_reward_done".equals(
                Automation.spentReason(true, "", 0)), true);
        check("spent: claimed tiers", "claimed_tiers".equals(
                Automation.spentReason(false, "", 3)), true);
        check("spent: zero counter", "zero_progress".equals(
                Automation.spentReason(false, "0/70", 0)), true);
        check("spent: healthy account", "not_spent".equals(
                Automation.spentReason(false, "25/200", 0)), true);
        check("handover: spent switches", Automation.shouldSwitchAccountOnEnd(
                "zero_progress", true, 0, 12, false, 3), true);
        check("handover: setting off", Automation.shouldSwitchAccountOnEnd(
                "zero_progress", false, 0, 12, false, 3), false);
        check("handover: all spent", Automation.shouldSwitchAccountOnEnd(
                "zero_progress", true, 0, 12, true, 3), false);
        check("handover: at cap", Automation.shouldSwitchAccountOnEnd(
                "zero_progress", true, 12, 12, false, 3), false);
        check("handover: one failure keeps healthy account",
                Automation.shouldSwitchAccountOnEnd("not_spent", true, 0, 12, false, 1), false);
        check("handover: three reward failures keep the account",
                Automation.shouldSwitchAccountOnEnd("not_spent", true, 0, 12, false, 3), false);
        check("handover: three entry failures switch to next account",
                Automation.shouldSwitchAccountOnEnd("not_spent", true, 0, 12, false, 3, 3), true);

        // Masked-address matching, 2026-11-28: TeraBox shows a masked address while
        // Google's picker shows the full one, so an exact compare missed and the
        // switch re-picked the account already in use. maskEmail keeps the first
        // (n-7) characters, four stars, then the last three: accountB -> a****ntB.
        check("email: exact match", Automation.emailMatches(
                "accountB@example.com", "accountB@example.com"), true);
        check("email: masked matches full", Automation.emailMatches(
                "accountB@example.com", "a****ntB@example.com"), true);
        check("email: case insensitive", Automation.emailMatches(
                "AccountB@Example.com", "a****ntB@example.com"), true);
        check("email: different account", Automation.emailMatches(
                "accountC@example.com", "a****ntB@example.com"), false);
        check("email: masked prefix only", Automation.emailMatches(
                "accountA9@example.com", "a****ntB@example.com"), false);
        check("email: unmasked mismatch", Automation.emailMatches(
                "accountC@example.com", "accountB@example.com"), false);
        check("email: empty is never a match", Automation.emailMatches(
                "", "a****ntB@example.com"), false);
        check("email: masked empty", Automation.emailMatches(
                "accountB@example.com", ""), false);
        check("email: full stars", Automation.emailMatches(
                "accountB@example.com", "***"), true);
        check("email: masked tail", Automation.emailMatches(
                "accountB@example.com", "a****ntB@example.com"), true);
        // A mask without a domain must still match: TeraBox shows only the local
        // part on some layouts, and refusing it would make a real account untried.
        check("email: masked without domain matches local part", Automation.emailMatches(
                "accountB@example.com", "a****ntB"), true);
        check("email: masked without domain rejects a different account",
                Automation.emailMatches("accountC@example.com", "a****ntB"), false);

        // Edge 30 large-font (1.5x, 492dpi) daily benefit scroll detection:
        a.A tbTitle = a.A.of("com.dubox.drive", "TextView", "com.dubox.drive:id/title",
                "일일 혜택 제공", false, true, 74, 402, 926, 477);
        a.A tbGold = a.A.of("com.dubox.drive", "TextView", "com.dubox.drive:id/my_gold",
                "나의 Gold", false, true, 74, 629, 237, 679);
        a.A clippedWatch = a.A.of("com.dubox.drive", "FrameLayout", "com.dubox.drive:id/watch",
                "", true, true, 98, 2317, 982, 2326);
        a.A visibleWatch = a.A.of("com.dubox.drive", "FrameLayout", "com.dubox.drive:id/watch",
                "", true, true, 98, 1800, 982, 1940);
        check("benefit scroll: clipped 9px watch button needs scroll",
                Automation.needsDailyBenefitScroll(Arrays.asList(tbTitle, tbGold, clippedWatch), 2400, 84), true);
        check("benefit scroll: off-screen watch button (tier 5) needs scroll",
                Automation.needsDailyBenefitScroll(Arrays.asList(tbTitle, tbGold), 2400, 84), true);
        check("benefit scroll: comfortably visible watch button needs no scroll",
                Automation.needsDailyBenefitScroll(Arrays.asList(tbTitle, tbGold, visibleWatch), 2400, 84), false);

        // Registered switch-account display-name extraction:
        a.A sw1 = a.A.of("com.dubox.drive", "TextView", "com.dubox.drive:id/tv_name", "수틀림", false, true);
        a.A sw2 = a.A.of("com.dubox.drive", "TextView", "com.dubox.drive:id/tv_name", "변재일", false, true);
        a.A swAdd = a.A.of("com.dubox.drive", "TextView", "com.dubox.drive:id/tv_name", "계정 추가", false, true);
        java.util.Set<String> regNames = Automation.extractRegisteredSwitchNames(Arrays.asList(sw1, sw2, swAdd));
        check("registered switch names: includes 수틀림", regNames.contains("수틀림"), true);
        check("registered switch names: excludes 계정 추가", regNames.contains("계정 추가"), false);
        check("registered switch names: size 2", regNames.size() == 2, true);
        check("registered picker name: substring matches 수틀림(듀얼코어)",
                Automation.isRegisteredPickerName("수틀림(듀얼코어)", regNames), true);
        check("registered picker name: rejects unrelated name",
                Automation.isRegisteredPickerName("other user", regNames), false);

        System.out.println("SCREEN_CLASSIFIER_OK cases=" + count);
    }
}
