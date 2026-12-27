package com.techno.technoui.themes.keylimepie.recents;

import android.content.Context;

/** Name based resource lookup for the ported SystemUI classes (stand-in for com.android.systemui.R). */
public final class Rk {
    private Rk() {
    }

    static int r(Context c, String type, String name) {
        return c.getResources().getIdentifier(name, type, c.getPackageName());
    }

    static int id(Context c, String name) {
        return c.getResources().getIdentifier(name, "id", c.getPackageName());
    }
}
