package com.techno.technoui.themes.common.quicksettings;

import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Forces QS tile labels to stay horizontally centred (they sometimes drifted left after relayouts). */
public final class QsCenter {
    private QsCenter() {}

    public static void text(TextView t) {
        if (t == null) {
            return;
        }
        try {
            t.setGravity(0x31);
            if (android.os.Build.VERSION.SDK_INT >= 17) {
                t.setTextAlignment(View.TEXT_ALIGNMENT_CENTER);
            }
            ViewGroup.LayoutParams lp = t.getLayoutParams();
            if (lp != null) {
                if (lp.width != -1) {
                    lp.width = -1;
                    t.setLayoutParams(lp);
                }
            }
            if (t.getParent() instanceof LinearLayout) {
                ((LinearLayout) t.getParent()).setGravity(1);
            }
            t.requestLayout();
        } catch (Throwable e) {
            // ignore
        }
    }

    public static void tile(View v) {
        if (v instanceof LinearLayout) {
            ((LinearLayout) v).setGravity(1);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                if (c instanceof TextView) {
                    text((TextView) c);
                }
            }
        }
    }
}
