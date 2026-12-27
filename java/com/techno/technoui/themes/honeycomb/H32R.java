package com.techno.technoui.themes.honeycomb;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;

/** Resource access + metrics for the Honeycomb 3.2 theme (h32_ resources imported from AOSP android-3.2.4_r1 SystemUI). */
public final class H32R {
    private H32R() {
    }

    static int id(Context c, String name) {
        return c.getResources().getIdentifier("h32_" + name, "drawable", c.getPackageName());
    }

    public static Drawable d(Context c, String name) {
        int i = id(c, name);
        try {
            return i == 0 ? null : c.getResources().getDrawable(i);
        } catch (Throwable t) {
            return null;
        }
    }

    public static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    /** The tablet layout is designed for >=600dp; on a phone every bar dimension is scaled by this factor. */
    public static float k(Context c) {
        float w = c.getResources().getDisplayMetrics().widthPixels / c.getResources().getDisplayMetrics().density;
        return Math.min(1f, w / 640f);
    }

    public static int kdp(Context c, float v) {
        return Math.round(v * k(c) * c.getResources().getDisplayMetrics().density);
    }

    static Typeface face(Context c, String n) {
        try {
            return Typeface.createFromAsset(c.getAssets(), n);
        } catch (Throwable t) {
            return Typeface.DEFAULT;
        }
    }

    static WindowManager.LayoutParams barParams(Context c) {
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, dp(c, 48), 2032, 0x1000328, -3);
        p.gravity = 0x50;
        p.setTitle("H32SystemBar");
        return p;
    }

    /** HoloClock: solid / highlight / foreground clock fonts stacked. */
    public static class Clock extends FrameLayout {
        final TextView solid, bg, fg;
        final boolean full;
        final java.text.SimpleDateFormat[] fmt = new java.text.SimpleDateFormat[1];
        final android.content.BroadcastReceiver rx = new android.content.BroadcastReceiver() {
            @Override
            public void onReceive(Context c, android.content.Intent i) {
                update();
            }
        };

        public Clock(Context c, boolean fullMode, float sp, int solidColor) {
            super(c);
            full = fullMode;
            solid = new TextView(c);
            bg = new TextView(c);
            fg = new TextView(c);
            if (fullMode) {
                bg.setTypeface(face(c, "H32ClockHighlight.ttf"));
                fg.setTypeface(face(c, "H32ClockFg.ttf"));
                bg.setTextColor(0xff999999);
                fg.setTextColor(0xff666666);
                for (TextView t : new TextView[]{bg, fg}) {
                    t.setTextSize(sp);
                    t.setSingleLine(true);
                    t.setGravity(android.view.Gravity.RIGHT);
                    t.setIncludeFontPadding(false);
                    addView(t, new FrameLayout.LayoutParams(-1, -2));
                }
            } else {
                solid.setTypeface(face(c, "H32ClockSolid.ttf"));
                solid.setTextColor(solidColor);
                solid.setTextSize(sp);
                solid.setSingleLine(true);
                solid.setIncludeFontPadding(false);
                addView(solid, new FrameLayout.LayoutParams(-2, -2));
            }
        }

        void update() {
            boolean is24 = android.text.format.DateFormat.is24HourFormat(getContext());
            String f = android.text.format.DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(), is24 ? "Hm" : "hm");
            f = f.replace("a", "").replace(" ", "").replace(" ", "").trim(); // no AM/PM in HoloClock
            String s = new java.text.SimpleDateFormat(f, java.util.Locale.getDefault()).format(new java.util.Date());
            solid.setText(s);
            bg.setText(s);
            fg.setText(s);
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            android.content.IntentFilter f = new android.content.IntentFilter();
            f.addAction(android.content.Intent.ACTION_TIME_TICK);
            f.addAction(android.content.Intent.ACTION_TIME_CHANGED);
            f.addAction(android.content.Intent.ACTION_TIMEZONE_CHANGED);
            getContext().registerReceiver(rx, f);
            update();
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            try {
                getContext().unregisterReceiver(rx);
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    static View spacer(Context c, int w) {
        View v = new View(c);
        v.setLayoutParams(new android.widget.LinearLayout.LayoutParams(w, 1));
        return v;
    }
}
