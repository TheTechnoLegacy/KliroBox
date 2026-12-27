package com.techno.technoui.themes.petitfour.notification;
import com.techno.technoui.themes.common.ClassicEra;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.util.Date;

/** Android 1.0 status_bar_expanded.xml, applied over the 1.6 panel (header, section titles, no title shadow). */
public final class ClassicPanel {
    private static WeakReference<FrameLayout> bar;
    private static TextView date;

    private ClassicPanel() {
    }

    private static int drawable(Context c, String n) {
        return c.getResources().getIdentifier(n, "drawable", c.getPackageName());
    }

    public static void apply(LinearLayout panel) {
        Context c = panel.getContext();
        if (!ClassicEra.is10(c)) {
            return;
        }
        float d = c.getResources().getDisplayMetrics().density;
        LinearLayout header = (LinearLayout) panel.getChildAt(0);
        header.setBackgroundResource(drawable(c, "e10_status_bar_divider_shadow"));
        header.setPadding(0, Math.round(3 * d), Math.round(3 * d), Math.round(5 * d));
        LinearLayout labels = (LinearLayout) header.getChildAt(0);
        labels.setPadding(0, 0, 0, Math.round(d));
        ((LinearLayout.LayoutParams) labels.getLayoutParams()).topMargin = 0;
        for (int i = 0; i < labels.getChildCount(); i++) {
            TextView t = (TextView) labels.getChildAt(i);
            t.setTextSize(18);
            t.setTypeface(Typeface.DEFAULT_BOLD);
            t.setTextColor(0xff000000);
            t.setPadding(0, 0, 0, i == 0 ? 0 : Math.round(d));
        }
        TextView clear = (TextView) header.getChildAt(1);
        clear.setBackgroundResource(drawable(c, "e10_btn_default"));
        clear.setTextSize(14);
        clear.setTextColor(0xff000000);
        clear.setVisibility(View.INVISIBLE);
        LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) clear.getLayoutParams();
        lp.topMargin = 0;
        lp.bottomMargin = 0;
        ViewGroup frame = (ViewGroup) panel.getChildAt(1);
        for (int i = 0; i < frame.getChildCount(); i++) {
            View v = frame.getChildAt(i);
            if (v instanceof ImageView) {
                v.setVisibility(View.GONE);
            }
        }
    }

    public static void title(TextView t) {
        if (ClassicEra.is10(t.getContext())) {
            t.setBackgroundColor(0xff888888);
            t.setPadding(Math.round(5 * t.getResources().getDisplayMetrics().density), 0, 0, 0);
        }
    }

    /** 1.0 TrackingView background and close handle instead of the 1.6 ones */
    public static int res(Context c, int id) {
        if (ClassicEra.is10(c)) {
            String n = c.getResources().getResourceEntryName(id);
            if ("fy_status_bar_close_on".equals(n)) {
                return drawable(c, "e10_status_bar_close_on");
            }
            if ("fy_status_bar_tile".equals(n)) {
                return drawable(c, "e10_status_bar_background");
            }
        }
        return id;
    }

    /** 1.0 StatusBarService: the Clear button is INVISIBLE when there is nothing to clear */
    public static void clearable(TextView clear, boolean any) {
        if (ClassicEra.is10(clear.getContext())) {
            clear.setVisibility(any ? View.VISIBLE : View.INVISIBLE);
        }
    }

    public static void statusBar(FrameLayout statusBar) {
        date = null;
        bar = new WeakReference<FrameLayout>(statusBar);
    }

    /** 1.0 DateView: while the panel is open the long date replaces the notification icons */
    public static void expanded(boolean open) {
        FrameLayout b = bar == null ? null : bar.get();
        if (b == null || !ClassicEra.is10(b.getContext())) {
            return;
        }
        Context c = b.getContext();
        View left = ((ViewGroup) b.getChildAt(0)).getChildAt(0);
        if (date != null) {
            b.removeView(date);
            date = null;
        }
        left.setVisibility(open ? View.INVISIBLE : View.VISIBLE);
        if (!open) {
            return;
        }
        float d = c.getResources().getDisplayMetrics().density;
        date = new TextView(c);
        date.setText(android.text.format.DateFormat.getLongDateFormat(c).format(new Date()));
        date.setTextSize(16);
        date.setTypeface(Typeface.DEFAULT_BOLD);
        date.setTextColor(0xff000000);
        date.setSingleLine(true);
        date.setGravity(android.view.Gravity.CENTER_VERTICAL);
        date.setPadding(Math.round(6 * d), 0, Math.round(6 * d), 0);
        b.addView(date, new FrameLayout.LayoutParams(-2, -1));
    }
}
