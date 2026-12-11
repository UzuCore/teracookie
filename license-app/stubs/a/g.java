package a;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONObject;

/** Compile-time stub: status, event log and schedule helpers. Not packaged. */
public final class g {
    public static SharedPreferences s(Context c) { return null; }

    public static void t(JSONObject o, String k, Object v) { }

    public static synchronized void v(Context c, String type, JSONObject details) { }

    public static synchronized void y(Context c, int state, String detail, boolean dry,
                                      int completed, int round) { }

    public static void w(Context c, int slot) { }

    public static android.app.PendingIntent q(Context c, int slot) { return null; }

    public static void b(Context c) { }
}
