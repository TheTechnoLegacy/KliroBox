package com.techno.technoui.themes.lollipop;
import com.techno.technoui.themes.lollipop.navigationbar.L51NavBar;
import com.techno.technoui.themes.lollipop.statusbar.L51StatusBar;

import android.accessibilityservice.AccessibilityService;
import android.content.SharedPreferences;
import android.service.notification.StatusBarNotification;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;

import com.techno.technoui.themes.common.UiTheme;
import com.techno.technoui.themes.common.navigationbar.NavFix;
import com.techno.technoui.themes.common.notification.IcsHeadsUp;
import com.techno.technoui.themes.common.systembar.IcsFullscreenDetector;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.lollipop.panel.P51Shade;

/** Android 5.1 theme, written from the AOSP 5.1 (lollipop-mr1) SystemUI sources. */
public class L51Theme implements UiTheme {
    AccessibilityService svc;
    WindowManager wm;
    L51StatusBar status;
    L51NavBar nav;
    IcsFullscreenDetector fs;
    StatusBarNotification[] last;
    boolean ime;
    boolean fsStatus, fsNav, statusGone, navGone;
    float dx, dy;
    boolean down;

    final IcsFullscreenDetector.Listener fsl = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean statusHidden, boolean navHidden) {
            fsStatus = statusHidden;
            fsNav = navHidden;
            applyVisibility();
        }
    };

    P51Shade shade;
    L51Heads heads;

    final Runnable headsChanged = new Runnable() {
        @Override
        public void run() {
            onNotificationsChanged(last);
        }
    };

    /** "On but replacing system": the system's own pop-up is only turned off when ours stands in. */
    void applySystemHeadsUp() {
        IcsHeadsUp.apply(svc, heads != null && heads.enabled()
                && "replace".equals(IcsSettings.notificationsMode(svc)));
    }

    final L51NavBar.Hook hook = new L51NavBar.Hook() {
        @Override
        public boolean onKeyAction(int action) {
            if (shade != null && shade.added) {
                shade.collapse();
                return action == 1;
            }
            return false;
        }
    };

    private View errorView;

    /** Shows the whole cause chain on screen and copies the stack trace, so that it can be reported. */
    void report(String where, Throwable t) {
        android.util.Log.e("p51", where, t);
        StringBuilder sb = new StringBuilder("5.1 panel (" + where + ") - tap to close\n");
        for (Throwable c = t; c != null; c = c.getCause()) {
            sb.append("\n").append(c.getClass().getSimpleName()).append(": ").append(c.getMessage());
            StackTraceElement[] st = c.getStackTrace();
            for (int i = 0; i < st.length && i < (c.getCause() == null ? 6 : 1); i++) {
                sb.append("\n  at ").append(st[i]);
            }
        }
        try {
            ((android.content.ClipboardManager) svc.getSystemService(android.content.Context.CLIPBOARD_SERVICE))
                    .setPrimaryClip(android.content.ClipData.newPlainText("5.1 panel", android.util.Log.getStackTraceString(t)));
        } catch (Throwable ignored) {
            // clipboard not available
        }
        try {
            final android.view.WindowManager wm =
                    (android.view.WindowManager) svc.getSystemService(android.content.Context.WINDOW_SERVICE);
            if (errorView != null) {
                return;
            }
            android.widget.TextView tv = new android.widget.TextView(svc);
            tv.setText(sb);
            tv.setTextSize(11);
            tv.setTextColor(0xffffffff);
            tv.setBackgroundColor(0xee300000);
            tv.setPadding(24, 90, 24, 24);
            tv.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    wm.removeView(v);
                    errorView = null;
                }
            });
            wm.addView(tv, new android.view.WindowManager.LayoutParams(-1, -2, 2032, 8, -3));
            errorView = tv;
        } catch (Throwable ignored) {
            // no overlay
        }
    }

    boolean useOwnShade() {
        try {
            return shade != null && IcsSettings.prefs(svc).getBoolean("use_notification_panel", true);
        } catch (Throwable t) {
            return shade != null;
        }
    }

    /**
     * The status bar's touches go straight to the shade, whose PanelView does the peek, the drag
     * and the fling as on 5.1. In tap-to-open mode, or with the system shade, only taps/pulls count.
     */
    final View.OnTouchListener pull = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View v, MotionEvent e) {
            int slop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
            boolean tap = com.techno.technoui.themes.common.notification.TapOpen.tapMode();
            boolean own = useOwnShade();
            if (heads != null && e.getActionMasked() == MotionEvent.ACTION_DOWN) {
                heads.close(); // pulling the shade: the pop-up goes into it
            }
            if (own && !tap) {
                try {
                    shade.onStatusBarTouch(e);
                } catch (Throwable t) {
                    report("touch", t);
                }
                return true;
            }
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    dx = e.getRawX();
                    dy = e.getRawY();
                    down = true;
                    return true;
                case MotionEvent.ACTION_MOVE:
                    if (down && !tap && e.getRawY() - dy > slop) {
                        svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
                        down = false;
                    }
                    return true;
                case MotionEvent.ACTION_UP:
                    if (down && Math.hypot(e.getRawX() - dx, e.getRawY() - dy) <= slop * 2) {
                        if (!own) {
                            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
                        } else if (shade.isOpen()) {
                            shade.collapse();
                        } else {
                            shade.expand();
                        }
                    }
                    down = false;
                    return true;
                default:
                    down = false;
                    return true;
            }
        }
    };

    /** "Hide in full screen" is a separate choice for each bar, as on the other themes. */
    void applyVisibility() {
        if (svc == null) {
            return;
        }
        boolean s = fsStatus && IcsSettings.isStatusBarHiddenInFullscreen(svc);
        boolean n = fsNav && IcsSettings.isNavBarHiddenInFullscreen(svc);
        if (s != statusGone) {
            statusGone = s;
            slide(status, s);
            if (s && shade != null && shade.isOpen()) {
                shade.collapse();
            }
        }
        if (n != navGone) {
            navGone = n;
            slide(nav, n);
        }
    }

    final SharedPreferences.OnSharedPreferenceChangeListener prefsListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
        @Override
        public void onSharedPreferenceChanged(SharedPreferences p, String key) {
            prefChanged(key);
        }
    };

    void prefChanged(String key) {
        if (svc == null || key == null) {
            return;
        }
        if ("status_bar_enabled".equals(key) || "status_bar_thickness".equals(key)
                || "status_bar_side_padding".equals(key) || "mock_signal".equals(key)
                || "data_icon_wifi".equals(key) || "color_ind".equals(key) || "color_ind_color".equals(key)
                || IcsSettings.isNavBarKey(key)) {
            onConfigurationChanged();
        } else if (IcsSettings.isFullscreenKey(key)) {
            applyVisibility();
        } else if ("notifications_mode".equals(key) || "l51_heads_up".equals(key)) {
            if (heads != null && !heads.enabled()) {
                heads.close();
            }
            applySystemHeadsUp();
            onNotificationsChanged(last);
        } else if ("use_notification_panel".equals(key)) {
            if (!useOwnShade() && shade != null && shade.isOpen()) {
                shade.collapse();
            }
        }
    }

    void slide(View v, boolean hide) {
        if (v == null) {
            return;
        }
        try {
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) v.getLayoutParams();
            if (lp != null) {
                if (hide) {
                    lp.flags |= 0x10;
                } else {
                    lp.flags &= ~0x10;
                }
                wm.updateViewLayout(v, lp);
            }
            // the window's own size: a bar that has just been added is not measured yet
            boolean side = v == nav && lp != null && lp.width > 0;
            float x = hide && side ? lp.width : 0f;
            float y = 0f;
            if (hide && !side && lp != null) {
                y = v == status ? -lp.height : lp.height;
            }
            v.animate().translationX(x).translationY(y).setDuration(250L)
                    .setInterpolator(hide ? new AccelerateInterpolator(1.5f) : new DecelerateInterpolator(1.5f)).start();
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService("window");
        IcsSettings.prefs(s).registerOnSharedPreferenceChangeListener(prefsListener);
        try {
            shade = new P51Shade(s);
            if (last != null) {
                shade.setNotifications(last);
            }
        } catch (Throwable t) {
            report("start", t);
            shade = null;
        }
        heads = shade == null ? null : new L51Heads(s, shade, headsChanged);
        applySystemHeadsUp();
        if (IcsSettings.isNavBarEnabled(s)) {
            nav = new L51NavBar(s, hook);
            wm.addView(nav, L51NavBar.windowParams(s));
            NavFix.watch(nav, wm);
            nav.setImeVisible(ime);
        }
        if (IcsSettings.isStatusBarEnabled(s)) {
            status = new L51StatusBar(s);
            status.setOnTouchListener(pull);
            wm.addView(status, L51StatusBar.windowParams(s));
            if (last != null && !"off".equals(IcsSettings.notificationsMode(s))) {
                status.setNotifications(last);
            }
        }
        fsStatus = fsNav = statusGone = navGone = false;
        fs = new IcsFullscreenDetector(s, fsl);
        fs.attach();
    }

    @Override
    public void detach() {
        try {
            if (svc != null) {
                IcsSettings.prefs(svc).unregisterOnSharedPreferenceChangeListener(prefsListener);
            }
            if (fs != null) {
                fs.detach();
            }
            if (heads != null) {
                heads.detach();
            }
            if (shade != null) {
                shade.destroy();
            }
            if (status != null) {
                wm.removeView(status);
            }
            if (nav != null) {
                wm.removeView(nav);
            }
        } catch (Throwable t) {
            // ignore
        }
        heads = null;
        status = null;
        nav = null;
        fs = null;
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
        if (nav != null) {
            nav.setImeVisible(v);
        }
    }

    @Override
    public void onNotificationPosted(StatusBarNotification n) {
        if (heads != null && n != null) {
            heads.onPosted(n);
        }
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification n) {
        if (heads != null && n != null) {
            heads.onRemoved(n);
        }
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] list) {
        last = list;
        if (heads != null) {
            list = heads.withoutCurrent(list);
        }
        if (shade != null) {
            try {
                shade.setNotifications(list);
            } catch (Throwable t) {
                report("notifications", t);
            }
        }
        if (status != null) {
            status.setNotifications("off".equals(IcsSettings.notificationsMode(svc)) ? null : list);
        }
    }

    @Override
    public void onWindowsChanged() {
        if (fs != null) {
            fs.evaluate();
        }
    }
}
