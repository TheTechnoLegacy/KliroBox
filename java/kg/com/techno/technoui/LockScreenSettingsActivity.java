package com.techno.technoui;

import android.app.ActionBar;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import android.widget.Toast;
import com.techno.technoui.kg43.LockScreen;

public class LockScreenSettingsActivity extends PreferenceActivity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(getResources().getIdentifier("lock_screen_preferences", "xml", getPackageName()));
        ActionBar ab = getActionBar();
        if (ab != null) {
            ab.setDisplayHomeAsUpEnabled(true);
        }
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
