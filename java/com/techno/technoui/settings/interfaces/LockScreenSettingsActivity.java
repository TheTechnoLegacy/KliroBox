package com.techno.technoui.settings.interfaces;

import android.app.ActionBar;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceManager;
import android.preference.PreferenceScreen;
import android.widget.Toast;
import com.techno.technoui.themes.common.lockscreen.LockScreen;
import com.techno.technoui.themes.common.lockscreen.LockStyle;

public class LockScreenSettingsActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(getResources().getIdentifier("lock_screen_preferences", "xml", getPackageName()));
        styleForTheme();
        ActionBar ab = getActionBar();
        if (ab != null) {
            ab.setDisplayHomeAsUpEnabled(true);
        }
    }

    /** The style follows the theme; the list only stays for Android 2.0-2.2, which has two lock screens. */
    private void styleForTheme() {
        Preference p = findPreference("lock_screen_style");
        if (!(p instanceof ListPreference)) {
            return;
        }
        SharedPreferences sp = PreferenceManager.getDefaultSharedPreferences(this);
        if (!"android_10_22".equals(sp.getString("theme", "android_40"))
                || !"20".equals(sp.getString("classic_era", "20"))) {
            getPreferenceScreen().removePreference(p);
            return;
        }
        ListPreference list = (ListPreference) p;
        list.setEntries(new CharSequence[] {"Android 2.0 - 2.1", "Android 2.2"});
        list.setEntryValues(new CharSequence[] {"android_20", "android_22"});
        list.setValue(LockStyle.of(sp));
    }

    @Override
    public boolean onPreferenceTreeClick(PreferenceScreen ps, Preference p) {
        if ("test_lock_screen".equals(p.getKey())) {
            if (!LockScreen.test()) {
                Toast.makeText(this, "Turn on the accessibility service first", Toast.LENGTH_LONG).show();
            }
            return true;
        }
        return super.onPreferenceTreeClick(ps, p);
    }
}
