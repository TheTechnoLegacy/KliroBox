package com.techno.technoui.themes.common.quicksettings;

import android.graphics.Typeface;
import android.widget.TextView;

public final class LFix {
    /** Fonts.apply() resets typefaces; Android 5 tile labels are sans-serif-condensed. */
    public static void condense(TextView[] t) {
        try {
            Typeface f = Typeface.create("sans-serif-condensed", Typeface.NORMAL);
            for (TextView v : t) {
                if (v != null) {
                    v.setTypeface(f);
                }
            }
        } catch (Throwable e) {
        }
    }
}
