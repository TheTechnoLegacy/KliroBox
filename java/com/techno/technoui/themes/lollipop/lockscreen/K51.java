package com.techno.technoui.themes.lollipop.lockscreen;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.util.AttributeSet;

/**
 * Stand-in for com.android.internal.R in the 4.2 keyguard port: ids/strings/dimens are looked up by name in this
 * package's resources (the AOSP names are kept; strings/dimens/bools use the kg51_ prefix where a prefix is needed).
 */
public final class K51 {
    static Context ctx;
    static Resources res;
    static String pkg;

    private K51() {
    }

    static void init(Context c) {
        ctx = c.getApplicationContext() != null ? c.getApplicationContext() : c;
        res = c.getResources();
        pkg = c.getPackageName();
    }

    static int id(String n) {
        return res.getIdentifier(n, "id", pkg);
    }

    static int str(String n) {
        return res.getIdentifier("kg51_" + n, "string", pkg);
    }

    static int dimen(String n) {
        return res.getIdentifier("kg51_" + n, "dimen", pkg);
    }

    static int bool(String n) {
        return res.getIdentifier("kg51_" + n, "bool", pkg);
    }

    static int drawable(String n) {
        return res.getIdentifier("ik51_" + n, "drawable", pkg);
    }

    static int layout(String n) {
        return res.getIdentifier("lk51_" + n, "layout", pkg);
    }

    static int fraction(String n) {
        return res.getIdentifier("kg51_" + n, "fraction", pkg);
    }

    static int color(String n) {
        return res.getIdentifier("kg51_" + n, "color", pkg);
    }

    static int style(String n) {
        return 0;
    }

    static int dp(Resources r, String n) {
        return r.getDimensionPixelSize(dimen(n));
    }

    /** obtainStyledAttributes by attribute names (the id array must be sorted; the returned map gives the index of each name) */
    public static final class Attrs {
        final TypedArray a;
        final int[] ix;

        Attrs(Context c, AttributeSet set, String... names) {
            int[] ids = new int[names.length];
            int[] sorted = new int[names.length];
            for (int i = 0; i < names.length; i++) {
                ids[i] = c.getResources().getIdentifier(names[i], "attr", c.getPackageName());
                sorted[i] = ids[i];
            }
            java.util.Arrays.sort(sorted);
            ix = new int[names.length];
            for (int i = 0; i < names.length; i++) {
                ix[i] = java.util.Arrays.binarySearch(sorted, ids[i]);
            }
            a = c.obtainStyledAttributes(set, sorted);
        }
    }
}
