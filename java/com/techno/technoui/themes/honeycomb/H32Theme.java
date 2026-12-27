package com.techno.technoui.themes.honeycomb;
import com.techno.technoui.themes.honeycomb.notification.H32Panel;
import com.techno.technoui.themes.honeycomb.notification.H32PhonePanel;
import com.techno.technoui.themes.honeycomb.notification.H32Status;
import com.techno.technoui.themes.honeycomb.recents.H32Recents;
import com.techno.technoui.themes.honeycomb.statusbar.H32PhoneBar;
import com.techno.technoui.themes.honeycomb.systembar.H32Bar;

import android.accessibilityservice.AccessibilityService;
import android.service.notification.StatusBarNotification;
import android.view.WindowManager;

import com.techno.technoui.themes.common.UiTheme;
import com.techno.technoui.themes.common.systembar.IcsFullscreenDetector;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/**
 * Android 3.2 (Honeycomb) theme, written from the AOSP android-3.2.4_r1 SystemUI sources
 * (TabletStatusBar, NotificationPanel, RecentAppsPanel). Independent of the other themes' classes.
 */
public class H32Theme implements UiTheme {
    AccessibilityService svc;
    WindowManager wm;
    H32Status status;
    H32Bar bar;
    H32Panel panel;
    boolean phone;
    H32PhoneBar pstatus;
    H32PhonePanel ppanel;
    final android.view.View.OnTouchListener touchToPanel = new android.view.View.OnTouchListener() {
        @Override
        public boolean onTouch(android.view.View v, android.view.MotionEvent e) {
            return ppanel != null && ppanel.interceptTouchEvent(e);
        }
    };
    H32Recents recents;
    IcsFullscreenDetector fs;
    StatusBarNotification[] last;
    boolean hidden, ime;

    final H32Bar.Host host = new H32Bar.Host() {
        @Override
        public boolean onKey(int action) {
            if (recents != null && recents.isShowing()) {
                recents.hide(true);
                if (action == 3) {
                    return true; // recents key toggles
                }
            }
            if (ppanel != null && ppanel.isOpen()) {
                ppanel.collapse();
                return action == 1;
            }
            if (panel != null && panel.isOpen()) {
                panel.collapse(true);
                return action == 1;
            }
            if (action == 3 && recents != null && IcsSettings.prefs(svc).getBoolean("recents_use", true)) {
                recents.show();
                return true;
            }
            return false;
        }

        @Override
        public void openPanel() {
            if (recents != null) {
                recents.hide(true);
            }
            if (panel != null) {
                panel.expand();
            }
        }

        @Override
        public void openRecents() {
            if (recents != null) {
                recents.show();
            }
        }

        @Override
        public void closePanels() {
            if (ppanel != null && ppanel.isOpen()) {
                ppanel.collapse();
            }
            if (panel != null && panel.isOpen()) {
                panel.collapse(true);
            }
            if (recents != null && recents.isShowing()) {
                recents.hide(true);
            }
        }
    };

    final IcsFullscreenDetector.Listener fsl = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean statusHidden, boolean navHidden) {
            setHidden(statusHidden || navHidden);
        }
    };

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService(android.content.Context.WINDOW_SERVICE);
        phone = s.getResources().getConfiguration().smallestScreenWidthDp < 600; // layout-sw600dp is the tablet SystemUI
        status = new H32Status(s);
        if (phone) {
            attachPhone(s);
            return;
        }
        status.start();
        panel = new H32Panel(s, status);
        recents = new H32Recents(s);
        panel.onOpened = new Runnable() {
            @Override
            public void run() {
                if (bar != null) {
                    bar.setTriggerVisible(false);
                }
            }
        };
        panel.onClosed = new Runnable() {
            @Override
            public void run() {
                if (bar != null) {
                    bar.setTriggerVisible(true);
                }
            }
        };
        if (IcsSettings.isNavBarEnabled(s) || IcsSettings.isStatusBarEnabled(s)) {
            bar = new H32Bar(s, host, status, false);
            try {
                wm.addView(bar, H32R.barParams(s));
            } catch (Throwable t) {
                bar = null;
            }
        }
        bar_feed();
        fs = new IcsFullscreenDetector(s, fsl);
        fs.attach();
    }

    /** Below sw600dp the 3.2 SystemUI is PhoneStatusBar: top status bar + pull-down shade (no system bar). */
    void attachPhone(AccessibilityService s) {
        ppanel = new H32PhonePanel(s);
        ppanel.attach();
        if (IcsSettings.isStatusBarEnabled(s)) {
            pstatus = new H32PhoneBar(s);
            try {
                wm.addView(pstatus, H32PhoneBar.windowParams(s));
            } catch (Throwable t) {
                pstatus = null;
            }
            if (pstatus != null) {
                pstatus.setTouchListener(touchToPanel);
            }
        }
        if (IcsSettings.isNavBarEnabled(s)) {
            bar = new H32Bar(s, host, status, true);
            try {
                wm.addView(bar, H32R.barParams(s));
            } catch (Throwable t) {
                bar = null;
            }
        }
        recents = new H32Recents(s);
        bar_feed();
        fs = new IcsFullscreenDetector(s, fsl);
        fs.attach();
    }

    void bar_feed() {
        if (phone) {
            if (pstatus != null) {
                pstatus.setNotifications(last);
            }
            if (ppanel != null) {
                ppanel.setNotifications(last);
            }
            return;
        }
        if (bar != null) {
            bar.setNotifications(last);
        }
        if (panel != null) {
            panel.setNotifications(last);
        }
    }

    void setHidden(boolean h) {
        if (hidden == h) {
            return;
        }
        hidden = h;
        if (bar != null) {
            bar.setVisibility(h ? android.view.View.GONE : android.view.View.VISIBLE);
        }
        if (pstatus != null) {
            pstatus.setVisibility(h ? android.view.View.GONE : android.view.View.VISIBLE);
        }
        if (h) {
            host.closePanels();
        }
    }

    @Override
    public void detach() {
        if (ppanel != null) {
            ppanel.detach();
        }
        if (pstatus != null) {
            try {
                wm.removeView(pstatus);
            } catch (Throwable t) {
                // ignore
            }
        }
        ppanel = null;
        pstatus = null;
        try {
            if (fs != null) {
                fs.detach();
            }
        } catch (Throwable t) {
            // ignore
        }
        if (panel != null) {
            panel.destroy();
        }
        if (recents != null) {
            recents.destroy();
        }
        if (bar != null) {
            bar.destroy();
            try {
                wm.removeView(bar);
            } catch (Throwable t) {
                // ignore
            }
        }
        if (status != null) {
            status.stop();
        }
        bar = null;
        panel = null;
        recents = null;
    }

    @Override
    public void onConfigurationChanged() {
        if (svc != null) {
            AccessibilityService s = svc;
            detach();
            attach(s);
        }
    }

    @Override
    public void onImeVisibilityChanged(boolean v) {
        ime = v;
        if (bar != null) {
            bar.setImeVisible(v);
        }
    }

    @Override
    public void onNotificationPosted(StatusBarNotification sbn) {
        if (pstatus != null && sbn != null && sbn.getNotification().tickerText != null) {
            pstatus.tick(sbn, sbn.getNotification().tickerText);
        }
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification sbn) {
        if (pstatus != null && sbn != null) {
            pstatus.removeTickerEntry(sbn);
        }
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] list) {
        last = list;
        bar_feed();
    }

    @Override
    public void onWindowsChanged() {
        if (fs != null) {
            fs.evaluate();
        }
    }
}
