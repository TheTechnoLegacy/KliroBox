package com.techno.technoui.themes.common.util;

import android.content.Context;

/** Name based resource lookup for the converted pattern screens (stand-in for R / com.android.internal.R). */
public final class KP {
    private KP() {
    }

    public static int r(Context c, String type, String name) {
        return c.getResources().getIdentifier(name, type, c.getPackageName());
    }
}
