package com.techno.technoui.bk;

import android.app.AlertDialog;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import android.provider.Settings;
import android.text.format.DateFormat;

import com.techno.technoui.ics.IcsSettings;

import java.util.Date;

/** Others > About: laid out like Android 4.3's Settings "About phone" page, showing this app's info. */
public class AboutActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        Resources r = getResources();
        addPreferencesFromResource(r.getIdentifier("about_preferences", "xml", getPackageName()));
        PackageInfo pi = null;
        try {
            pi = getPackageManager().getPackageInfo(getPackageName(), 0);
        } catch (Throwable t) {
            // ignore
        }
        set("about_name", getApplicationInfo().loadLabel(getPackageManager()).toString());
        set("about_package", getPackageName());
        set("about_version", pi != null ? pi.versionName : "?");
        set("about_build", pi != null ? "v" + pi.versionCode + " (" + DateFormat.getDateFormat(this).format(new Date(pi.lastUpdateTime)) + ")" : "?");
        set("about_android", Build.VERSION.RELEASE + " (API " + Build.VERSION.SDK_INT + ")");
        set("about_model", Build.MODEL);
        findPreference("about_status").setSummary(status());
    }

    void set(String k, String v) {
        findPreference(k).setSummary(v);
    }

    String theme() {
        try {
            String v = IcsSettings.prefs(this).getString("theme", "android_40");
            Resources r = getResources();
            String[] vals = r.getStringArray(r.getIdentifier("theme_values", "array", getPackageName()));
            String[] ents = r.getStringArray(r.getIdentifier("theme_entries", "array", getPackageName()));
            for (int i = 0; i < vals.length; i++) {
                if (vals[i].equals(v)) {
                    return ents[i];
                }
            }
            return v;
        } catch (Throwable t) {
            return "?";
        }
    }

    boolean running() {
        try {
            String s = Settings.Secure.getString(getContentResolver(), Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            return s != null && s.contains(getPackageName());
        } catch (Throwable t) {
            return false;
        }
    }

    String status() {
        return "Service: " + (running() ? "enabled" : "disabled") + "\nTheme: " + theme();
    }

    @Override
    protected void onResume() {
        super.onResume();
        findPreference("about_status").setSummary(status());
    }

    @Override
    public boolean onPreferenceTreeClick(PreferenceScreen s, Preference p) {
        String k = p.getKey();
        if ("about_legal".equals(k)) {
            new AlertDialog.Builder(this).setTitle("Legal information")
                    .setMessage("LegacyBox re-creates the look of older Android system interfaces.\n\n"
                            + "Artwork, layouts and behaviour are based on the Android Open Source Project, "
                            + "licensed under the Apache License, Version 2.0 "
                            + "(http://www.apache.org/licenses/LICENSE-2.0).\n\n"
                            + "Android is a trademark of Google LLC. This app is not affiliated with or endorsed by Google.")
                    .setPositiveButton(android.R.string.ok, null).show();
            return true;
        }
        if ("about_status".equals(k)) {
            new AlertDialog.Builder(this).setTitle("Status").setMessage(status()).setPositiveButton(android.R.string.ok, null).show();
            return true;
        }
        return super.onPreferenceTreeClick(s, p);
    }
}
