package com.techno.technoui.themes.common.recents;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.view.accessibility.AccessibilityEvent;

public final class Rc {
    public static SharedPreferences sp(Context c) {
        return PreferenceManager.getDefaultSharedPreferences(c);
    }

    public static boolean enabled(Context c) {
        try {
            return sp(c).getBoolean("recents_use", false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean root(Context c) {
        try {
            return "root".equals(sp(c).getString("system_bar_method", "root"));
        } catch (Throwable t) {
            return true;
        }
    }

    /** Replacement for AccessibilityService.performGlobalAction in the 4.1-4.3 nav bar keys. */
    public static boolean perform(AccessibilityService s, int action) {
        try {
            boolean showing = RcPanel.isShowing();
            if (action == AccessibilityService.GLOBAL_ACTION_RECENTS && (showing || enabled(s))) {
                RcPanel.toggle(s);
                return true;
            }
            if (showing) {
                RcPanel.hide();
                if (action == AccessibilityService.GLOBAL_ACTION_BACK) {
                    return true;
                }
            }
        } catch (Throwable t) {
            try {
                android.widget.Toast.makeText(s, "Recents error: " + t, android.widget.Toast.LENGTH_LONG).show();
            } catch (Throwable t2) {
                // ignore
            }
        }
        return s.performGlobalAction(action);
    }

    public static void onEvent(AccessibilityService s, AccessibilityEvent e) {
        try {
            com.techno.technoui.themes.common.systembar.Flag.watch();
            com.techno.technoui.themes.common.systembar.Flag.refresh();
            if (e.getEventType() == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
                RcStore.onWindow(s, e);
            }
            if (e.getEventType() == AccessibilityEvent.TYPE_NOTIFICATION_STATE_CHANGED) {
                com.techno.technoui.themes.common.systembar.Flag.tick();
            }
        } catch (Throwable t) {
            // ignore
        }
    }
}
