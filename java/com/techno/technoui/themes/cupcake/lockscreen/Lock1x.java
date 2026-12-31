package com.techno.technoui.themes.cupcake.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Typeface;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Date;

/**
 * Android 1.5/1.6 lock screen: LockScreen.java + keyguard_screen_lock.xml of the Cupcake/Donut keyguard
 * (information panel at the bottom, "Press Menu to unlock.").
 */
public final class Lock1x extends FrameLayout {
    private final Context c;
    private final LockScreen ls;
    private final float d;
    private TextView sim1, sim2, time, date, batText, alarmText;
    private ImageView batIcon;
    private boolean v10;
    private View batGroup, batSpacer, alarmGroup, alarmSpacer, lockedGroup, instr;

    private final BroadcastReceiver tick = new BroadcastReceiver() {
        public void onReceive(Context ctx, Intent i) {
            refresh();
        }
    };

    public Lock1x(Context ctx, LockScreen l) {
        super(ctx);
        c = ctx;
        ls = l;
        d = ctx.getResources().getDisplayMetrics().density;
        v10 = "android_10_22".equals(l.prefs().getString("theme", ""))
                && "10".equals(l.prefs().getString("classic_era", "20"));
        build();
        if (v10) {
            setBackgroundColor(0xff000000); // 1.0 keyguard_screen_lock: solid black, no wallpaper
        }
        setFocusable(true);
        setFocusableInTouchMode(true);
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            try {
                View.class.getMethod("setDefaultFocusHighlightEnabled", boolean.class).invoke(this, false);
            } catch (Throwable t) {
                // ignore
            }
        }
        setHapticFeedbackEnabled(false);
        setOnLongClickListener(new OnLongClickListener() {
            public boolean onLongClick(View v) {
                unlock(); // phones without a Menu key: long-press the screen
                return true;
            }
        });
        setLongClickable(true);
    }

    private int dp(float v) {
        return Math.round(v * d);
    }

    private int rid(String n, String t) {
        return c.getResources().getIdentifier(n, t, c.getPackageName());
    }

    private TextView tv(float sp, int grav) {
        TextView t = new TextView(c);
        t.setTextSize(sp);
        t.setTextColor(0xffffffff);
        t.setGravity(grav);
        t.setTypeface(Typeface.DEFAULT);
        return t;
    }

    private View divider(int top, int bottom) {
        View v = new View(c);
        v.setBackgroundResource(rid(v10 ? "e10_divider_horizontal_bright" : "l1x_divider_horizontal_dark", "drawable"));
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, dp(1));
        p.topMargin = dp(top);
        p.bottomMargin = dp(bottom);
        v.setLayoutParams(p);
        return v;
    }

    private LinearLayout iconRow(ImageView icon, TextView text) {
        LinearLayout r = new LinearLayout(c);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(-2, -2);
        ip.rightMargin = dp(6);
        r.addView(icon, ip);
        r.addView(text, new LinearLayout.LayoutParams(-2, -2));
        return r;
    }

    private void build() {
        LinearLayout outer = new LinearLayout(c);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setGravity(Gravity.BOTTOM);
        LinearLayout p = new LinearLayout(c);
        p.setOrientation(LinearLayout.VERTICAL);
        p.setBackgroundResource(rid("l1x_popup_full_dark", "drawable"));
        if (!v10) {
            p.setPadding(0, dp(20), 0, dp(20));
        }
        LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(-1, -2);
        pp.gravity = Gravity.CENTER;
        pp.setMargins(dp(15), 0, dp(15), dp(15));
        outer.addView(p, pp);

        sim1 = tv(34, Gravity.CENTER);
        sim2 = tv(34, Gravity.CENTER);
        p.addView(sim1, new LinearLayout.LayoutParams(-1, -2));
        p.addView(sim2, new LinearLayout.LayoutParams(-1, -2));
        p.addView(divider(8, 0));

        time = tv(34, Gravity.CENTER);
        date = tv(18, Gravity.CENTER);
        p.addView(time, new LinearLayout.LayoutParams(-1, -2));
        p.addView(date, new LinearLayout.LayoutParams(-1, -2));
        p.addView(divider(0, 8));

        batIcon = new ImageView(c);
        batText = tv(18, Gravity.CENTER);
        batGroup = iconRow(batIcon, batText);
        p.addView(batGroup, new LinearLayout.LayoutParams(-1, -2));
        batSpacer = divider(8, 8);
        p.addView(batSpacer);

        ImageView ai = new ImageView(c);
        ai.setImageResource(rid("l1x_ic_lock_idle_alarm", "drawable"));
        alarmText = tv(18, Gravity.CENTER);
        alarmGroup = iconRow(ai, alarmText);
        p.addView(alarmGroup, new LinearLayout.LayoutParams(-1, -2));
        alarmSpacer = divider(8, 8);
        p.addView(alarmSpacer);

        ImageView li = new ImageView(c);
        li.setImageResource(rid("l1x_ic_lock_idle_lock", "drawable"));
        TextView lt = tv(18, Gravity.CENTER);
        lt.setText("Screen locked.");
        lockedGroup = iconRow(li, lt);
        p.addView(lockedGroup, new LinearLayout.LayoutParams(-1, -2));

        TextView in = tv(14, Gravity.CENTER);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(-1, -2);
        ilp.bottomMargin = dp(5);
        boolean secure = false;
        try {
            secure = ((KeyguardManager) c.getSystemService(Context.KEYGUARD_SERVICE)).isKeyguardSecure();
        } catch (Throwable t) {
            // ignore
        }
        in.setText(secure ? "Press Menu to unlock or place emergency call." : "Press Menu to unlock.");
        instr = in;
        p.addView(in, ilp);

        addView(outer, new FrameLayout.LayoutParams(-1, -1));
    }

    void refresh() {
        Date now = new Date();
        time.setText(DateFormat.getTimeFormat(c).format(now));
        date.setText(DateFormat.getDateFormat(c).format(now));
        // carrier headers (headerSimOk1 = plmn, headerSimOk2 = spn)
        CharSequence plmn = null, spn = null;
        try {
            TelephonyManager tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm.getSimState() == TelephonyManager.SIM_STATE_ABSENT) {
                plmn = "No SIM card.";
            } else {
                plmn = tm.getNetworkOperatorName();
                spn = tm.getSimOperatorName();
                if (spn != null && spn.equals(plmn)) {
                    spn = null;
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        sim1.setText(plmn);
        sim1.setVisibility(TextUtils.isEmpty(plmn) ? View.GONE : View.VISIBLE);
        sim2.setText(spn);
        sim2.setVisibility(TextUtils.isEmpty(spn) ? View.GONE : View.VISIBLE);
        // battery info: shown when plugged in, or low (<= 20%)
        boolean show = false;
        try {
            Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                int lvl = b.getIntExtra("level", 0) * 100 / Math.max(1, b.getIntExtra("scale", 100));
                boolean plugged = b.getIntExtra("plugged", 0) != 0;
                if (plugged) {
                    show = true;
                    batIcon.setImageResource(rid("l1x_ic_lock_idle_charging", "drawable"));
                    batText.setText(lvl >= 100 ? "Charged." : "Charging (" + lvl + "%)");
                } else if (lvl <= 20) {
                    show = true;
                    batIcon.setImageResource(rid("l1x_ic_lock_idle_low_battery", "drawable"));
                    batText.setText("Connect your charger.");
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        int bv = show ? View.VISIBLE : View.GONE;
        batGroup.setVisibility(bv);
        batSpacer.setVisibility(bv);
        String next = null;
        try {
            if (android.os.Build.VERSION.SDK_INT >= 21) {
                android.app.AlarmManager am = (android.app.AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
                android.app.AlarmManager.AlarmClockInfo i = am.getNextAlarmClock();
                if (i != null) {
                    next = DateFormat.format(DateFormat.is24HourFormat(c) ? "E kk:mm" : "E h:mm aa", i.getTriggerTime()).toString();
                }
            } else {
                next = android.provider.Settings.System.getString(c.getContentResolver(), "next_alarm_formatted");
            }
        } catch (Throwable t) {
            // ignore
        }
        boolean av = next != null && next.length() > 0;
        alarmText.setText(next);
        alarmGroup.setVisibility(av ? View.VISIBLE : View.GONE);
        alarmSpacer.setVisibility(av ? View.VISIBLE : View.GONE);
    }

    void unlock() {
        ls.unlockHide();
    }

    @Override
    public boolean onKeyDown(int keyCode, android.view.KeyEvent ev) {
        if (keyCode == android.view.KeyEvent.KEYCODE_MENU) {
            unlock();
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
