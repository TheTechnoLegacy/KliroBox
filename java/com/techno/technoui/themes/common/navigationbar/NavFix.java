package com.techno.technoui.themes.common.navigationbar;

import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowManager;

/**
 * Keeps our navigation bar overlay flush with the physical screen edge. On some devices/ROMs a type-2032 window is
 * laid out inside the system nav bar's inset even with FLAG_LAYOUT_NO_LIMITS, which leaves our bar sitting above the
 * real one (a "double" nav bar). After layout we measure the gap to the real display edge and shift the window by it.
 */
public final class NavFix implements ViewTreeObserver.OnGlobalLayoutListener {
    final View nav;
    final WindowManager wm;
    int tries;

    NavFix(View nav, WindowManager wm) {
        this.nav = nav;
        this.wm = wm;
    }

    public static void watch(View nav, WindowManager wm) {
        try {
            nav.getViewTreeObserver().addOnGlobalLayoutListener(new NavFix(nav, wm));
        } catch (Throwable t) {
            // ignore
        }
    }

    @Override
    public void onGlobalLayout() {
        try {
            if (!nav.isAttachedToWindow() || nav.getWidth() == 0 || nav.getHeight() == 0) {
                return;
            }
            android.view.ViewGroup.LayoutParams l = nav.getLayoutParams();
            if (!(l instanceof WindowManager.LayoutParams)) {
                return;
            }
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) l;
            DisplayMetrics dm = new DisplayMetrics();
            wm.getDefaultDisplay().getRealMetrics(dm);
            int[] loc = new int[2];
            nav.getLocationOnScreen(loc);
            boolean side = (lp.gravity & 7) == 5 && (lp.gravity & 0x70) != 0x50; // Gravity.RIGHT only (not bottom|right): landscape bar on the right edge
            int gap = side ? dm.widthPixels - (loc[0] + nav.getWidth()) : dm.heightPixels - (loc[1] + nav.getHeight());
            int max = Math.round(120 * dm.density);
            if (gap <= 2 || gap > max) {
                if (gap <= 2) {
                    tries = 0;
                }
                return;
            }
            if (tries >= 3) {
                return;
            }
            tries++;
            if (side) {
                lp.x -= gap;
            } else {
                lp.y -= gap;
            }
            wm.updateViewLayout(nav, lp);
        } catch (Throwable t) {
            // ignore
        }
    }
}
