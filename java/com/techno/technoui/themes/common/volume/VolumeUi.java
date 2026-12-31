package com.techno.technoui.themes.common.volume;

import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/** Volume Panel settings per theme group: 1.0-2.2, 2.3, 3.2, 4.0-4.4, 5.1. */
public final class VolumeUi {
    private VolumeUi() {
    }

    public static String group(String th) {
        if ("android_10_22".equals(th)) {
            return "Android 1.0 - 2.2";
        }
        if ("android_23".equals(th)) {
            return "Android 2.3";
        }
        if ("android_32".equals(th)) {
            return "Android 3.2";
        }
        if ("android_51".equals(th)) {
            return "Android 5.1";
        }
        return "Android 4.0 - 4.4";
    }

    public static void trim(PreferenceActivity a) {
        String th = IcsSettings.prefs(a).getString("theme", "android_40");
        boolean classic = "android_10_22".equals(th) || "android_23".equals(th);
        boolean ics = !classic && !"android_32".equals(th) && !"android_51".equals(th);
        PreferenceScreen ps = a.getPreferenceScreen();
        // the old global style option is replaced by one panel per theme
        rm(ps, "volume_panel_style");
        if (!ics) {
            rm(ps, "use_volume_more");
        }
        if (classic) {
            // GbVolume has no beep / default-stream options
            rm(ps, "use_volume_beep");
            rm(ps, "volume_default_stream");
        }
        try {
            a.setTitle("Volume Panel - " + group(th));
        } catch (Throwable t) {
            // ignore
        }
    }

    static void rm(PreferenceScreen ps, String key) {
        Preference p = ps.findPreference(key);
        if (p != null) {
            ps.removePreference(p);
        }
    }
}
