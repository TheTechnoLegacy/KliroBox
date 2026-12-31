package com.techno.technoui.themes.common.recents;

import android.preference.Preference;
import android.preference.PreferenceActivity;

public final class RcUi {
    public static void apply(PreferenceActivity a) {
        try {
            String theme = Rc.sp(a).getString("theme", "android_40");
            boolean sysbar = "android_44".equals(theme) || "android_51".equals(theme);
            boolean recents = "android_41_43".equals(theme);
            if (!recents) {
                remove(a, "recents");
            }
        } catch (Throwable t) {
            // keep everything visible
        }
    }

    public static void sysBar(PreferenceActivity a) {
        try {
            String theme = Rc.sp(a).getString("theme", "android_40");
            if (!"android_44".equals(theme)) {
                // depends on system_bar_transparent: must go first, a dependent of a removed preference crashes the screen
                remove(a, "kk_auto_opaque");
            }
            if (!"android_44".equals(theme) && !"android_51".equals(theme)) {
                remove(a, "system_bar_method");
                remove(a, "system_bar_transparent");
            }
        } catch (Throwable t) {
            // keep everything visible
        }
    }

    static void remove(PreferenceActivity a, String key) {
        Preference p = a.findPreference(key);
        if (p != null) {
            a.getPreferenceScreen().removePreference(p);
        }
    }
}
