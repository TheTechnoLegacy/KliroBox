package com.techno.technoui.settings.interfaces;
import com.techno.technoui.themes.common.quicksettings.QsCfg;

import android.app.ActionBar;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.view.MenuItem;

public class InterfaceActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(0x7f03000b);
        try {
            String t = QsCfg.sp(this).getString("theme", "android_40");
            if (!"android_41_43".equals(t) && !"android_44".equals(t)) {
                Preference q = findPreference("qs_menu");
                if (q != null) {
                    getPreferenceScreen().removePreference(q);
                }
            }
            if (!"android_41_43".equals(t)) {
                Preference p = findPreference("recents");
                if (p != null) {
                    getPreferenceScreen().removePreference(p);
                }
            }
        } catch (Throwable e) {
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
