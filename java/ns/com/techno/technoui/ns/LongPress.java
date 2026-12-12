package com.techno.technoui.ns;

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

    static boolean enabled(Context c) {
        try {
            return com.techno.technoui.rc.Rc.sp(c).getBoolean("notif_style_direct", false);
        } catch (Throwable t) {
            return false;
        }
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
                if (!(cb instanceof ViewGroup)) {
                    return;
                }
                final ViewGroup g = (ViewGroup) cb;
                if (!enabled(g.getContext())) {
                    return;
                }
                final View child = (View) cb.getClass().getMethod("getChildAtPosition", MotionEvent.class)
                        .invoke(cb, e);
                if (child == null) {
                    return;
                }
                if (!seen) {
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

    static void fire(View child) {
        try {
            StatusBarNotification sbn = (StatusBarNotification) child.getClass().getMethod("getNotification")
                    .invoke(child);
            if (sbn == null) {
                return;
            }
            long now = SystemClock.uptimeMillis();
            MotionEvent c = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0f, 0f, 0);
            child.dispatchTouchEvent(c);
            c.recycle();
            NotifStyle.show(child.getContext(), sbn);
        } catch (Throwable t) {
            android.widget.Toast.makeText(child.getContext(), "Style fire: " + t,
                    android.widget.Toast.LENGTH_LONG).show();
        }
    }
}
