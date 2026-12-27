package com.techno.technoui.themes.common;

import android.content.Context;
import android.preference.PreferenceManager;

/**
 * The "Android 1.0-1.1 / 1.5-1.6 / 2.0-2.2" themes share theme=android_10_22 (all classic code checks that value);
 * pref classic_era = "10" | "15" | "20" tells them apart.
 */
public final class ClassicEra {
    private ClassicEra() {
    }

    /** the value of the theme list entry that matches the stored theme (for the About screen) */
    public static String listValue(Context c, String theme) {
        if ("android_10_22".equals(theme)) {
            String era = PreferenceManager.getDefaultSharedPreferences(c).getString("classic_era", "20");
            return "10".equals(era) ? "android_10_11" : "15".equals(era) ? "android_15_16" : theme;
        }
        return theme;
    }

    public static boolean is10(Context c) {
        android.content.SharedPreferences p = PreferenceManager.getDefaultSharedPreferences(c);
        return "android_10_22".equals(p.getString("theme", "")) && "10".equals(p.getString("classic_era", "20"));
    }
}
