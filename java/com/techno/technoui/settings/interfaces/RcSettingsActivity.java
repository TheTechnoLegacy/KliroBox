package com.techno.technoui.settings.interfaces;

import android.app.ActionBar;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceManager;
import android.preference.PreferenceActivity;
import android.view.MenuItem;

public class RcSettingsActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(0x7f03000a);
        // The dialog style choice only concerns the themes up to 2.3 (1.x themes are saved as android_10_22)
        String theme = PreferenceManager.getDefaultSharedPreferences(this).getString("theme", "android_40");
        Preference style = findPreference("recents_style");
        if (style != null && !"android_10_22".equals(theme) && !"android_23".equals(theme)) {
            getPreferenceScreen().removePreference(style);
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
