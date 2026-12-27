package com.techno.technoui.themes.common.statusbar;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import java.lang.reflect.Field;

/**
 * "Battery Style" for every status bar theme: Classic (the theme's own icon),
 * Circular (CM 10.2 style ring) or Percentage-only. Added next to the theme's own
 * battery view, which is hidden for the other two styles.
 */
public final class BatStyle {
    private BatStyle() {
    }

    /** Called at the end of each status bar constructor. */
    public static void install(final View bar) {
        if (bar.getClass().getName().contains(".l.") || bar.getClass().getName().contains(".keylimepie.")) {
            // 4.4 and 5.1: nothing in the status bar is dimmed
            Runnable undim = new Runnable() {
                @Override
                public void run() {
                    undim(bar);
                }
            };
            bar.post(undim);
            bar.postDelayed(undim, 1500);
        }
        bar.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Field f = bar.getClass().getDeclaredField("battery");
                    f.setAccessible(true);
                    View nat = (View) f.get(bar);
                    ViewGroup p = (ViewGroup) nat.getParent();
                    if (!(p instanceof LinearLayout)) {
                        return;
                    }
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
                    lp.gravity = 16;
                    boolean tv;
                    try {
                        bar.getClass().getDeclaredField("batTv");
                        tv = true;
                    } catch (Throwable t) {
                        tv = false;
                    }
                    p.addView(new StyleView(bar.getContext(), nat, tv, bar.getClass().getName().contains(".keylimepie.")), p.indexOfChild(nat) + 1, lp);
                } catch (Throwable t) {
                    // leave the theme's own battery
                }
            }
        });
    }

    /** 25% dim (alpha 0.75) on every icon and the clock; views mid-animation (alpha not 1) are left alone. */
    static void dim(View v) {
        if (v instanceof android.widget.ImageView && v.getAlpha() == 1f && !(v instanceof android.widget.ImageButton)) {
            v.setAlpha(0.75f);
        } else if (v instanceof android.widget.TextView && v.getAlpha() == 1f && v.getParent() instanceof LinearLayout) {
            v.setAlpha(0.75f);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                dim(g.getChildAt(i));
            }
        }
    }

    static void undim(View v) {
        float a = v.getAlpha();
        if (a > 0f && a < 1f) {
            v.setAlpha(1f);
        }
        if (v instanceof android.widget.ImageView) {
            android.widget.ImageView iv = (android.widget.ImageView) v;
            if (iv.getImageAlpha() < 255) {
                iv.setImageAlpha(255);
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                undim(g.getChildAt(i));
            }
        }
    }

    public static final class StyleView extends View implements SharedPreferences.OnSharedPreferenceChangeListener {
        private final View nat;
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        private final float d;
        private String style = "classic";
        private int level = 50;
        private boolean charging;
        private int status;
        private int offset;
        private int circle;
        private SharedPreferences prefs;
        private final BroadcastReceiver rx = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent i) {
                int sc = Math.max(1, i.getIntExtra("scale", 100));
                level = i.getIntExtra("level", 0) * 100 / sc;
                int st = i.getIntExtra("status", 0);
                charging = st == 2 || (st == 5 && i.getIntExtra("plugged", 0) != 0);
                status = st;
                plugged = i.getIntExtra("plugged", 0) != 0;
                removeCallbacks(tick);
                offset = 0;
                if (st == 2) {
                    postDelayed(tick, 50);
                }
                requestLayout();
                invalidate();
            }
        };
        // CM 10.2 CircleBattery: while charging the arc start rotates 3 degrees every 50 ms
        private final Runnable tick = new Runnable() {
            @Override
            public void run() {
                if (cm11 ? (status != 2 && offset == 0) || status == 5 : status != 2) {
                    offset = 0;
                    return;
                }
                offset = offset > 360 ? 0 : offset + 3;
                invalidate();
                postDelayed(this, 50);
            }
        };

        private final boolean themeText;

        private final boolean cm11;
        private boolean plugged;
        private final android.graphics.Path bolt = new android.graphics.Path();

        StyleView(Context c, View nat, boolean themeText, boolean cm11) {
            super(c);
            this.cm11 = cm11;
            this.nat = nat;
            this.themeText = themeText;
            d = c.getResources().getDisplayMetrics().density;
            ring.setStyle(Paint.Style.STROKE);
            ring.setStrokeCap(Paint.Cap.BUTT);
            text.setTextAlign(Paint.Align.CENTER);
            text.setTypeface(Typeface.DEFAULT_BOLD);
            text.setTextSize(12f * d);
            setVisibility(View.GONE);
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            try {
                prefs = IcsSettings.prefs(getContext());
                prefs.registerOnSharedPreferenceChangeListener(this);
            } catch (Throwable t) {
                prefs = null;
            }
            Intent i = getContext().registerReceiver(rx, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (i != null) {
                rx.onReceive(getContext(), i);
            }
            apply();
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            removeCallbacks(tick);
            try {
                getContext().unregisterReceiver(rx);
            } catch (Throwable t) {
                // ignore
            }
            if (prefs != null) {
                prefs.unregisterOnSharedPreferenceChangeListener(this);
            }
        }

        @Override
        public void onSharedPreferenceChanged(SharedPreferences p, String key) {
            if ("battery_style".equals(key)) {
                post(new Runnable() {
                    @Override
                    public void run() {
                        apply();
                    }
                });
            }
        }

        void apply() {
            String s = "classic";
            SharedPreferences sp = null;
            try {
                sp = IcsSettings.prefs(getContext());
                s = sp.getString("battery_style", "classic");
            } catch (Throwable t) {
                // default
            }
            style = s;
            boolean circ = "circular".equals(s);
            boolean pct = "percent".equals(s);
            // The older percentage text (inside the icon on 4.4/5.1, beside it on 4.0/4.1/4.2-4.3) is
            // driven by the legacy prefs: "Classic with Percentage" and "Percentage-only" switch them on.
            if (sp != null) {
                boolean withText = "classic_percent".equals(s) || pct;
                SharedPreferences.Editor e = sp.edit();
                e.putBoolean("battery_text", "classic_percent".equals(s));
                e.putBoolean("battery_text_side", withText);
                e.putBoolean("battery_text_100", withText);
                e.apply();
            }
            // percentage-only: use the theme's own text where it has one, else our own text
            boolean own = circ || (pct && !themeText);
            nat.setVisibility(circ || pct ? View.GONE : View.VISIBLE);
            setVisibility(own ? View.VISIBLE : View.GONE);
            requestLayout();
            invalidate();
        }

        private static final float[] BOLT = {73, 0, 392, 0, 201, 259, 442, 259, 4, 703, 157, 334, 0, 334};

        /** CM 11 BatteryMeterView.CircleBatteryMeterDrawable (without the percentage digits). */
        private void drawCm11(Canvas c) {
            int size = circleSize();
            float stroke = size / 6.5f;
            float left = 4 * d;
            box.set(left + stroke / 2f, stroke / 2f, size - stroke / 2f + left, size - stroke / 2f);
            boolean unknown = status == 1;
            int lv = unknown || status == 5 ? 100 : level;
            ring.setStrokeWidth(stroke);
            ring.setColor(0x66ffffff);
            c.drawArc(box, 270, 360, false, ring);
            ring.setColor(unknown ? 0x66ffffff : (level <= 15 ? 0xffff3300 : 0xffffffff));
            c.drawArc(box, 270 + offset, 3.6f * lv, false, ring);
            boolean indicate = status == 2 || (plugged && status == 5);
            if (indicate && !unknown) {
                float bl = (int) (box.left + box.width() / 3.2f);
                float bt = (int) (box.top + box.height() / 4f);
                float br = (int) (box.right - box.width() / 5.2f);
                float bb = (int) (box.bottom - box.height() / 8f);
                bolt.reset();
                bolt.moveTo(bl + BOLT[0] / 442f * (br - bl), bt + BOLT[1] / 703f * (bb - bt));
                for (int i = 2; i < BOLT.length; i += 2) {
                    bolt.lineTo(bl + BOLT[i] / 442f * (br - bl), bt + BOLT[i + 1] / 703f * (bb - bt));
                }
                bolt.close();
                Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
                bp.setColor(0xb2000000);
                c.drawPath(bolt, bp);
            }
        }

        private String label() {
            return level + "%";
        }

        /** CM measures the ring from the opaque height of the wifi icon so it fits the bar at any density. */
        private int circleSize() {
            if (circle > 0) {
                return circle;
            }
            if (cm11) {
                // CM 11 BatteryMeterView: status_bar_battery_height 16dp, circle adds STROKE_WITH / 3
                circle = (int) (16 * d + 6.5f / 3f);
                return circle;
            }
            int n = 0;
            try {
                Context c = getContext();
                int id = c.getResources().getIdentifier("jb_stat_sys_wifi_signal_4_fully", "drawable", c.getPackageName());
                android.graphics.Bitmap bm = android.graphics.BitmapFactory.decodeResource(c.getResources(), id);
                int x = bm.getWidth() / 2;
                for (int y = 0; y < bm.getHeight(); y++) {
                    if (android.graphics.Color.alpha(bm.getPixel(x, y)) > 5) {
                        n++;
                    }
                }
            } catch (Throwable t) {
                n = 0;
            }
            circle = n > 0 ? n : (int) (17 * d);
            return circle;
        }

        @Override
        protected void onMeasure(int w, int h) {
            if ("percent".equals(style)) {
                setMeasuredDimension((int) (text.measureText("100%") + 4 * d), (int) (16 * d));
            } else {
                setMeasuredDimension(circleSize() + (int) (4 * d), circleSize());
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            if ("percent".equals(style)) {
                text.setColor(level < 15 && status != 2 ? 0xffff4444 : 0xffffffff);
                c.drawText(label(), getWidth() / 2f, getHeight() / 2f - (text.descent() + text.ascent()) / 2f, text);
                return;
            }
            if (cm11) {
                drawCm11(c);
                return;
            }
            int size = circleSize();
            float stroke = size / 6.5f;
            float left = 4 * d;
            box.set(left + stroke / 2f, stroke / 2f, size - stroke / 2f + left, size - stroke / 2f);
            boolean unknown = status == 1;
            int lv = unknown || status == 5 ? 100 : level;
            int color = unknown ? 0xffaaaaaa : (lv < 15 ? 0xffff4444 : 0xff0099cc);
            ring.setColor(0xffaaaaaa);
            ring.setStrokeWidth(stroke / 3.5f);
            c.drawArc(box, 270, 360, false, ring);
            ring.setColor(color);
            ring.setStrokeWidth(stroke);
            c.drawArc(box, 270 + (status == 2 ? offset : 0), 3.6f * lv, false, ring);
        }
    }
}
