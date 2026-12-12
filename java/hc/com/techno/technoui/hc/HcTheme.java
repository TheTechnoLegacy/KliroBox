package com.techno.technoui.hc;

import android.accessibilityservice.AccessibilityService;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.service.notification.StatusBarNotification;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.widget.ImageView;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.TextView;

import com.techno.technoui.UiTheme;
import com.techno.technoui.ics.IcsFullscreenDetector;
import com.techno.technoui.ics.IcsSettings;
import com.techno.technoui.jb.JbNotificationPanel;
import com.techno.technoui.jb.JbStatusBar;
import com.techno.technoui.jb.JbTab;

import java.lang.reflect.Field;

/** Android 3.2 (Honeycomb) theme: one tablet system bar (nav keys left, clock / signal / battery right). */
public class HcTheme implements UiTheme {
    AccessibilityService svc;
    WindowManager wm;
    HcNavBar nav;
    JbStatusBar status;
    JbNotificationPanel panel;
    IcsFullscreenDetector fs;
    StatusBarNotification[] last;
    boolean ime;
    boolean hidden;
    float dx, dy;
    boolean down;

    final HcKey.Hook hook = new HcKey.Hook() {
        @Override
        public boolean onKeyAction(int action) {
            JbNotificationPanel p = panel;
            if (p != null && p.isOpen()) {
                p.collapse();
                return action == 1;
            }
            return false;
        }
    };

    final View.OnTouchListener tap = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View v, MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                dx = e.getRawX();
                dy = e.getRawY();
                down = true;
            } else if (a == MotionEvent.ACTION_UP) {
                int slop = android.view.ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
                if (down && Math.abs(e.getRawX() - dx) < slop && Math.abs(e.getRawY() - dy) < slop) {
                    toggle();
                }
                down = false;
            } else if (a == MotionEvent.ACTION_CANCEL) {
                down = false;
            }
            return true;
        }
    };

    final IcsFullscreenDetector.Listener fsl = new IcsFullscreenDetector.Listener() {
        @Override
        public void onSystemBarsChanged(boolean statusHidden, boolean navHidden) {
            setHidden(navHidden || statusHidden);
        }
    };

    void toggle() {
        JbNotificationPanel p = panel;
        if (p == null) {
            return;
        }
        SharedPreferences sp = IcsSettings.prefs(svc);
        if (!sp.getBoolean("use_notification_panel", true)) {
            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
            return;
        }
        if (p.isOpen()) {
            p.collapse();
        } else {
            p.expand();
        }
    }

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
            float to = hide ? v.getHeight() : 0f;
            v.animate().translationY(to).setDuration(250L)
                    .setInterpolator(hide ? new AccelerateInterpolator(1.5f) : new DecelerateInterpolator(1.5f)).start();
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void attach(AccessibilityService s) {
        svc = s;
        JbTab.sRes = s.getResources();
        JbTab.sPkg = s.getPackageName();
        JbTab.sGb = true;
        sigSwap(true);
        wm = (WindowManager) s.getSystemService("window");
        try {
            panel = new JbNotificationPanel(s);
            panel.attach();
            if (last != null) {
                panel.setNotifications(last);
            }
        } catch (Throwable t) {
            panel = null;
        }
        if (IcsSettings.isNavBarEnabled(s)) {
            nav = new HcNavBar(s, hook);
            wm.addView(nav, HcNavBar.windowParams(s));
            nav.setImeVisible(ime);
        }
        if (IcsSettings.isStatusBarEnabled(s)) {
            status = new JbStatusBar(s);
            skinStatus(status);
            hookBattery(status);
            status.setTouchListener(tap);
            wm.addView(status, JbStatusBar.windowParams(s));
            if (last != null) {
                status.setNotifications(offMode() ? null : last);
            }
        }
        hidden = false;
        fs = new IcsFullscreenDetector(s, fsl);
        fs.attach();
    }

    boolean offMode() {
        return "off".equals(IcsSettings.notificationsMode(svc));
    }

    static Object get(Object o, String n) {
        try {
            Field f = o.getClass().getDeclaredField(n);
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Honeycomb look of the status part: bar background, solid AndroidClock font, #525e79 40sp clock. */
    void skinStatus(JbStatusBar sb) {
        try {
            boolean tab = JbTab.on(svc);
            if (tab) {
                JbTab.arrange(sb);
            }
            sb.setBackgroundResource(HcNavBar.res(svc, "hc_status_bar_background"));
            Object c = get(sb, "clock");
            if (c instanceof TextView) {
                TextView t = (TextView) c;
                float d = svc.getResources().getDisplayMetrics().density;
                if (tab) {
                    try {
                        t.setTypeface(Typeface.createFromAsset(svc.getAssets(), "AndroidClock_Solid.ttf"));
                    } catch (Throwable x) {
                        // keep default font
                    }
                    t.setTextSize(2, 40f);
                    t.setTextColor(0xff525e79);
                    t.setPadding(Math.round(4 * d), 0, Math.round(4 * d), Math.round(3 * d));
                } else {
                    // phone: classic Honeycomb/Gingerbread bar, bold white 14sp clock at the right
                    t.setTypeface(Typeface.DEFAULT_BOLD);
                    t.setTextSize(2, 14f);
                    t.setTextColor(0xffffffff);
                    t.setPadding(Math.round(4 * d), 0, Math.round(6 * d), 0);
                }
                t.setIncludeFontPadding(false);
            }
            fixIcons(get(sb, "cluster"));
            Object ic = get(sb, "iconArea");
            if (ic instanceof android.view.View) {
                ((android.view.View) ic).setAlpha(1f);
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    private static final java.util.HashMap<String, int[]> orig = new java.util.HashMap<String, int[]>();
    private static int[] origSig;
    private static int[] origFull;

    /** Phone-resource signal icons (cdma = normal, evdo = data connected) in the cluster's static arrays. */
    void sigSwap(boolean on) {
        try {
            Class<?> k = Class.forName("com.techno.technoui.jb.JbSignalCluster");
            Field fs = k.getDeclaredField("SIG");
            Field ff = k.getDeclaredField("SIG_FULL");
            fs.setAccessible(true);
            ff.setAccessible(true);
            int[] sg = (int[]) fs.get(null);
            int[] fl = (int[]) ff.get(null);
            if (on) {
                if (origSig == null) {
                    origSig = sg.clone();
                    origFull = fl.clone();
                }
                for (int i = 0; i < 5 && i < sg.length; i++) {
                    int a = HcNavBar.res(svc, "hc_stat_sys_signal_" + i + "_cdma");
                    int b = HcNavBar.res(svc, "hc_stat_sys_signal_evdo_" + i);
                    if (a != 0) {
                        sg[i] = a;
                    }
                    if (b != 0 && i < fl.length) {
                        fl[i] = b;
                    }
                }
                for (String nm : new String[] {"WIFI", "WIFI_ACT", "MOBILE_ACT"}) {
                    Field f = k.getDeclaredField(nm);
                    f.setAccessible(true);
                    int[] a = (int[]) f.get(null);
                    if (!orig.containsKey(nm)) {
                        orig.put(nm, a.clone());
                    }
                    for (int i = 0; i < a.length; i++) {
                        if (a[i] != 0) {
                            a[i] = JbTab.m(orig.get(nm)[i]);
                        }
                    }
                }
            } else if (origSig != null) {
                for (String nm : orig.keySet()) {
                    Field f = k.getDeclaredField(nm);
                    f.setAccessible(true);
                    int[] a = (int[]) f.get(null);
                    System.arraycopy(orig.get(nm), 0, a, 0, a.length);
                }
                System.arraycopy(origSig, 0, sg, 0, Math.min(sg.length, origSig.length));
                System.arraycopy(origFull, 0, fl, 0, Math.min(fl.length, origFull.length));
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    /** Cluster icons: undistorted (FIT_CENTER instead of FIT_XY) and no JB wifi/signal overlap. Layout params untouched. */
    void fixIcons(Object o) {
        if (!(o instanceof View)) {
            return;
        }
        View v = (View) o;
        if (v instanceof ImageView) {
            ((ImageView) v).setScaleType(ImageView.ScaleType.FIT_CENTER);
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                android.view.ViewGroup.LayoutParams cp = c.getLayoutParams();
                if (cp instanceof android.widget.LinearLayout.LayoutParams
                        && ((android.widget.LinearLayout.LayoutParams) cp).rightMargin < 0) {
                    ((android.widget.LinearLayout.LayoutParams) cp).rightMargin = 0;
                    c.setLayoutParams(cp);
                }
                fixIcons(c);
            }
        }
    }

    private BroadcastReceiver batRx;
    private int[] chargeFrames;
    private int chargeIdx;
    private final android.os.Handler hnd = new android.os.Handler();
    private final Runnable chargeTick = new Runnable() {
        public void run() {
            ImageView iv = batView;
            if (iv != null && chargeFrames != null) {
                iv.setImageResource(chargeFrames[chargeIdx++ % chargeFrames.length]);
                hnd.postDelayed(this, 1000);
            }
        }
    };
    private ImageView batView;
    private static final int[] LV = {0, 15, 28, 43, 57, 71, 85, 100};

    private int lvl(int pct) {
        int i = pct < 5 ? 0 : pct < 16 ? 1 : pct < 36 ? 2 : pct < 50 ? 3 : pct < 61 ? 4 : pct < 76 ? 5 : pct < 91 ? 6 : 7;
        return i;
    }

    /** Honeycomb battery icons (level-list + charge animation), applied over the phone battery view. */
    void hookBattery(JbStatusBar sb) {
        try {
            Object b = get(sb, "battery");
            if (!(b instanceof ImageView)) {
                return;
            }
            batView = (ImageView) b;
            batRx = new BroadcastReceiver() {
                public void onReceive(Context c, final Intent in) {
                    // the phone bar registers its own battery receiver after attach; run after it
                    hnd.postDelayed(new Runnable() {
                        public void run() {
                            applyBattery(in);
                        }
                    }, 300);
                }
            };
            svc.registerReceiver(batRx, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        } catch (Throwable t) {
            // ignore
        }
    }

    void applyBattery(Intent i) {
        try {
            if (batView == null) {
                return;
            }
            {
                {
                    int lv = i.getIntExtra("level", 0);
                    int sc = Math.max(1, i.getIntExtra("scale", 100));
                    int st = i.getIntExtra("status", 0);
                    boolean chg = st == BatteryManager.BATTERY_STATUS_CHARGING || st == BatteryManager.BATTERY_STATUS_FULL
                            && i.getIntExtra("plugged", 0) != 0;
                    int k = lvl(lv * 100 / sc);
                    hnd.removeCallbacks(chargeTick);
                    if (chg && st != BatteryManager.BATTERY_STATUS_FULL) {
                        chargeFrames = new int[LV.length];
                        for (int j = 0; j < LV.length; j++) {
                            chargeFrames[j] = HcNavBar.res(svc, "hc_stat_sys_battery_charge_anim" + LV[j]);
                        }
                        chargeIdx = k;
                        // Honeycomb animates from the current level up to full
                        int[] fr = new int[LV.length - k];
                        for (int j = 0; j < fr.length; j++) {
                            fr[j] = chargeFrames[k + j];
                        }
                        chargeFrames = fr;
                        chargeIdx = 0;
                        hnd.post(chargeTick);
                    } else {
                        chargeFrames = null;
                        batView.setImageResource(HcNavBar.res(svc, "hc_stat_sys_battery_" + LV[k]));
                    }
                }
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void detach() {
        sigSwap(false);
        JbTab.sGb = false;
        try {
            hnd.removeCallbacks(chargeTick);
            chargeFrames = null;
            batView = null;
            if (batRx != null) {
                svc.unregisterReceiver(batRx);
                batRx = null;
            }
            if (fs != null) {
                fs.detach();
                fs = null;
            }
            if (panel != null) {
                panel.detach();
                panel = null;
            }
            if (nav != null) {
                wm.removeView(nav);
                nav = null;
            }
            if (status != null) {
                wm.removeView(status);
                status = null;
            }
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
    public void onImeVisibilityChanged(boolean b) {
        ime = b;
        if (nav != null) {
            nav.setImeVisible(b);
        }
    }

    @Override
    public void onNotificationPosted(StatusBarNotification n) {
        if (status == null || offMode() || n == null || n.getNotification() == null) {
            return;
        }
        CharSequence t = n.getNotification().tickerText;
        if (t != null) {
            status.tick(n, t);
        }
    }

    @Override
    public void onNotificationRemoved(StatusBarNotification n) {
        if (status != null) {
            status.removeTickerEntry(n);
        }
    }

    @Override
    public void onNotificationsChanged(StatusBarNotification[] n) {
        last = n;
        if (status != null) {
            status.setNotifications(offMode() ? null : n);
        }
        if (panel != null) {
            panel.setNotifications(n);
        }
    }

    @Override
    public void onWindowsChanged() {
        if (fs != null) {
            fs.evaluate();
        }
    }
}
