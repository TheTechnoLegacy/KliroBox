package com.techno.technoui.themes.common.systembar;

import android.content.Context;
import android.content.SharedPreferences;

/** Remembers that the real system status/nav bar window was seen at least once, so that starting the service while a full screen app is already open (no bar window present) is treated as "bar hidden". */
public final class FsSeen {
    private FsSeen() {}

    public static boolean load(Context c, String key) {
        try {
            return c.getSharedPreferences("fs_seen", 0).getBoolean(key, false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static void save(Context c, String key) {
        try {
            SharedPreferences p = c.getSharedPreferences("fs_seen", 0);
            if (!p.getBoolean(key, false)) {
                p.edit().putBoolean(key, true).apply();
            }
        } catch (Throwable t) {
            // ignore
        }
    }
}
