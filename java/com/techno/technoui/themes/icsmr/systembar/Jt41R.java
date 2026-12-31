package com.techno.technoui.themes.icsmr.systembar;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.drawable.Drawable;
import android.text.format.DateFormat;
import android.widget.TextView;

/** Resources of the 4.1.2 tablet SystemUI (jt_ prefix, imported from android-4.1.2_r1) and its Clock. */
public final class Jt41R {
    private Jt41R() {
    }

    public static Drawable d(Context c, String name) {
        int i = c.getResources().getIdentifier("jt_" + name, "drawable", c.getPackageName());
        try {
            return i == 0 ? null : c.getResources().getDrawable(i);
        } catch (Throwable t) {
            return null;
        }
    }

    public static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    static TextView text(Context c, float dp, int color) {
        TextView t = new TextView(c);
        t.setTextSize(1, dp);
        t.setTextColor(color);
        t.setSingleLine(true);
        return t;
    }

    /** statusbar/policy/Clock with AM_PM_STYLE_GONE. */
    static final class Clock extends TextView {
        private boolean registered;
        private final BroadcastReceiver rx = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent i) {
                update();
            }
        };

        Clock(Context c) {
            super(c);
            setSingleLine(true);
        }

        void update() {
            setText(DateFormat.format(DateFormat.is24HourFormat(getContext()) ? "kk:mm" : "h:mm",
                    System.currentTimeMillis()));
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            IntentFilter f = new IntentFilter(Intent.ACTION_TIME_TICK);
            f.addAction(Intent.ACTION_TIME_CHANGED);
            f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
            if (!registered) {
                getContext().registerReceiver(rx, f);
                registered = true;
            }
            update();
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            if (registered) {
                registered = false;
                getContext().unregisterReceiver(rx);
            }
        }
    }
}
