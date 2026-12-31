package com.techno.technoui.themes.common.quicksettings;

import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.view.View;

/** Rebuilds a QuickSettings view live when the tile prefs change. */
public final class QsWatch implements SharedPreferences.OnSharedPreferenceChangeListener {
    final View v;

    public QsWatch(View v) {
        this.v = v;
        try {
            PreferenceManager.getDefaultSharedPreferences(v.getContext()).registerOnSharedPreferenceChangeListener(this);
        } catch (Throwable t) {
        }
    }

    public void onSharedPreferenceChanged(SharedPreferences sp, String key) {
        if (!QsCfg.KEY.equals(key) && !"qs_sys_icons".equals(key)) {
            return;
        }
        v.post(new Runnable() {
            public void run() {
                try {
                    v.getClass().getMethod("rebuild").invoke(v);
                } catch (Throwable t) {
                }
            }
        });
    }
}
