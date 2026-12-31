package com.techno.technoui.themes.common.notification;

import android.content.Context;
import android.view.MotionEvent;
import android.view.ViewConfiguration;

import com.techno.technoui.UiAccessibilityService;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/**
 * "Open the notification panel by": drag down (default) or tap the status bar (pref notif_open_mode = tap).
 * Called first thing from every theme's panel interceptTouchEvent while the panel is closed.
 */
public final class TapOpen {
    static boolean active;
    static float downX, downY;
    static long downT;

    public static boolean tapMode() {
        try {
            Context c = UiAccessibilityService.instance;
            return c != null && "tap".equals(IcsSettings.prefs(c).getString("notif_open_mode", "drag"));
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean isOpen(Object panel) {
        try {
            return (Boolean) panel.getClass().getMethod("isOpen").invoke(panel);
        } catch (Throwable t) {
            return false;
        }
    }

    /** @return true if the event was consumed (tap mode, panel closed): only a quick tap opens the panel. */
    public static boolean intercept(Object panel, MotionEvent e) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            active = false;
            if (!tapMode() || isOpen(panel)) {
                return false;
            }
            active = true;
            downX = e.getRawX();
            downY = e.getRawY();
            downT = e.getEventTime();
            return true;
        }
        if (!active) {
            return false;
        }
        if (a == MotionEvent.ACTION_UP) {
            active = false;
            int slop = 24;
            try {
                slop = ViewConfiguration.get(UiAccessibilityService.instance).getScaledTouchSlop();
            } catch (Throwable t) {
                // keep default
            }
            float dx = e.getRawX() - downX, dy = e.getRawY() - downY;
            if (dx * dx + dy * dy <= slop * slop * 4f && e.getEventTime() - downT < 500) {
                try {
                    panel.getClass().getMethod("expand").invoke(panel);
                } catch (Throwable t) {
                    // ignore
                }
            }
        } else if (a == MotionEvent.ACTION_CANCEL) {
            active = false;
        }
        return true;
    }
}
