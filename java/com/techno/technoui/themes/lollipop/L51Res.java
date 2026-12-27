package com.techno.technoui.themes.lollipop;

import android.content.Context;
import android.graphics.drawable.Drawable;

/** Access to the l51_ resources imported from AOSP 5.1 SystemUI. */
public final class L51Res {
    private L51Res() {
    }

    public static int id(Context c, String name) {
        return c.getResources().getIdentifier("l51_" + name, "drawable", c.getPackageName());
    }

    public static Drawable drawable(Context c, String name) {
        int i = id(c, name);
        try {
            return i == 0 ? null : c.getResources().getDrawable(i);
        } catch (Throwable t) {
            return null;
        }
    }

    public static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }
}
