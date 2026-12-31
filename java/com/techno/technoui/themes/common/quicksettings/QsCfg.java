package com.techno.technoui.themes.common.quicksettings;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.preference.PreferenceManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import java.util.ArrayList;

public final class QsCfg {
    public static final String KEY = "qs_tiles";
    public static final int COUNT = 26;
    public static final String[] NAMES = {"Me", "Brightness", "Settings", "Wi-Fi", "Mobile", "Auto Rotate",
        "Battery", "Airplane mode", "Bluetooth", "Alarm", "Location",
        "Flashlight", "Sound", "Do Not Disturb", "Screen timeout", "Hotspot", "NFC", "Mobile data",
        "Screenshot", "Lock screen", "Power menu", "Screen recording", "Caffeine", "Sync", "Color inversion", "Camera"};
    static final String[][] ICONS = {
        {"ic_menu_myplaces"}, {"ic_menu_day"}, {"ic_menu_preferences"}, {}, {}, {"ic_menu_rotate"},
        {"ic_lock_idle_charging"}, {"ic_lock_airplane_mode"}, {"stat_sys_data_bluetooth"},
        {"ic_lock_idle_alarm"}, {"ic_menu_mylocation"},
        {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}};

    public static SharedPreferences sp(Context c) {
        return PreferenceManager.getDefaultSharedPreferences(c);
    }

    static String def(Context c) {
        String t = sp(c).getString("theme", "android_40");
        return "android_44".equals(t) ? "0,1,2,3,4,6,7,8,10,9" : "0,1,2,3,4,6,7,8,9";
    }

    static int[] parse(String s) {
        ArrayList<Integer> l = new ArrayList<Integer>();
        for (String p : s.split(",")) {
            try {
                int v = Integer.parseInt(p.trim());
                if (v >= 0 && v < COUNT && !l.contains(v)) {
                    l.add(v);
                }
            } catch (Throwable t) {
            }
        }
        int[] r = new int[l.size()];
        for (int i = 0; i < r.length; i++) {
            r[i] = l.get(i);
        }
        return r;
    }

    public static int[] ids(Context c) {
        try {
            String s = sp(c).getString(KEY, null);
            if (s == null) {
                s = def(c);
            }
            int[] r = parse(s);
            if (r.length > 0) {
                return r;
            }
            return parse(def(c));
        } catch (Throwable t) {
            return new int[] {0, 1, 2, 3, 4, 6, 7, 8, 9};
        }
    }

    public static int perRow(Context c) {
        return c.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE ? 6 : 3;
    }

    public static boolean sysIcons(Context c) {
        try {
            return sp(c).getBoolean("qs_sys_icons", false);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Framework drawable for a tile, or null to keep the bundled icon. */
    public static Drawable icon(Context c, int idx) {
        try {
            if (!sysIcons(c) || idx < 0 || idx >= ICONS.length) {
                return null;
            }
            Resources r = Resources.getSystem();
            for (String n : ICONS[idx]) {
                int id = r.getIdentifier(n, "drawable", "android");
                if (id != 0) {
                    Drawable d = r.getDrawable(id);
                    if (d != null) {
                        return d;
                    }
                }
            }
        } catch (Throwable t) {
        }
        return null;
    }

    public static void hide(android.preference.PreferenceActivity a) {
        try {
            String t = sp(a).getString("theme", "android_40");
            if (!"android_41_43".equals(t) && !"android_44".equals(t)) {
                android.preference.Preference p = a.findPreference("qs_config");
                if (p != null) {
                    a.getPreferenceScreen().removePreference(p);
                }
            }
        } catch (Throwable e) {
        }
    }
}
