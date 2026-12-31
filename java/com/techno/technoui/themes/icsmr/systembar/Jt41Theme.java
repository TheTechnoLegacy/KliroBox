package com.techno.technoui.themes.icsmr.systembar;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.service.notification.StatusBarNotification;

import com.techno.technoui.themes.common.UiTheme;
import com.techno.technoui.themes.jellybean.JbTheme;

/**
 * The Android 4.1 theme: the phone UI below sw600dp, the 4.1.2 TabletStatusBar from sw600dp. Switches
 * between them when the screen size or density is changed while running.
 */
public final class Jt41Theme implements UiTheme {
    private AccessibilityService svc;
    private UiTheme ui;
    private boolean tablet, ime;
    private StatusBarNotification[] last;

    private static boolean isTablet(Context c) {
        return c.getResources().getConfiguration().smallestScreenWidthDp >= 600;
    }

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        tablet = isTablet(s);
        ui = tablet ? new Jt41Tablet() : new JbTheme();
        ui.attach(s);
        if (ime) {
            ui.onImeVisibilityChanged(true);
        }
        if (last != null) {
            ui.onNotificationsChanged(last);
        }
    }

    @Override
    public void detach() {
        if (ui != null) {
            ui.detach();
            ui = null;
        }
    }

    @Override
    public void onConfigurationChanged() {
        if (ui == null) {
            return;
        }
        if (isTablet(svc) == tablet) {
            ui.onConfigurationChanged();
        } else {
            detach();
            attach(svc);
        }
    }

    @Override
    public void onImeVisibilityChanged(boolean v) {
        ime = v;
        if (ui != null) {
            ui.onImeVisibilityChanged(v);
        }
    }

    @Override
    public void onNotificationPosted(StatusBarNotification sbn) {
        if (ui != null) {
            ui.onNotificationPosted(sbn);
        }
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification sbn) {
        if (ui != null) {
            ui.onNotificationRemoved(sbn);
        }
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] list) {
        last = list;
        if (ui != null) {
            ui.onNotificationsChanged(list);
        }
    }

    @Override
    public void onWindowsChanged() {
        if (ui != null) {
            ui.onWindowsChanged();
        }
    }
}
