package com.gajae.teraboxhelper;

/**
 * Checks the not-responding dialog matching against the labels actually captured on
 * the device, so a wording mismatch cannot silently disable the recovery again.
 *
 * Label sources:
 *   - 09-30 03:55 logcat, account_switch_step host_main_not_reached, pkg=android:
 *       "TeraBox이(가) 응답하지 않음 | 앱 닫기 | 대기"
 *   - 09-29 19:00 anr.txt: rows "앱 닫기" and "대기" with their tap centres
 */
public final class AnrLabelTest {

    private static int failed = 0;

    public static void main(String[] args) {
        String message = "TeraBox\uc774(\uac00) \uc751\ub2f5\ud558\uc9c0 \uc54a\uc74c";
        String close = "\uc571 \ub2eb\uae30";
        String wait = "\ub300\uae30";

        // The dialog is recognised from the real message, which includes the app name.
        check("message detected", Automation.isNotRespondingText(message));
        check("english detected", Automation.isNotRespondingText("TeraBox isn't responding"));
        check("crash loop detected", Automation.isNotRespondingText("TeraBox keeps stopping"));

        // TeraBox's own screens must not look like the dialog.
        check("home not detected", !Automation.isNotRespondingText("\uc0ac\uc6a9\ub41c \uacf5\uac04 5MB/accountD-storage"));
        check("benefits not detected", !Automation.isNotRespondingText("\uc77c\uc77c \ud61c\ud0dd \uc81c\uacf5"));
        check("null safe", !Automation.isNotRespondingText(null));

        // Buttons.
        check("wait row", Automation.matchesDialogRow(wait, Automation.WAIT_LABELS));
        check("wait row padded", Automation.matchesDialogRow("  " + wait + " ", Automation.WAIT_LABELS));
        check("wait english", Automation.matchesDialogRow("Wait", Automation.WAIT_LABELS));
        check("close row", Automation.matchesDialogRow(close, Automation.CLOSE_LABELS));
        check("close english", Automation.matchesDialogRow("Close app", Automation.CLOSE_LABELS));

        // The two button sets must not overlap, or waiting would close the app.
        check("wait is not close", !Automation.matchesDialogRow(wait, Automation.CLOSE_LABELS));
        check("close is not wait", !Automation.matchesDialogRow(close, Automation.WAIT_LABELS));

        // The message itself is too long to be taken for a button.
        check("message is not a button", !Automation.matchesDialogRow(message, Automation.CLOSE_LABELS));
        check("empty is not a button", !Automation.matchesDialogRow("   ", Automation.CLOSE_LABELS));
        check("null is not a button", !Automation.matchesDialogRow(null, Automation.CLOSE_LABELS));

        // A long TeraBox label that happens to contain a button word must not match.
        check("long label ignored",
                !Automation.matchesDialogRow("\uc774\ubca4\ud2b8 \uc601\uc0c1\uc744 \ub2eb\uae30 \uc804\uc5d0 \ud655\uc778\ud558\uc2ed\uc2dc\uc624",
                        Automation.CLOSE_LABELS));

        forceStopChecks();

        if (failed == 0) {
            System.out.println("ANR_LABELS_OK");
        } else {
            System.out.println("ANR_LABELS_FAILED=" + failed);
            System.exit(1);
        }
    }

    /**
     * Force-stop button matching, against the exact page captured on 09-30 14:5x.
     *
     * App info bottom row:
     *   com.android.settings:id/button1  "열기"      [28,2125][350,2287]
     *   com.android.settings:id/button3  "삭제"      [378,2125][701,2287]
     *   com.android.settings:id/button4  "강제 중지"  [729,2125][1052,2287]
     * Confirmation dialog:
     *   com.android.settings:id/alertTitle "강제 중지"
     *   android:id/button2 "취소", android:id/button1 "확인"
     *
     * Uninstall sits next to force-stop, so these checks are the safety barrier.
     */
    private static void forceStopChecks() {
        String open = "\uc5f4\uae30";
        String uninstall = "\uc0ad\uc81c";
        String forceStop = "\uac15\uc81c \uc911\uc9c0";
        String b1 = "com.android.settings:id/button1";
        String b3 = "com.android.settings:id/button3";
        String b4 = "com.android.settings:id/button4";

        // The real force-stop button is accepted.
        check("force stop accepted", Automation.isForceStopButton(b4, forceStop));
        check("force stop english", Automation.isForceStopButton(b4, "Force stop"));

        // Uninstall must be refused by id and by label, in every combination.
        check("uninstall id refused", !Automation.isForceStopButton(b3, uninstall));
        check("uninstall label refused", !Automation.isForceStopButton(b4, uninstall));
        check("uninstall english refused", !Automation.isForceStopButton(b4, "Uninstall"));
        check("uninstall id with force label refused",
                !Automation.isForceStopButton(b3, forceStop));
        check("open refused", !Automation.isForceStopButton(b1, open));
        check("open id with force label refused",
                !Automation.isForceStopButton(b1, forceStop));
        check("empty label refused", !Automation.isForceStopButton(b4, ""));
        check("null label refused", !Automation.isForceStopButton(b4, null));
        check("null id refused", !Automation.isForceStopButton(null, forceStop));

        // The forbidden list itself.
        check("uninstall forbidden", Automation.isForbiddenAppInfoLabel(uninstall));
        check("remove forbidden", Automation.isForbiddenAppInfoLabel("\uc81c\uac70"));
        check("disable forbidden", Automation.isForbiddenAppInfoLabel("\uc0ac\uc6a9 \uc911\uc9c0"));
        check("force stop not forbidden", !Automation.isForbiddenAppInfoLabel(forceStop));
        check("confirm not forbidden", !Automation.isForbiddenAppInfoLabel("\ud655\uc778"));

        // "사용 중지" (disable) and "강제 중지" (force stop) differ by one word; the
        // force-stop match must not accept the wrong one.
        check("disable is not force stop",
                !Automation.matchesDialogRow("\uc0ac\uc6a9 \uc911\uc9c0", Automation.FORCE_STOP_LABELS));

        // Dialog accept button.
        check("confirm accepted",
                Automation.matchesDialogRow("\ud655\uc778", Automation.CONFIRM_LABELS));
        check("cancel refused",
                !Automation.matchesDialogRow("\ucde8\uc18c", Automation.CONFIRM_LABELS));
        check("open is not confirm",
                !Automation.matchesDialogRow(open, Automation.CONFIRM_LABELS));
        check("uninstall is not confirm",
                !Automation.matchesDialogRow(uninstall, Automation.CONFIRM_LABELS));
    }

    private static void check(String name, boolean ok) {
        if (!ok) {
            failed++;
            System.out.println("FAIL: " + name);
        }
    }
}
