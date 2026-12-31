package com.techno.technoui.themes.common.lockscreen;

import android.content.SharedPreferences;

/** The lock screen follows the app theme. Only "Android 2.0-2.2" still has a choice (2.0-2.1 / 2.2). */
public final class LockStyle {
    private LockStyle() {
    }

    public static String of(SharedPreferences p) {
        String theme = p.getString("theme", "android_40");
        if ("android_10_22".equals(theme)) {
            if (!"20".equals(p.getString("classic_era", "20"))) {
                return "android_1x";
            }
            return "android_20".equals(p.getString("lock_screen_style", "android_22")) ? "android_20" : "android_22";
        }
        if ("android_41_43".equals(theme)) {
            return "android_42";
        }
        return theme;
    }
}
