package com.gajae.teraboxhelper;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.widget.Button;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.UUID;

/**
 * Device-key license gate.
 *
 * - Each device gets a stable key TB-XXXX-XXXX-XXXX derived from ANDROID_ID
 *   (ANDROID_ID is per signing key, so it stays the same across reinstalls
 *   of this build).
 * - The key is registered from Discord with /테라등록.
 * - The app asks the Cloudflare Worker GET /check?key=... and, once it answers
 *   {"registered":true}, caches that permanently (no revocation by design).
 * - isLicensed() only reads the cache, so it is cheap on every run start.
 */
public final class License {

    static final String CHECK_URL =
            "https://terabox-license.terabox-jiu.workers.dev/check?key=";

    private static final String PREFS = "tb_license";
    private static final String PREF_KEY = "device_key";
    private static final String PREF_OK_FOR = "licensed_key";

    private static AlertDialog shownDialog;
    private static Activity shownFor;

    private License() {
    }

    public interface Result {
        void onResult(boolean registered, String error);
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** Stable per-device key, e.g. TB-3F9A-C21B-7E04. */
    public static synchronized String deviceKey(Context c) {
        SharedPreferences p = prefs(c);
        String saved = p.getString(PREF_KEY, null);
        if (saved != null && saved.length() > 0) {
            return saved;
        }
        String seed = null;
        try {
            seed = Settings.Secure.getString(
                    c.getContentResolver(), Settings.Secure.ANDROID_ID);
        } catch (RuntimeException ignored) {
            // fall through to a random seed
        }
        if (seed == null || seed.length() == 0) {
            seed = UUID.randomUUID().toString();
        }
        String hex = sha256Hex("terabox-helper|" + seed).toUpperCase();
        String key = "TB-" + hex.substring(0, 4) + "-" + hex.substring(4, 8)
                + "-" + hex.substring(8, 12);
        p.edit().putString(PREF_KEY, key).apply();
        return key;
    }

    /** True once this device key has been confirmed registered (cached). */
    public static boolean isLicensed(Context c) {
        String key = deviceKey(c);
        return key.equals(prefs(c).getString(PREF_OK_FOR, null));
    }

    /** Asks the server; on success caches permanently. Callback on main thread. */
    public static void checkOnline(final Context ctx, final Result cb) {
        final Context app = ctx.getApplicationContext();
        final String key = deviceKey(app);
        final Handler main = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                String err = null;
                HttpURLConnection conn = null;
                try {
                    URL url = new URL(CHECK_URL + key);
                    conn = (HttpURLConnection) url.openConnection();
                    conn.setConnectTimeout(8000);
                    conn.setReadTimeout(8000);
                    conn.setUseCaches(false);
                    int code = conn.getResponseCode();
                    InputStream in = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
                    String body = in == null ? "" : readAll(in);
                    if (code == 200) {
                        ok = body.replace(" ", "").contains("\"registered\":true");
                    } else {
                        err = "HTTP " + code;
                    }
                } catch (Exception e) {
                    err = e.getClass().getSimpleName();
                } finally {
                    if (conn != null) {
                        conn.disconnect();
                    }
                }
                if (ok) {
                    prefs(app).edit().putString(PREF_OK_FOR, key).apply();
                }
                final boolean fOk = ok;
                final String fErr = err;
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        cb.onResult(fOk, fErr);
                    }
                });
            }
        }, "tb-license-check").start();
    }

    /**
     * Returns true if the device is already licensed. Otherwise shows a blocking
     * dialog with the device key (and checks the server once in the background)
     * and returns false so the caller can skip the protected action.
     */
    public static boolean gate(final Activity a) {
        if (isLicensed(a)) {
            return true;
        }
        showDialog(a);
        checkOnline(a, new Result() {
            @Override
            public void onResult(boolean registered, String error) {
                if (registered) {
                    dismissDialog();
                    if (!a.isFinishing()) {
                        Toast.makeText(a, "등록이 확인되었습니다.", Toast.LENGTH_SHORT).show();
                    }
                }
            }
        });
        return false;
    }

    private static void dismissDialog() {
        if (shownDialog != null) {
            try {
                shownDialog.dismiss();
            } catch (RuntimeException ignored) {
                // window already gone
            }
            shownDialog = null;
        }
        shownFor = null;
    }

    private static void showDialog(final Activity a) {
        if (a.isFinishing()) {
            return;
        }
        if (shownDialog != null && shownDialog.isShowing() && shownFor == a) {
            return;
        }
        // A dialog owned by another (older) activity instance does not cover
        // this one; drop it and show a new dialog here.
        dismissDialog();
        final String key = deviceKey(a);
        String msg = "이 기기는 아직 등록되지 않았습니다.\n\n"
                + "기기 키\n" + key + "\n\n"
                + "디스코드에서 아래 명령으로 등록한 뒤 [등록 확인]을 누르세요.\n"
                + "/테라등록 키:" + key + "\n\n"
                + "등록 후 반영까지 최대 1분 걸릴 수 있습니다.";
        final AlertDialog d = new AlertDialog.Builder(a)
                .setTitle("기기 등록 필요")
                .setMessage(msg)
                .setCancelable(false)
                .setPositiveButton("등록 확인", null)
                .setNeutralButton("키 복사", null)
                .setNegativeButton("종료", null)
                .create();
        d.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface di) {
                final Button check = d.getButton(AlertDialog.BUTTON_POSITIVE);
                check.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        check.setEnabled(false);
                        check.setText("확인 중...");
                        checkOnline(a, new Result() {
                            @Override
                            public void onResult(boolean registered, String error) {
                                check.setEnabled(true);
                                check.setText("등록 확인");
                                if (registered) {
                                    dismissDialog();
                                    Toast.makeText(a, "등록이 확인되었습니다.",
                                            Toast.LENGTH_SHORT).show();
                                } else if (error != null) {
                                    Toast.makeText(a, "서버에 연결할 수 없습니다 (" + error + ")",
                                            Toast.LENGTH_LONG).show();
                                } else {
                                    Toast.makeText(a, "아직 등록되지 않은 키입니다.",
                                            Toast.LENGTH_LONG).show();
                                }
                            }
                        });
                    }
                });
                d.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(
                        new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                ClipboardManager cm = (ClipboardManager)
                                        a.getSystemService(Context.CLIPBOARD_SERVICE);
                                if (cm != null) {
                                    cm.setPrimaryClip(ClipData.newPlainText("device key", key));
                                    Toast.makeText(a, "키를 복사했습니다: " + key,
                                            Toast.LENGTH_SHORT).show();
                                }
                            }
                        });
                d.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(
                        new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                dismissDialog();
                                a.finish();
                            }
                        });
            }
        });
        shownDialog = d;
        shownFor = a;
        d.show();
    }

    private static String readAll(InputStream in) throws java.io.IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[1024];
        int n;
        while ((n = in.read(buf)) > 0) {
            out.write(buf, 0, n);
        }
        in.close();
        return out.toString("UTF-8");
    }

    private static String sha256Hex(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] h = md.digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : h) {
                sb.append(String.format("%02x", b & 0xff));
            }
            return sb.toString();
        } catch (Exception e) {
            return UUID.randomUUID().toString().replace("-", "");
        }
    }
}
