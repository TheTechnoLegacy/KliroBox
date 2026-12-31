package com.techno.technoui.themes.icsmr.systembar;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;

import com.techno.technoui.themes.common.UiTheme;
import com.techno.technoui.themes.common.navigationbar.NavFix;
import com.techno.technoui.themes.common.notification.IcsHeadsUp;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.recents.Rc;
import com.techno.technoui.themes.common.systembar.IcsFullscreenDetector;
import com.techno.technoui.themes.common.systembar.SysBar;

/** The Android 4.1 theme on sw >= 600dp: TabletStatusBar (system bar, panel, ticker) and the top strip. */
public final class Jt41Tablet implements UiTheme, Jt41Bar.Host, Jt41Panel.Host, Jt41Ticker.Host {
    private AccessibilityService svc;
    private WindowManager wm;
    private SharedPreferences prefs;
    private Jt41Status status;
    private Jt41Bar bar;
    private Jt41Panel panel;
    private Jt41Ticker ticker;
    private View strip;
    private IcsFullscreenDetector fullscreen;
    private StatusBarNotification[] last;
    private boolean statusHidden, navHidden, ime;
    private final java.util.HashSet<String> ticked = new java.util.HashSet<String>();

    private final SharedPreferences.OnSharedPreferenceChangeListener watch =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override
                public void onSharedPreferenceChanged(SharedPreferences p, String k) {
                    if (k == null || svc == null) {
                        return;
                    }
                    if (IcsSettings.isNavBarKey(k) || k.equals("status_bar_enabled")
                            || k.equals("system_bar_transparent")) {
                        onConfigurationChanged();
                    } else if (IcsSettings.isFullscreenKey(k)) {
                        applyVisibility();
                    } else if (k.equals("notifications_mode")) {
                        feed();
                    }
                }
            };

    private final IcsFullscreenDetector.Listener listener = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean status, boolean nav) {
            statusHidden = status;
            navHidden = nav;
            applyVisibility();
        }
    };

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        prefs = Rc.sp(s);
        status = new Jt41Status(s);
        status.start();
        panel = new Jt41Panel(s, status, this);
        ticker = new Jt41Ticker(s, this);
        boolean showNav = IcsSettings.isNavBarEnabled(s), showStatus = IcsSettings.isStatusBarEnabled(s);
        if (showNav || showStatus) {
            bar = new Jt41Bar(s, this, status, showNav, showStatus);
            bar.setBackgroundColor(Color.BLACK); // @drawable/system_bar_background
            WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, Jt41Bar.height(s), 2032, 0x1000328, -3);
            p.gravity = Gravity.BOTTOM;
            p.setTitle("SystemBar");
            IcsSettings.navInset(s, p);
            try {
                wm.addView(bar, p);
                // "Transparency" setting: hide the real system bar icons and use the gradient background.
                // SysBar.bg() is not used because it re-tints every icon in the bar.
                boolean clear = IcsSettings.prefs(s).getBoolean("system_bar_transparent", false);
                if (clear) {
                    int bg = s.getResources().getIdentifier("kk_nav_background", "drawable", s.getPackageName());
                    bar.setBackgroundResource(bg);
                }
                SysBar.sys(clear && !SysBar.nonRoot(s));
                NavFix.watch(bar, wm);
                bar.setImeVisible(ime);
            } catch (Throwable t) {
                bar = null;
            }
        }
        addStrip();
        feed();
        statusHidden = navHidden = false;
        fullscreen = new IcsFullscreenDetector(s, listener);
        fullscreen.attach();
        prefs.registerOnSharedPreferenceChangeListener(watch);
    }

    /** The same black band in the status bar position as the 4.0 tablet theme. */
    private void addStrip() {
        int id = svc.getResources().getIdentifier("status_bar_height", "dimen", "android");
        int h = id > 0 ? svc.getResources().getDimensionPixelSize(id) : Jt41R.dp(svc, 24);
        View v = new View(svc);
        v.setBackgroundColor(Color.BLACK);
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, h, 2032, 0x338, -1);
        p.gravity = Gravity.TOP;
        p.setTitle("JtTopStrip");
        try {
            wm.addView(v, p);
            strip = v;
        } catch (Throwable t) {
            strip = null;
        }
    }

    private void applyVisibility() {
        if (svc == null) {
            return;
        }
        if (strip != null) {
            strip.setVisibility(statusHidden ? View.GONE : View.VISIBLE);
        }
        // One bar holds both halves: it leaves only in real full screen (both system bars hidden)
        boolean hide = statusHidden && navHidden && (IcsSettings.isNavBarHiddenInFullscreen(svc)
                || IcsSettings.isStatusBarHiddenInFullscreen(svc));
        if (bar != null) {
            bar.setVisibility(hide ? View.GONE : View.VISIBLE);
        }
        if (hide) {
            panel.collapse();
            ticker.halt();
        }
    }

    @Override
    public void detach() {
        if (prefs != null) {
            prefs.unregisterOnSharedPreferenceChangeListener(watch);
        }
        if (fullscreen != null) {
            fullscreen.detach();
            fullscreen = null;
        }
        if (ticker != null) {
            ticker.halt();
        }
        if (panel != null) {
            panel.destroy();
            panel = null;
        }
        if (bar != null) {
            bar.destroy();
            remove(bar);
            bar = null;
        }
        if (strip != null) {
            remove(strip);
            strip = null;
        }
        if (status != null) {
            status.stop();
        }
        ticker = null;
    }

    private void remove(View v) {
        try {
            wm.removeView(v);
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void onConfigurationChanged() {
        if (svc != null) {
            detach();
            attach(svc);
        }
    }

    @Override
    public void onImeVisibilityChanged(boolean v) {
        ime = v;
        if (bar != null) {
            bar.setImeVisible(v);
        }
    }

    private String mode() {
        return IcsSettings.notificationsMode(svc);
    }

    private boolean dnd() {
        return prefs.getBoolean("jt41_dnd", false);
    }

    private void feed() {
        boolean off = "off".equals(mode());
        if (bar != null) {
            bar.setNotifications(last, dnd(), off);
        }
        if (panel != null) {
            panel.setNotifications(off ? null : last);
        }
        if (off && ticker != null) {
            ticker.halt();
        }
        IcsHeadsUp.apply(svc, "replace".equals(mode()));
    }

    @Override
    public void onNotificationPosted(StatusBarNotification sbn) {
        if (ticker == null || bar == null || panel.isOpen() || dnd() || "off".equals(mode())
                || !IcsSettings.isStatusBarEnabled(svc)) {
            return;
        }
        Notification n = sbn.getNotification();
        boolean known = !ticked.add(sbn.getKey());
        if (known && (n.flags & Notification.FLAG_ONLY_ALERT_ONCE) != 0) {
            return;
        }
        CharSequence text = n.tickerText;
        if (text == null && "replace".equals(mode()) && n.priority >= Notification.PRIORITY_DEFAULT
                && (n.flags & Notification.FLAG_ONGOING_EVENT) == 0) {
            CharSequence title = n.extras.getCharSequence(Notification.EXTRA_TITLE);
            CharSequence body = n.extras.getCharSequence(Notification.EXTRA_TEXT);
            text = title == null ? body : body == null ? title : title + ": " + body;
        }
        if (text != null && bar.getVisibility() == View.VISIBLE) {
            ticker.add(sbn, text);
        }
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification sbn) {
        ticked.remove(sbn.getKey());
        if (ticker != null) {
            ticker.remove(sbn.getKey(), true);
        }
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] list) {
        last = list;
        if (svc != null) {
            feed();
        }
    }

    @Override
    public void onWindowsChanged() {
        if (fullscreen != null) {
            fullscreen.evaluate();
        }
    }

    // ---- bar, panel and ticker callbacks
    @Override
    public boolean interceptKey(int action) {
        if (panel != null && panel.isOpen()) {
            panel.collapse();
            return action == 1; // back only closes the panel
        }
        return false;
    }

    @Override
    public void onKeyUsed(int action) {
    }

    @Override
    public void openPanel() {
        if (panel != null && prefs.getBoolean("use_notification_panel", true)) {
            ticker.halt();
            panel.expand();
        }
    }

    @Override
    public void onPanelShown(boolean shown) {
        if (bar != null) {
            bar.setTriggerVisible(!shown);
        }
    }

    @Override
    public void onDoNotDisturbChanged() {
        if (dnd() && ticker != null) {
            ticker.halt();
        }
        feed();
    }

    @Override
    public void onTicking(boolean ticking) {
        if (bar != null) {
            bar.setTickerShowing(ticking);
        }
    }
}
