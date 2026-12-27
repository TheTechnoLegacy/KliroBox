package com.techno.technoui.themes.lollipop;
import com.techno.technoui.themes.lollipop.navigationbar.L51NavBar;
import com.techno.technoui.themes.lollipop.statusbar.L51StatusBar;

import android.accessibilityservice.AccessibilityService;
import android.service.notification.StatusBarNotification;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;

import com.techno.technoui.themes.common.UiTheme;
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
    boolean ime, hidden;
    float dx, dy;
    boolean down;

    final IcsFullscreenDetector.Listener fsl = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean statusHidden, boolean navHidden) {
            setHidden(navHidden || statusHidden);
        }
    };

    P51Shade shade;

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

    void setHidden(boolean h) {
        if (h == hidden) {
            return;
        }
        hidden = h;
        slide(nav, h);
        slide(status, h);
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
            float to = hide ? (v == status ? -v.getHeight() : v.getHeight()) : 0f;
            v.animate().translationY(to).setDuration(250L)
                    .setInterpolator(hide ? new AccelerateInterpolator(1.5f) : new DecelerateInterpolator(1.5f)).start();
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService("window");
        try {
            shade = new P51Shade(s);
            if (last != null) {
                shade.setNotifications(last);
            }
        } catch (Throwable t) {
            report("start", t);
            shade = null;
        }
        if (IcsSettings.isNavBarEnabled(s)) {
            nav = new L51NavBar(s, hook);
            wm.addView(nav, L51NavBar.windowParams(s));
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
        hidden = false;
        fs = new IcsFullscreenDetector(s, fsl);
        fs.attach();
    }

    @Override
    public void detach() {
        try {
            if (fs != null) {
                fs.detach();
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
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification n) {
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] list) {
        last = list;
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
