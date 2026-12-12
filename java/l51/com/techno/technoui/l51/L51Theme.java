package com.techno.technoui.l51;

import android.accessibilityservice.AccessibilityService;
import android.service.notification.StatusBarNotification;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;

import com.techno.technoui.UiTheme;
import com.techno.technoui.ics.IcsFullscreenDetector;
import com.techno.technoui.ics.IcsSettings;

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
    boolean down, fired;

    final IcsFullscreenDetector.Listener fsl = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean statusHidden, boolean navHidden) {
            setHidden(navHidden || statusHidden);
        }
    };

    L51Shade shade;
    boolean dragging;
    android.view.VelocityTracker vt;
    float fsDownY;
    long fsDownT;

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

    boolean useOwnShade() {
        try {
            return shade != null && IcsSettings.prefs(svc).getBoolean("use_notification_panel", true);
        } catch (Throwable t) {
            return shade != null;
        }
    }

    /** Pull-down / tap on the status bar opens the notification shade. */
    final View.OnTouchListener pull = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View v, MotionEvent e) {
            int slop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
            if (vt == null) {
                vt = android.view.VelocityTracker.obtain();
            }
            vt.addMovement(e);
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    fsDownY = e.getRawY();
                    fsDownT = e.getEventTime();
                    dx = e.getRawX();
                    dy = e.getRawY();
                    down = true;
                    dragging = false;
                    return true;
                case MotionEvent.ACTION_MOVE:
                    if (down && !dragging && e.getRawY() - dy > slop && !com.techno.technoui.g23.TapOpen.tapMode()) {
                        dragging = true;
                        if (!useOwnShade()) {
                            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
                            down = false;
                            return true;
                        }
                        shade.dragStart();
                    }
                    if (dragging && down) {
                        shade.dragTo(e.getRawY());
                    }
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    vt.computeCurrentVelocity(1000);
                    float vy = vt.getYVelocity();
                    long fdt = e.getEventTime() - fsDownT;
                    if (fdt > 0) {
                        // fast swipe whose release velocity collapsed (lift-off jitter): use the gesture average
                        float avg = (e.getRawY() - fsDownY) * 1000f / fdt;
                        if (Math.abs(avg) >= 720f && Math.abs(vy) < Math.abs(avg) * 0.5f) {
                            vy = avg;
                        }
                    }
                    vt.recycle();
                    vt = null;
                    if (dragging && down && shade != null) {
                        shade.dragEnd(vy);
                    } else if (down && e.getActionMasked() == MotionEvent.ACTION_UP
                            && (!com.techno.technoui.g23.TapOpen.tapMode() || Math.hypot(e.getRawX() - dx, e.getRawY() - dy) <= slop * 2)) {
                        if (useOwnShade()) {
                            if (shade.isOpen()) {
                                shade.collapse();
                            } else {
                                shade.expand();
                            }
                        } else {
                            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
                        }
                    }
                    down = false;
                    dragging = false;
                    return true;
                default:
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
            shade = new L51Shade(s);
            if (last != null) {
                shade.setNotifications(last);
            }
        } catch (Throwable t) {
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
                shade.detach();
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
            shade.setNotifications(list);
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
