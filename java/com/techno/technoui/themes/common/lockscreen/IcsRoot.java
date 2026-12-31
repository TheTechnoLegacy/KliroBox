package com.techno.technoui.themes.common.lockscreen;

import android.content.Context;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/** pref lock_screen_root (default true): use su when available */
public final class IcsRoot {
    public static boolean enabled(Context c) {
        return IcsSettings.prefs(c).getBoolean("lock_screen_root", true);
    }
}
