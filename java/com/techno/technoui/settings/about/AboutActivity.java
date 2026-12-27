package com.techno.technoui.settings.about;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.text.SpannableString;
import android.text.method.LinkMovementMethod;
import android.text.util.Linkify;
import android.widget.TextView;

import com.techno.technoui.themes.common.ClassicEra;

import java.io.InputStream;
import java.util.Scanner;
import android.content.pm.PackageInfo;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import android.provider.Settings;
import android.text.format.DateFormat;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.util.Date;

/** Others > About: laid out like Android 4.3's Settings "About phone" page, showing this app's info. */
public class AboutActivity extends PreferenceActivity {
    final long[] mHits = new long[3];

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
            v = ClassicEra.listValue(this, v);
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
            showOpenSource();
            return true;
        }
        if ("about_version".equals(k)) {
            // Android 4.2 DeviceInfoSettings: three quick taps open the platform logo easter egg
            System.arraycopy(mHits, 1, mHits, 0, mHits.length - 1);
            mHits[mHits.length - 1] = android.os.SystemClock.uptimeMillis();
            if (mHits[0] >= (android.os.SystemClock.uptimeMillis() - 500)) {
                try {
                    startActivity(new android.content.Intent(this, EggActivity.class)
                            .setFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                                    | android.content.Intent.FLAG_ACTIVITY_CLEAR_TASK
                                    | android.content.Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS));
                } catch (Throwable t) {
                }
            }
            return true;
        }
        if ("about_status".equals(k)) {
            new AlertDialog.Builder(this).setTitle("Status").setMessage(status()).setPositiveButton(android.R.string.ok, null).show();
            return true;
        }
        return super.onPreferenceTreeClick(s, p);
    }

    void showOpenSource() {
        SpannableString text = new SpannableString("KliroBox re-creates the look of older Android system interfaces.\n\n"
                + "KliroBox is free software, licensed under the GNU General Public License v3.\n\n"
                + "Source code:\nhttps://github.com/TheTechnoLegacy/KliroBox\n\n"
                + "Artwork, layouts and behaviour are based on the Android Open Source Project, "
                + "licensed under the Apache License, Version 2.0 "
                + "(http://www.apache.org/licenses/LICENSE-2.0).\n\n"
                + "Android is a trademark of Google LLC. This app is not affiliated with or endorsed by Google.");
        Linkify.addLinks(text, Linkify.WEB_URLS);
        AlertDialog d = new AlertDialog.Builder(this).setTitle("Open source information")
                .setMessage(text)
                .setNeutralButton("GNU General Public License v3", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        showLicense();
                    }
                })
                .setPositiveButton(android.R.string.ok, null)
                .show();
        TextView message = (TextView) d.findViewById(android.R.id.message);
        if (message != null) {
            message.setMovementMethod(LinkMovementMethod.getInstance());
        }
    }

    /** Second page: the full licence text, from assets. */
    void showLicense() {
        String text;
        try {
            InputStream in = getAssets().open("gpl-3.0.txt");
            Scanner s = new Scanner(in, "UTF-8").useDelimiter("\\A");
            text = s.next();
            s.close();
        } catch (Throwable t) {
            text = "https://www.gnu.org/licenses/gpl-3.0.html";
        }
        new AlertDialog.Builder(this).setTitle("GNU General Public License v3")
                .setMessage(text)
                .setNegativeButton("Back", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        showOpenSource();
                    }
                })
                .setPositiveButton(android.R.string.ok, null)
                .show();
    }
}
