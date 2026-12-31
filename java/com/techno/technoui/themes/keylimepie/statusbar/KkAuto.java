package com.techno.technoui.themes.keylimepie.statusbar;

import android.app.KeyguardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.util.TypedValue;
import android.view.accessibility.AccessibilityEvent;

import com.techno.technoui.themes.common.systembar.SysBar;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/**
 * KitKat only draws the translucent status bar for windows that ask for it (FLAG_TRANSLUCENT_STATUS, i.e. the
 * windowTranslucentStatus theme attribute), the launcher and the lock screen. Everything else gets the solid bar.
 */
public final class KkAuto {
    private KkAuto() {
    }

    static final int ATTR_TRANSLUCENT_STATUS = 16843957; // android:windowTranslucentStatus
    static final int ATTR_IS_FLOATING = 16842839;
    static final int ATTR_IS_TRANSLUCENT = 16842840;
    static final int ATTR_SHOW_WALLPAPER = 16843410;

    public static void onEvent(Context c, AccessibilityEvent e) {
        try {
            if (e.getEventType() != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
                return;
            }
            SharedPreferences p = IcsSettings.prefs(c);
            if (!"android_44".equals(p.getString("theme", "")) || !p.getBoolean("system_bar_transparent", false)
                    || !p.getBoolean("kk_auto_opaque", true)) {
                SysBar.auto(false);
                return;
            }
            KeyguardManager km = (KeyguardManager) c.getSystemService(Context.KEYGUARD_SERVICE);
            if (km != null && km.isKeyguardLocked()) {
                SysBar.auto(false);
                return;
            }
            CharSequence pk = e.getPackageName();
            CharSequence cl = e.getClassName();
            if (pk == null || cl == null) {
                return;
            }
            String pkg = pk.toString();
            if (pkg.equals(c.getPackageName()) || pkg.equals("android") || pkg.equals("com.android.systemui")) {
                return;
            }
            PackageManager pm = c.getPackageManager();
            ActivityInfo ai;
            try {
                ai = pm.getActivityInfo(new ComponentName(pkg, cl.toString()), 0);
            } catch (PackageManager.NameNotFoundException x) {
                return; // dialog / popup / IME window: keep the current state
            }
            Intent home = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME);
            ResolveInfo ri = pm.resolveActivity(home, PackageManager.MATCH_DEFAULT_ONLY);
            if (ri != null && ri.activityInfo != null && pkg.equals(ri.activityInfo.packageName)) {
                SysBar.auto(false);
                return;
            }
            Resources r = pm.getResourcesForApplication(ai.applicationInfo);
            Resources.Theme th = r.newTheme();
            th.applyStyle(android.R.style.Theme_DeviceDefault, true);
            int tid = ai.getThemeResource();
            if (tid == 0) {
                tid = ai.applicationInfo.theme;
            }
            if (tid != 0) {
                th.applyStyle(tid, true);
            }
            TypedValue tv = new TypedValue();
            if (flag(th, ATTR_IS_FLOATING, tv)) {
                return;
            }
            boolean translucent = flag(th, ATTR_TRANSLUCENT_STATUS, tv) || flag(th, ATTR_SHOW_WALLPAPER, tv);
            if (!translucent && flag(th, ATTR_IS_TRANSLUCENT, tv)) {
                return; // overlay-style activity: leave whatever is behind it
            }
            SysBar.auto(!translucent);
        } catch (Throwable t) {
        }
    }

    static boolean flag(Resources.Theme th, int attr, TypedValue tv) {
        return th.resolveAttribute(attr, tv, true) && tv.data != 0;
    }
}
