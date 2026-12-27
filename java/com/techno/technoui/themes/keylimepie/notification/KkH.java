package com.techno.technoui.themes.keylimepie.notification;

import android.view.View;
import android.view.ViewGroup;
import java.util.HashMap;

/** Helpers for the variable-height notification pile (expanded 4.4 cards). */
public final class KkH {
    private KkH() {
    }

    static int wspec;

    public static void w(int spec) {
        wspec = spec;
    }

    /** Height of one row: expanded rows measure themselves, collapsed rows use the fixed height. */
    public static int h(View v, int def) {
        try {
            if (v instanceof KkTpl.Exp && ((KkTpl.Exp) v).wantsExpanded() && wspec != 0) {
                v.measure(wspec, View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
                return Math.max(def, v.getMeasuredHeight());
            }
        } catch (Throwable t) {
        }
        return def;
    }

    public static int total(ViewGroup g, int def, HashMap gone) {
        int sum = 0;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() == View.GONE || gone.containsKey(c)) {
                continue;
            }
            sum += h(c, def);
        }
        return sum;
    }

    /** 4.4 updateExpansionStates: the top card expands, others collapse unless the user expanded them. */
    public static void upd(ViewGroup g, HashMap gone) {
        boolean first = true;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() == View.GONE || gone.containsKey(c)) {
                continue;
            }
            if (c instanceof KkTpl.Exp) {
                ((KkTpl.Exp) c).autoExpand(first);
            }
            first = false;
        }
    }

    public static void refresh(ViewGroup g, int def) {
        if (g instanceof KkNotificationRowLayout) {
            // forced height follows the sum of row heights
            g.requestLayout();
        }
    }
}
