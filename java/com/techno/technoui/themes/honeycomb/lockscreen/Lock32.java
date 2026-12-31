package com.techno.technoui.themes.honeycomb.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.util.Date;

/**
 * Android 3.2 (Honeycomb) lock screen: LockScreen + StatusView + layout-sw600dp/keyguard_screen_tab_unlock.xml
 * with the WaveView ("energy wave") unlock. The layout is the 800dp-wide tablet portrait one, scaled to this screen.
 */
public final class Lock32 extends FrameLayout implements Wave32.OnTriggerListener {
    private final Context c;
    private final LockScreen ls;
    private TextView timeBg, timeFg, amPm, date, alarm, status1;
    private Wave32 wave;

    private final BroadcastReceiver tick = new BroadcastReceiver() {
        public void onReceive(Context ctx, Intent i) {
            refresh();
        }
    };

    private static Context scaled(Context base) {
        try {
            android.util.DisplayMetrics m = base.getResources().getDisplayMetrics();
            Configuration cfg = new Configuration(base.getResources().getConfiguration());
            cfg.densityDpi = Math.round(Math.min(m.widthPixels, m.heightPixels) / 800f * 160f);
            return base.createConfigurationContext(cfg);
        } catch (Throwable t) {
            return base;
        }
    }

    public Lock32(Context ctx, LockScreen l) {
        super(ctx);
        ls = l;
        c = scaled(ctx);
        build();
        setFocusable(true);
        setFocusableInTouchMode(true);
        try {
            View.class.getMethod("setDefaultFocusHighlightEnabled", boolean.class).invoke(this, false);
        } catch (Throwable t) {
            // ignore
        }
    }

    private int dp(float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private int rid(String n) {
        return c.getResources().getIdentifier(n, "drawable", c.getPackageName());
    }

    private TextView tv(float sp, int color) {
        TextView t = new TextView(c);
        t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        return t;
    }

    private void build() {
        LinearLayout root = new LinearLayout(c);
        root.setOrientation(LinearLayout.VERTICAL);

        // top: status
        RelativeLayout top = new RelativeLayout(c);
        root.addView(top, new LinearLayout.LayoutParams(-1, 0, 1f));
        LinearLayout st = new LinearLayout(c);
        st.setOrientation(LinearLayout.VERTICAL);
        st.setGravity(Gravity.LEFT);
        RelativeLayout.LayoutParams sp = new RelativeLayout.LayoutParams(-2, -2);
        sp.topMargin = dp(134);
        sp.leftMargin = dp(266);
        top.addView(st, sp);

        // DigitalClock: two overlaid TextViews (multi-tone clock) + AM/PM
        RelativeLayout clock = new RelativeLayout(c);
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-2, -2);
        cp.topMargin = dp(8);
        cp.bottomMargin = dp(8);
        st.addView(clock, cp);
        timeBg = tv(98, 0xb3ffffff);
        timeBg.setId(41);
        timeBg.setSingleLine(true);
        timeBg.setEllipsize(null);
        RelativeLayout.LayoutParams bp = new RelativeLayout.LayoutParams(-2, -2);
        bp.bottomMargin = dp(6);
        clock.addView(timeBg, bp);
        timeFg = tv(98, 0x7affffff);
        timeFg.setSingleLine(true);
        timeFg.setEllipsize(null);
        RelativeLayout.LayoutParams fp = new RelativeLayout.LayoutParams(-2, -2);
        fp.bottomMargin = dp(6);
        fp.addRule(RelativeLayout.ALIGN_LEFT, 41);
        fp.addRule(RelativeLayout.ALIGN_TOP, 41);
        clock.addView(timeFg, fp);
        amPm = tv(30, 0xff9a9a9a);
        amPm.setSingleLine(true);
        amPm.setEllipsize(null);
        RelativeLayout.LayoutParams ap = new RelativeLayout.LayoutParams(-2, -2);
        ap.addRule(RelativeLayout.RIGHT_OF, 41);
        ap.addRule(RelativeLayout.ALIGN_BASELINE, 41);
        ap.leftMargin = dp(8);
        clock.addView(amPm, ap);

        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(-2, -2);
        rp.topMargin = dp(10);
        st.addView(row, rp);
        date = tv(17, 0xffffffff);
        row.addView(date, new LinearLayout.LayoutParams(-2, -2));
        alarm = tv(17, 0xffffffff);
        alarm.setCompoundDrawablesWithIntrinsicBounds(rid("l22_ic_lock_idle_alarm"), 0, 0, 0);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(-2, -2);
        alp.leftMargin = dp(30);
        row.addView(alarm, alp);

        status1 = tv(17, 0xffffffff);
        status1.setCompoundDrawablePadding(dp(4));
        LinearLayout.LayoutParams s1 = new LinearLayout.LayoutParams(-2, -2);
        s1.topMargin = dp(10);
        st.addView(status1, s1);

        // bottom: wave view
        LinearLayout bottom = new LinearLayout(c);
        bottom.setOrientation(LinearLayout.VERTICAL);
        root.addView(bottom, new LinearLayout.LayoutParams(-1, 0, 1f));
        wave = new Wave32(c, null);
        wave.setOnTriggerListener(this);
        LinearLayout.LayoutParams wp = new LinearLayout.LayoutParams(-2, -2);
        wp.gravity = Gravity.CENTER;
        bottom.addView(wave, wp);

        addView(root, new FrameLayout.LayoutParams(-1, -1));
    }

    void refresh() {
        Date now = new Date();
        boolean h24 = android.text.format.DateFormat.is24HourFormat(c);
        CharSequence t = android.text.format.DateFormat.format(h24 ? "k:mm" : "h:mm", now);
        timeBg.setText(t);
        timeFg.setText(t);
        amPm.setText(h24 ? "" : android.text.format.DateFormat.format("aa", now).toString().toUpperCase());
        String pat = "EEEE, MMMM d";
        try {
            pat = android.text.format.DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(), "EEEEMMMMd");
        } catch (Throwable x) {
            // keep default
        }
        date.setText(android.text.format.DateFormat.format(pat, now));
        String next = null;
        try {
            if (android.os.Build.VERSION.SDK_INT >= 21) {
                android.app.AlarmManager a = (android.app.AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
                android.app.AlarmManager.AlarmClockInfo i = a.getNextAlarmClock();
                if (i != null) {
                    next = android.text.format.DateFormat.format(h24 ? "E kk:mm" : "E h:mm aa", i.getTriggerTime()).toString();
                }
            } else {
                next = Settings.System.getString(c.getContentResolver(), "next_alarm_formatted");
            }
        } catch (Throwable x) {
            // ignore
        }
        if (TextUtils.isEmpty(next)) {
            alarm.setVisibility(View.INVISIBLE);
        } else {
            alarm.setText(next);
            alarm.setVisibility(View.VISIBLE);
        }
        try {
            Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                int lvl = b.getIntExtra("level", 0) * 100 / Math.max(1, b.getIntExtra("scale", 100));
                if (b.getIntExtra("plugged", 0) != 0) {
                    status1.setText(lvl >= 100 ? "Charged." : "Charging (" + lvl + "%)");
                    status1.setCompoundDrawablesWithIntrinsicBounds(rid("l22_ic_lock_idle_charging"), 0, 0, 0);
                    status1.setVisibility(View.VISIBLE);
                } else if (lvl <= 20) {
                    status1.setText("Connect your charger.");
                    status1.setCompoundDrawablesWithIntrinsicBounds(rid("l1x_ic_lock_idle_low_battery"), 0, 0, 0);
                    status1.setVisibility(View.VISIBLE);
                } else {
                    status1.setVisibility(View.INVISIBLE);
                }
            }
        } catch (Throwable x) {
            // ignore
        }
    }

    public void onTrigger(View v, int whichHandle) {
        if (whichHandle == Wave32.OnTriggerListener.CENTER_HANDLE) {
            ls.unlockHide();
        }
    }

    public void onGrabbedStateChange(View v, int grabbedState) {
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent ev) {
        if (keyCode == KeyEvent.KEYCODE_MENU) {
            ls.unlockHide();
            return true;
        }
        return super.onKeyDown(keyCode, ev);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_TIME_TICK);
        f.addAction(Intent.ACTION_TIME_CHANGED);
        f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        f.addAction(Intent.ACTION_BATTERY_CHANGED);
        c.registerReceiver(tick, f);
        refresh();
        requestFocus();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            c.unregisterReceiver(tick);
        } catch (Throwable t) {
            // ignore
        }
    }
}
