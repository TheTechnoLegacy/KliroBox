package com.techno.technoui.themes.keylimepie.lockscreen;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.util.AttributeSet;

/**
 * Stand-in for com.android.internal.R in the 4.2 keyguard port: ids/strings/dimens are looked up by name in this
 * package's resources (the AOSP names are kept; strings/dimens/bools use the kg44_ prefix where a prefix is needed).
 */
public final class K44 {
    static Context ctx;
    static Resources res;
    static String pkg;

    private K44() {
    }

    public static void init(Context c) {
        ctx = c.getApplicationContext() != null ? c.getApplicationContext() : c;
        res = c.getResources();
        pkg = c.getPackageName();
    }

    static int id(String n) {
        return res.getIdentifier(n, "id", pkg);
    }

    static int str(String n) {
        return res.getIdentifier("kg44_" + n, "string", pkg);
    }

    static int dimen(String n) {
        return res.getIdentifier("kg44_" + n, "dimen", pkg);
    }

    static int bool(String n) {
        return res.getIdentifier("kg44_" + n, "bool", pkg);
    }

    static int drawable(String n) {
        return res.getIdentifier("i44_" + n, "drawable", pkg);
    }

    public static int layout(String n) {
        return res.getIdentifier("l44_" + n, "layout", pkg);
    }

    static int color(String n) {
        return res.getIdentifier("kg44_" + n, "color", pkg);
    }

    static int style(String n) {
        return 0;
    }

    static int dp(Resources r, String n) {
        return r.getDimensionPixelSize(dimen(n));
    }

    /** obtainStyledAttributes by attribute names (the id array must be sorted; the returned map gives the index of each name) */
    public static final class Attrs {
        public final TypedArray a;
        public final int[] ix;

        public Attrs(Context c, AttributeSet set, String... names) {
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
