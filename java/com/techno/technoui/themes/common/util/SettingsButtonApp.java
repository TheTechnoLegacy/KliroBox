package com.techno.technoui.themes.common.util;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.provider.Settings;

/** What the Settings button of the 4.0 - 5.1 panels opens: the app picked by the user, else the system Settings. */
public final class SettingsButtonApp {
    public static final String KEY = "settings_button_app";

    private SettingsButtonApp() {
    }

    /** the picked launcher activity, or null when none is picked or it is gone / disabled */
    public static ComponentName picked(Context c) {
        try {
            String v = IcsSettings.prefs(c).getString(KEY, null);
            ComponentName cn = v == null ? null : ComponentName.unflattenFromString(v);
            if (cn == null) {
                return null;
            }
            ActivityInfo ai = c.getPackageManager().getActivityInfo(cn, 0);
            return ai.enabled && ai.applicationInfo.enabled ? cn : null;
        } catch (Throwable t) {
            return null;
        }
    }

    public static Intent intent(Context c) {
        String theme = IcsSettings.prefs(c).getString("theme", "android_40");
        boolean applies = "android_40".equals(theme) || "android_41".equals(theme) || "android_41_43".equals(theme)
                || "android_44".equals(theme) || "android_51".equals(theme);
        ComponentName cn = applies ? picked(c) : null;
        Intent i = cn == null ? new Intent(Settings.ACTION_SETTINGS)
                : new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER).setComponent(cn)
                        .addFlags(Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        return i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }
}
