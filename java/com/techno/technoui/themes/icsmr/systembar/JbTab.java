package com.techno.technoui.themes.icsmr.systembar;
import com.techno.technoui.themes.jellybean.notification.JbNotificationPanel;

import android.content.Context;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.techno.technoui.themes.common.systembar.SysBar;

import java.lang.reflect.Field;

/** Android 4.1 tablet system bar (one bar at the bottom): used by the 4.1 theme on screens with sw >= 600dp. */
public final class JbTab {
    private JbTab() {}

    /** When set (3.2 theme), jb_* system-icon drawable ids are remapped to the 2.3 (gb_*) ones. */
    public static boolean sGb;
    public static android.content.res.Resources sRes;
    public static String sPkg;

    public static int m(int id) {
        if (!sGb || sRes == null) {
            return id;
        }
        try {
            String n = sRes.getResourceEntryName(id);
            if (n.startsWith("jb_")) {
                int g = sRes.getIdentifier("gb_" + n.substring(3), "drawable", sPkg);
                if (g != 0) {
                    return g;
                }
            }
        } catch (Throwable t) {
            // keep id
        }
        return id;
    }

    static boolean sOn;
    static int sW;
    static float sDx;
    static float sDy;
    static boolean sDown;

    public static boolean on(Context c) {
        try {
            return (SysBar.v32(c) || SysBar.v41(c)) && c.getResources().getConfiguration().smallestScreenWidthDp >= 600;
        } catch (Throwable t) {
            return false;
        }
    }

    static float dens(Context c) {
        return c.getResources().getDisplayMetrics().density;
    }

    public static int barH(Context c) {
        return Math.round(48f * dens(c));
    }

    public static int navW(Context c) {
        return Math.round(240f * dens(c));
    }

    static DisplayMetrics metrics(Context c) {
        DisplayMetrics m = new DisplayMetrics();
        // real pixels of the whole screen: the bar must reach the physical edges whatever the app-visible metrics say
        ((WindowManager) c.getSystemService("window")).getDefaultDisplay().getRealMetrics(m);
        return m;
    }

    /**
     * Keeps the two windows of the tablet bar exactly one bar high (48dp), nav = 240dp at the bottom-left, status =
     * the rest at the bottom-right, both flush with the real screen bottom, so they join up into one black bar.
     */
    public static void fit(final View v, final boolean status) {
        v.getViewTreeObserver().addOnGlobalLayoutListener(new android.view.ViewTreeObserver.OnGlobalLayoutListener() {
            int tries;

            @Override
            public void onGlobalLayout() {
                try {
                    Context c = v.getContext();
                    if (!on(c) || !v.isAttachedToWindow()) {
                        return;
                    }
                    ViewGroup.LayoutParams l = v.getLayoutParams();
                    if (!(l instanceof WindowManager.LayoutParams)) {
                        return;
                    }
                    WindowManager.LayoutParams lp = (WindowManager.LayoutParams) l;
                    WindowManager wm = (WindowManager) c.getSystemService("window");
                    DisplayMetrics m = metrics(c);
                    int w = status ? statusW(c) : navW(c);
                    int h = barH(c);
                    int[] loc = new int[2];
                    v.getLocationOnScreen(loc);
                    int gap = m.heightPixels - (loc[1] + v.getHeight());
                    boolean bad = lp.width != w || lp.height != h || v.getHeight() != h
                            || (gap > 2 && gap < 120 * m.density);
                    if (!bad) {
                        tries = 0;
                        return;
                    }
                    if (tries >= 4) {
                        return;
                    }
                    tries++;
                    lp.width = w;
                    lp.height = h;
                    lp.gravity = status ? 0x55 : 0x53;
                    if (gap > 2 && gap < 120 * m.density) {
                        lp.y -= gap;
                    }
                    wm.updateViewLayout(v, lp);
                } catch (Throwable t) {
                    // ignore
                }
            }
        });
    }

    /** Status (right part of the bar) window width. */
    public static int statusW(Context c) {
        return Math.max(1, metrics(c).widthPixels - navW(c));
    }

    /** Notification popup width (4.1: 416dp, 3.2: 512dp panel on the right). */
    public static int pw(Context c) {
        DisplayMetrics m = metrics(c);
        sOn = true;
        sW = m.widthPixels;
        return Math.min(Math.round((SysBar.v32(c) ? 512f : 416f) * m.density), m.widthPixels);
    }

    public static int ph(Context c) {
        return metrics(c).heightPixels - barH(c);
    }

    public static int px(int panelW) {
        return sOn ? Math.max(0, sW - panelW) : 0;
    }

    public static void phone() {
        sOn = false;
    }

    private static Object get(Object o, String n) {
        try {
            Field f = o.getClass().getDeclaredField(n);
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Re-orders the built phone status bar into the tablet layout: [icons][clock][signal..battery]. */
    public static void arrange(View statusBar) {
        try {
            Context c = statusBar.getContext();
            float d = dens(c);
            Object clk = get(statusBar, "clock");
            Object icons = get(statusBar, "iconArea");
            if (clk instanceof TextView) {
                TextView t = (TextView) clk;
                ViewGroup p = (ViewGroup) t.getParent();
                if (p != null) {
                    p.removeView(t);
                    p.addView(t, 0);
                    t.setTextSize(2, 26f);
                    t.setPadding(Math.round(8 * d), 0, Math.round(4 * d), Math.round(3 * d));
                    p.setPadding(p.getPaddingLeft(), p.getPaddingTop(), Math.round(16 * d), p.getPaddingBottom());
                }
            }
            if (icons instanceof LinearLayout) {
                LinearLayout l = (LinearLayout) icons;
                l.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
                l.setAlpha(0.4f);
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    /** Tap on the bar's notification area toggles the notification panel. */
    public static boolean touch(JbNotificationPanel p, View v, MotionEvent e) {
        int a = e.getActionMasked();
        if (a == MotionEvent.ACTION_DOWN) {
            sDx = e.getRawX();
            sDy = e.getRawY();
            sDown = true;
        } else if (a == MotionEvent.ACTION_UP) {
            int slop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
            if (sDown && p != null && Math.abs(e.getRawX() - sDx) < slop && Math.abs(e.getRawY() - sDy) < slop) {
                if (p.isOpen()) {
                    p.collapse();
                } else {
                    p.expand();
                }
            }
            sDown = false;
        } else if (a == MotionEvent.ACTION_CANCEL) {
            sDown = false;
        }
        return true;
    }
}
