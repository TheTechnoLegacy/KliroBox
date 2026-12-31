package com.techno.technoui.themes.common.notification;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.service.notification.StatusBarNotification;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;

/** Long-press detection for notification cards, fed from the shared swipe helper of every theme. */
public final class LongPress {
    static final Handler H = new Handler(Looper.getMainLooper());
    static Runnable pending;
    static float downX, downY;
    static long downTime = -1;
    static boolean seen;

    static boolean styleDirect(Context c) {
        try {
            return com.techno.technoui.themes.common.recents.Rc.sp(c).getBoolean("notif_style_direct", false);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Jelly Bean (4.1-4.3) themes: long-press shows the "App info" popup like PhoneStatusBar.getNotificationLongClicker() */
    static boolean appInfo(Context c) {
        try {
            String t = com.techno.technoui.themes.common.prefs.IcsSettings.prefs(c).getString("theme", "android_40");
            return "android_41".equals(t) || "android_41_43".equals(t) || "android_42".equals(t) || "android_43".equals(t);
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean enabled(Context c) {
        return styleDirect(c) || appInfo(c);
    }

    static void cancel() {
        if (pending != null) {
            H.removeCallbacks(pending);
            pending = null;
        }
    }

    public static void track(Object cb, MotionEvent e) {
        try {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                if (pending != null && downTime == e.getDownTime()) {
                    return;
                }
                cancel();
                AppInfoPopup.dismissOpen(); // pressing anywhere else closes an open "App info" popup
                if (!(cb instanceof ViewGroup)) {
                    return;
                }
                final ViewGroup g = (ViewGroup) cb;
                if (!enabled(g.getContext())) {
                    return;
                }
                final View child = (View) cb.getClass().getMethod("getChildAtPosition", MotionEvent.class)
                        .invoke(cb, e);
                if (child == null || !inside(child, e)) {
                    return;
                }
                if (!seen && styleDirect(g.getContext())) {
                    seen = true;
                    android.widget.Toast.makeText(g.getContext(), "Style: hold detected on "
                            + child.getClass().getSimpleName(), android.widget.Toast.LENGTH_SHORT).show();
                }
                downX = e.getRawX();
                downY = e.getRawY();
                downTime = e.getDownTime();
                pending = new Runnable() {
                    @Override
                    public void run() {
                        pending = null;
                        fire(child);
                    }
                };
                H.postDelayed(pending, ViewConfiguration.getLongPressTimeout());
            } else if (a == MotionEvent.ACTION_MOVE) {
                if (pending != null && cb instanceof ViewGroup) {
                    int slop = ViewConfiguration.get(((ViewGroup) cb).getContext()).getScaledTouchSlop();
                    if (Math.abs(e.getRawX() - downX) > slop || Math.abs(e.getRawY() - downY) > slop) {
                        cancel();
                    }
                }
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                cancel();
            }
        } catch (Throwable t) {
            if (cb instanceof ViewGroup) {
                android.widget.Toast.makeText(((ViewGroup) cb).getContext(), "Style track: " + t,
                        android.widget.Toast.LENGTH_LONG).show();
            }
        }
    }

    /** the touch must be on the visible part of the notification (not on blank space of the list) */
    static boolean inside(View child, MotionEvent e) {
        float x = e.getX(), y = e.getY();
        if (child.getVisibility() != View.VISIBLE || child.getAlpha() <= 0f) {
            return false;
        }
        if (x < child.getLeft() || x >= child.getRight() || y < child.getTop() || y >= child.getBottom()) {
            return false;
        }
        try {
            // an expandable row that is shorter than its layout box: only its content counts
            int h = (Integer) child.getClass().getMethod("getContentHeight").invoke(child);
            if (h > 0 && y >= child.getTop() + h) {
                return false;
            }
        } catch (Throwable t) {
            // other rows: the box is the card
        }
        return true;
    }

    /** the finger must still be on the notification when the timeout fires */
    static boolean stillUnder(View child) {
        int[] loc = new int[2];
        child.getLocationOnScreen(loc);
        return child.isShown() && downX >= loc[0] && downX < loc[0] + child.getWidth()
                && downY >= loc[1] && downY < loc[1] + child.getHeight();
    }

    static void fire(View child) {
        try {
            if (!stillUnder(child)) {
                return;
            }
            StatusBarNotification sbn = (StatusBarNotification) child.getClass().getMethod("getNotification")
                    .invoke(child);
            if (sbn == null) {
                return;
            }
            long now = SystemClock.uptimeMillis();
            MotionEvent c = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0f, 0f, 0);
            child.dispatchTouchEvent(c);
            c.recycle();
            if (!styleDirect(child.getContext()) && appInfo(child.getContext())) {
                AppInfoPopup.show(child, sbn);
            } else {
                NotifStyle.show(child.getContext(), sbn);
            }
        } catch (Throwable t) {
            android.widget.Toast.makeText(child.getContext(), "Style fire: " + t,
                    android.widget.Toast.LENGTH_LONG).show();
        }
    }
}
