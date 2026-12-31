package com.techno.technoui.settings.interfaces;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import android.app.ActionBar;
import android.os.Bundle;
import android.preference.PreferenceActivity;
import android.view.MenuItem;

public class QsMenuActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(0x7f03000c);
        SettingsAppPreference.keepFor(this, "android_41_43", "android_44", "android_51");
        // 5.1 has no configurable quick settings here: only the Settings button entry
        if ("android_51".equals(IcsSettings.prefs(this).getString("theme", "android_40"))) {
            android.preference.PreferenceScreen s = getPreferenceScreen();
            for (int n = s.getPreferenceCount() - 1; n >= 0; n--) {
                if (!(s.getPreference(n) instanceof SettingsAppPreference)) {
                    s.removePreference(s.getPreference(n));
                }
            }
        }
        ActionBar ab = getActionBar();
        if (ab != null) {
            ab.setDisplayHomeAsUpEnabled(true);
        }
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem i) {
        if (i.getItemId() == android.R.id.home) {
            finish();
            return true;
        }
        return super.onOptionsItemSelected(i);
    }
}
