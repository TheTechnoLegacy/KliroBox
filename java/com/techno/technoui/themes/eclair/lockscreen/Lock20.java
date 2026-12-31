package com.techno.technoui.themes.eclair.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.Date;

/** Android 2.0/2.1 (Eclair) lock screen: LockScreen.java + keyguard_screen_rotary_unlock.xml with the RotarySelector. */
public final class Lock20 extends FrameLayout implements Rotary20.OnDialTriggerListener {
    private final Context c;
    private final LockScreen ls;
    private final float d;
    private TextView carrier, time, date, status1, status2, screenLocked;
    private Rotary20 rotary;
    private boolean silent;
    private final AudioManager am;
    private Runnable pending1, pending2;

    private final BroadcastReceiver tick = new BroadcastReceiver() {
        public void onReceive(Context ctx, Intent i) {
            refresh();
        }
    };

    public Lock20(Context ctx, LockScreen l) {
        super(ctx);
        c = ctx;
        ls = l;
        d = Rotary20.design(ctx);
        am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
        silent = am.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
        build();
        setFocusable(true);
        setFocusableInTouchMode(true);
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            try {
                View.class.getMethod("setDefaultFocusHighlightEnabled", boolean.class).invoke(this, false);
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    private int dp(float v) {
        return Math.round(v * d);
    }

    private int rid(String n) {
        return c.getResources().getIdentifier(n, "drawable", c.getPackageName());
    }

    private TextView tv(float sp, int color) {
        TextView t = new TextView(c);
        t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, sp * d);
        t.setTextColor(color);
        return t;
    }

    private RelativeLayout.LayoutParams lp(int w, int h) {
        return new RelativeLayout.LayoutParams(w, h);
    }

    private void build() {
        RelativeLayout r = new RelativeLayout(c);
        r.setBackgroundColor(0x70000000);
        final int sec = 0xffbebebe; // textColorSecondary (dark)

        carrier = tv(18, sec);
        carrier.setId(1);
        RelativeLayout.LayoutParams p = lp(-2, -2);
        p.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = dp(20);
        r.addView(carrier, p);

        time = tv(55, 0xffffffff);
        time.setId(2);
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 1);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = dp(25);
        r.addView(time, p);

        date = tv(18, 0xffffffff);
        date.setId(3);
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 2);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = -dp(12);
        r.addView(date, p);

        View div = new View(c);
        div.setId(4);
        div.setBackgroundResource(rid("l20_divider_horizontal_dark"));
        p = lp(-1, dp(1));
        p.addRule(RelativeLayout.BELOW, 3);
        p.topMargin = dp(10);
        r.addView(div, p);

        status1 = tv(18, sec);
        status1.setId(5);
        status1.setCompoundDrawablePadding(dp(4));
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 4);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = dp(6);
        r.addView(status1, p);

        status2 = tv(18, sec);
        status2.setId(6);
        status2.setCompoundDrawablePadding(dp(4));
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 5);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = dp(6);
        r.addView(status2, p);

        screenLocked = tv(18, sec);
        screenLocked.setId(7);
        screenLocked.setGravity(Gravity.CENTER);
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 6);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.topMargin = dp(12);
        r.addView(screenLocked, p);

        rotary = new Rotary20(c);
        rotary.setOnDialTriggerListener(this);
        rotary.setLeftHandleResource(rid("l20_ic_jog_dial_unlock"));
        rotary.setRightHandleResource(rid(silent ? "l20_ic_jog_dial_sound_off" : "l20_ic_jog_dial_sound_on"));
        p = lp(-1, -2);
        p.addRule(RelativeLayout.CENTER_HORIZONTAL);
        p.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        p.topMargin = dp(286);
        r.addView(rotary, p);

        addView(r, new FrameLayout.LayoutParams(-1, -1));
    }

    private java.text.DateFormat dateFormat() {
        try {
            SimpleDateFormat f = (SimpleDateFormat) java.text.DateFormat.getDateInstance(java.text.DateFormat.FULL);
            return new SimpleDateFormat(f.toPattern().replace("MMMM", "MMM").replace("EEEE", "EEE"));
        } catch (Throwable t) {
            return java.text.DateFormat.getDateInstance(java.text.DateFormat.MEDIUM);
        }
    }

    void refresh() {
        Date now = new Date();
        time.setText(android.text.format.DateFormat.getTimeFormat(c).format(now));
        date.setText(dateFormat().format(now));
        String car = null;
        try {
            TelephonyManager tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm.getSimState() == TelephonyManager.SIM_STATE_ABSENT) {
                car = "No SIM card.";
            } else {
                car = tm.getNetworkOperatorName();
                if (TextUtils.isEmpty(car)) {
                    car = "Emergency calls only";
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        carrier.setText(car);
        // status lines: charging (or low battery) and next alarm
        String charging = null;
        try {
            Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                int lvl = b.getIntExtra("level", 0) * 100 / Math.max(1, b.getIntExtra("scale", 100));
                if (b.getIntExtra("plugged", 0) != 0) {
                    charging = lvl >= 100 ? "Charged." : "Charging (" + lvl + "%)";
                } else if (lvl <= 20) {
                    charging = "Connect your charger.";
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        String alarm = null;
        try {
            if (android.os.Build.VERSION.SDK_INT >= 21) {
                android.app.AlarmManager a = (android.app.AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
                android.app.AlarmManager.AlarmClockInfo i = a.getNextAlarmClock();
                if (i != null) {
                    alarm = android.text.format.DateFormat.format(android.text.format.DateFormat.is24HourFormat(c) ? "E kk:mm" : "E h:mm aa", i.getTriggerTime()).toString();
                }
            } else {
                alarm = android.provider.Settings.System.getString(c.getContentResolver(), "next_alarm_formatted");
            }
        } catch (Throwable t) {
            // ignore
        }
        if (alarm != null && alarm.length() == 0) {
            alarm = null;
        }
        android.graphics.drawable.Drawable ci = charging == null ? null : c.getResources().getDrawable(rid("l20_ic_lock_idle_charging"));
        android.graphics.drawable.Drawable ai = alarm == null ? null : c.getResources().getDrawable(rid("l20_ic_lock_idle_alarm"));
        if (charging == null && alarm == null) {
            status1.setVisibility(View.INVISIBLE);
            status2.setVisibility(View.INVISIBLE);
        } else if (charging != null && alarm == null) {
            status1.setVisibility(View.VISIBLE);
            status2.setVisibility(View.INVISIBLE);
            status1.setText(charging);
            status1.setCompoundDrawablesWithIntrinsicBounds(ci, null, null, null);
        } else if (alarm != null && charging == null) {
            status1.setVisibility(View.VISIBLE);
            status2.setVisibility(View.INVISIBLE);
            status1.setText(alarm);
            status1.setCompoundDrawablesWithIntrinsicBounds(ai, null, null, null);
        } else {
            status1.setVisibility(View.VISIBLE);
            status2.setVisibility(View.VISIBLE);
            status1.setText(charging);
            status1.setCompoundDrawablesWithIntrinsicBounds(ci, null, null, null);
            status2.setText(alarm);
            status2.setCompoundDrawablesWithIntrinsicBounds(ai, null, null, null);
        }
    }

    public void onDialTrigger(View v, int whichHandle) {
        if (whichHandle == Rotary20.OnDialTriggerListener.LEFT_HANDLE) {
            ls.unlockHide();
        } else if (whichHandle == Rotary20.OnDialTriggerListener.RIGHT_HANDLE) {
            silent = !silent;
            try {
                am.setRingerMode(silent ? AudioManager.RINGER_MODE_SILENT : AudioManager.RINGER_MODE_NORMAL);
            } catch (Throwable t) {
                // Do Not Disturb access missing
            }
            rotary.setRightHandleResource(rid(silent ? "l20_ic_jog_dial_sound_off" : "l20_ic_jog_dial_sound_on"));
            toast(silent ? "Sound is OFF" : "Sound is ON", rid(silent ? "l20_ic_lock_ringer_off" : "l20_ic_lock_ringer_on"));
        }
    }

    public void onGrabbedStateChange(View v, int grabbedState) {
    }

    /** LockScreen.toastMessage: shows the message in the "screen locked" line for 3.5s */
    private void toast(final String text, final int icon) {
        final TextView t = screenLocked;
        if (pending1 != null) {
            t.removeCallbacks(pending1);
        }
        if (pending2 != null) {
            t.removeCallbacks(pending2);
        }
        t.setText(text);
        t.setCompoundDrawablesWithIntrinsicBounds(icon, 0, 0, 0);
        t.setCompoundDrawablePadding(4);
        pending2 = new Runnable() {
            public void run() {
                t.setText("");
                t.setCompoundDrawablesWithIntrinsicBounds(0, 0, 0, 0);
            }
        };
        t.postDelayed(pending2, 3500);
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
