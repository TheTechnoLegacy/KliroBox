package com.techno.technoui.themes.eclair.statusbar;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Port of com.android.server.status.StatusBarIcon and status_bar_icon.xml: a 25dp image with a count badge. */
final class StatusBarIcon {
    final View view;
    final ImageView image;
    private final TextView numberView;
    int number;
    private int resId;

    /** size is 25dp, smaller only if the status bar thickness setting is under 25dp */
    StatusBarIcon(Context context, int size) {
        float d = context.getResources().getDisplayMetrics().density;
        FrameLayout v = new FrameLayout(context);
        v.setLayoutParams(new LinearLayout.LayoutParams(size, size));
        image = new ImageView(context);
        image.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        v.addView(image, new FrameLayout.LayoutParams(-1, -1));
        numberView = new TextView(context);
        numberView.setTextSize(10f);
        numberView.setTextColor(0xffffffff);
        numberView.setTypeface(Typeface.DEFAULT_BOLD);
        numberView.setGravity(Gravity.CENTER);
        int overlay = context.getResources().getIdentifier("sb_ic_notification_overlay", "drawable",
                context.getPackageName());
        numberView.setBackgroundResource(overlay);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, Gravity.RIGHT | Gravity.BOTTOM);
        lp.rightMargin = Math.round(d);
        lp.bottomMargin = Math.round(d);
        v.addView(numberView, lp);
        numberView.setVisibility(View.GONE);
        v.setTag(this);
        view = v;
    }

    void setImageDrawable(Drawable d) {
        resId = 0;
        image.setImageDrawable(d);
    }

    /** only reloads on a change, so that running animations are not restarted */
    boolean setImageResource(int id) {
        if (id == resId) {
            return false;
        }
        resId = id;
        image.setImageResource(id);
        return true;
    }

    void update(int n) {
        number = n;
        numberView.setText(n > 0 ? String.valueOf(n) : "");
        numberView.setVisibility(n > 0 ? View.VISIBLE : View.GONE);
    }
}
