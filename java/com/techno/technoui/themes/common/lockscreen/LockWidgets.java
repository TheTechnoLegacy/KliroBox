package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardHostView;

import android.appwidget.AppWidgetHost;
import android.content.Context;
import android.content.SharedPreferences;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import java.util.ArrayList;
import java.util.List;

/** Keeps the lock screen's AppWidgetHost and the list of widget ids (pref lock_widget_ids, comma separated). */
public final class LockWidgets {
    static final int HOST_ID = 0x4c4b;
    public static final int MAX = 5; // KeyguardHostView.MAX_WIDGETS

    public static AppWidgetHost host(Context c) {
        return new AppWidgetHost(c.getApplicationContext(), HOST_ID);
    }

    public static List<Integer> ids(Context c) {
        List<Integer> l = new ArrayList<Integer>();
        String s = IcsSettings.prefs(c).getString("lock_widget_ids", "");
        for (String p : s.split(",")) {
            p = p.trim();
            if (p.length() > 0) {
                try {
                    l.add(Integer.valueOf(p));
                } catch (NumberFormatException e) {
                    // skip
                }
            }
        }
        return l;
    }

    public static void save(Context c, List<Integer> l) {
        StringBuilder b = new StringBuilder();
        for (Integer i : l) {
            if (b.length() > 0) {
                b.append(',');
            }
            b.append(i.intValue());
        }
        SharedPreferences.Editor e = IcsSettings.prefs(c).edit();
        e.putString("lock_widget_ids", b.toString());
        e.commit();
    }

    /** number of widget pages left of the status page; -1 = status page last (default) */
    public static int statusIndex(Context c) {
        return IcsSettings.prefs(c).getInt("lock_status_index", -1);
    }

    public static void setStatusIndex(Context c, int i) {
        IcsSettings.prefs(c).edit().putInt("lock_status_index", i).apply();
    }
}
