package com.techno.technoui.themes.jellybean.statusbar;

import android.content.res.Resources;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;

/**
 * Status/navigation bar show/hide for full screen apps, done like android-4.2.2_r1 PhoneWindowManager.selectAnimationLw:
 * the bar WINDOW gets the real dock_top / dock_bottom / dock_right enter and exit window animations (anim/jb_dock_*,
 * copied from core/res/res/anim; decelerate_cubic 250ms in, accelerate_cubic 250ms after a 100ms offset out) which the
 * window manager plays when the window becomes visible / gone, exactly like the real bars.
 */
public final class JbBarAnim {
    private JbBarAnim() {}

    public static void set(View v, WindowManager wm, boolean hide) {
        try {
            if (!(v.getLayoutParams() instanceof WindowManager.LayoutParams)) {
                return;
            }
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) v.getLayoutParams();
            Resources r = v.getResources();
            int g = lp.gravity;
            int h = g & Gravity.HORIZONTAL_GRAVITY_MASK;
            int vg = g & Gravity.VERTICAL_GRAVITY_MASK;
            String side;
            if (vg == Gravity.BOTTOM) {
                side = "bottom";
            } else if (vg == Gravity.TOP) {
                side = "top";
            } else if (h == Gravity.RIGHT) {
                side = "right";
            } else if (h == Gravity.LEFT) {
                side = "left";
            } else {
                side = "top";
            }
            int style = r.getIdentifier("jb_dock_" + side, "style", v.getContext().getPackageName());
            v.animate().cancel();
            Object tag = v.getTag();
            if (tag instanceof Runnable) {
                v.removeCallbacks((Runnable) tag);
                v.setTag(null);
            }
            v.setTranslationX(0f);
            v.setTranslationY(0f);
            v.setAlpha(1f);
            lp.alpha = 1f;
            if (style != 0) {
                lp.windowAnimations = style;
            }
            if (hide) {
                lp.flags |= WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
            } else {
                lp.flags &= ~WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
            }
            wm.updateViewLayout(v, lp);
            v.setVisibility(hide ? View.GONE : View.VISIBLE);
        } catch (Throwable t) {
            // ignore
        }
    }
}
