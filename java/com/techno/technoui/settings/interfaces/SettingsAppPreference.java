package com.techno.technoui.settings.interfaces;

import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.util.SettingsButtonApp;

import android.app.AlertDialog;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.preference.Preference;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** "Select the app opened by Settings button": a Holo dialog listing the launcher apps. */
public class SettingsAppPreference extends Preference {
    private static final String DEFAULT = "Settings (default)";

    public SettingsAppPreference(Context c, AttributeSet a) {
        super(c, a);
        showPicked();
    }

    private void showPicked() {
        CharSequence name = DEFAULT;
        try {
            ComponentName cn = SettingsButtonApp.picked(getContext());
            if (cn != null) {
                PackageManager pm = getContext().getPackageManager();
                name = pm.getActivityInfo(cn, 0).loadLabel(pm);
            }
        } catch (Throwable t) {
            // keep the default text
        }
        setSummary(name);
    }

    @Override
    protected void onClick() {
        final Context c = getContext();
        final PackageManager pm = c.getPackageManager();
        final List<ResolveInfo> apps = new ArrayList<ResolveInfo>(pm.queryIntentActivities(
                new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0));
        Collections.sort(apps, new ResolveInfo.DisplayNameComparator(pm));
        final List<CharSequence> names = new ArrayList<CharSequence>();
        names.add(DEFAULT);
        for (ResolveInfo r : apps) {
            names.add(r.loadLabel(pm));
        }
        final float d = c.getResources().getDisplayMetrics().density;
        ArrayAdapter<CharSequence> adapter = new ArrayAdapter<CharSequence>(c, android.R.layout.select_dialog_item, names) {
            @Override
            public View getView(int pos, View convert, ViewGroup parent) {
                TextView tv = (TextView) super.getView(pos, convert, parent);
                Drawable icon = pos == 0 ? pm.getDefaultActivityIcon() : apps.get(pos - 1).loadIcon(pm);
                if (pos == 0) {
                    try {
                        icon = pm.resolveActivity(new Intent(android.provider.Settings.ACTION_SETTINGS), 0).loadIcon(pm);
                    } catch (Throwable t) {
                        // the generic icon stays
                    }
                }
                int s = Math.round(32 * d);
                icon.setBounds(0, 0, s, s);
                tv.setCompoundDrawables(icon, null, null, null);
                tv.setCompoundDrawablePadding(Math.round(12 * d));
                return tv;
            }
        };
        new AlertDialog.Builder(c, AlertDialog.THEME_HOLO_DARK)
                .setTitle(getTitle())
                .setAdapter(adapter, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String v = null;
                        if (which > 0) {
                            ResolveInfo r = apps.get(which - 1);
                            v = new ComponentName(r.activityInfo.packageName, r.activityInfo.name).flattenToString();
                        }
                        IcsSettings.prefs(c).edit().putString(SettingsButtonApp.KEY, v).apply();
                        showPicked();
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    /** removes the entry from a settings screen unless the current theme is one of the two given versions */
    public static void keepFor(android.preference.PreferenceActivity a, String... themes) {
        String t = IcsSettings.prefs(a).getString("theme", "android_40");
        for (String x : themes) {
            if (x.equals(t)) {
                return;
            }
        }
        Preference p = a.findPreference(SettingsButtonApp.KEY);
        if (p != null) {
            a.getPreferenceScreen().removePreference(p);
        }
    }
}
