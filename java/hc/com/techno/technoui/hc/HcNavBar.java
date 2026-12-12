package com.techno.technoui.hc;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.view.WindowManager;
import android.widget.LinearLayout;

/** Honeycomb 3.2 navigation area of the tablet system bar: Back / Home / Recent (80dp x 48dp each). */
public class HcNavBar extends LinearLayout {
    final HcKey back;
    final int backRes;
    final int backImeRes;

    static int res(Context c, String n) {
        return c.getResources().getIdentifier(n, "drawable", c.getPackageName());
    }

    public HcNavBar(AccessibilityService s, HcKey.Hook hook) {
        super(s);
        setOrientation(HORIZONTAL);
        float d = s.getResources().getDisplayMetrics().density;
        boolean phone = s.getResources().getConfiguration().smallestScreenWidthDp < 600;
        int w = Math.round(80 * d);
        backRes = res(s, "hc_ic_sysbar_back");
        backImeRes = res(s, "hc_ic_sysbar_back_ime");
        back = new HcKey(s, 1, backRes);
        HcKey home = new HcKey(s, 2, res(s, "hc_ic_sysbar_home"));
        HcKey recent = new HcKey(s, 3, res(s, "hc_ic_sysbar_recent"));
        HcKey[] ks = {back, home, recent};
        for (HcKey k : ks) {
            k.setHook(hook);
            k.setColorFilter(0xff000000, android.graphics.PorterDuff.Mode.SRC_IN);
            addView(k, phone ? new LinearLayout.LayoutParams(0, -1, 1f) : new LinearLayout.LayoutParams(w, -1));
        }
        setBackgroundColor(0xff000000);
    }

    public void setImeVisible(boolean v) {
        back.setImageResource(v ? backImeRes : backRes);
    }

    public static int barH(Context c) {
        return Math.round(48 * c.getResources().getDisplayMetrics().density);
    }

    public static WindowManager.LayoutParams windowParams(Context c) {
        float d = c.getResources().getDisplayMetrics().density;
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(c.getResources().getConfiguration().smallestScreenWidthDp < 600 ? -1 : Math.round(240 * d), barH(c), 2032, 0x1000328, -3);
        p.gravity = 0x53;
        p.setTitle("HcNavigationBar");
        return p;
    }
}
