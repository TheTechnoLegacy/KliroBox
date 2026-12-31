package com.techno.technoui.main;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.ListPreference;
import android.util.AttributeSet;

/** The theme list: the three classic entries are stored as theme=android_10_22 + classic_era. */
public class ThemePreference extends ListPreference {
    public ThemePreference(Context c, AttributeSet a) {
        super(c, a);
    }

    @Override
    protected boolean persistString(String v) {
        String era = "android_10_11".equals(v) ? "10" : "android_15_16".equals(v) ? "15"
                : "android_10_22".equals(v) ? "20" : null;
        if (era != null) {
            // era first: the theme listener must already see it
            getSharedPreferences().edit().putString("classic_era", era).commit();
            v = "android_10_22";
        }
        return super.persistString(v);
    }

    @Override
    protected String getPersistedString(String def) {
        String v = super.getPersistedString(def);
        if ("android_10_22".equals(v)) {
            SharedPreferences p = getSharedPreferences();
            String era = p == null ? "20" : p.getString("classic_era", "20");
            return "10".equals(era) ? "android_10_11" : "15".equals(era) ? "android_15_16" : v;
        }
        return v;
    }
}
