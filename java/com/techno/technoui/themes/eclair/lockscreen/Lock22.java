package com.techno.technoui.themes.eclair.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.media.AudioManager;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.util.Date;

/** Android 2.2 (Froyo) / 2.3 (Gingerbread) lock screen: LockScreen.java + keyguard_screen_tab_unlock.xml with the SlidingTab. */
public final class Lock22 extends FrameLayout implements Slide22.OnTriggerListener {
    private final Context c; // resources scaled so the 320dp-wide design fills this screen
    private final LockScreen ls;
    private final String pre; // asset prefix: l22_ (Froyo) or l23_ (Gingerbread)
    private final boolean gb;
    private final AudioManager am;
    private TextView carrier, emergency, timeDisplay, amPm, date, status1, status2, screenLocked;
    private Slide22 selector;
    private boolean silentMode;
    private Runnable pend1, pend2;

    private final BroadcastReceiver tick = new BroadcastReceiver() {
        public void onReceive(Context ctx, Intent i) {
            refresh();
        }
    };

    private static Context scaled(Context base) {
        try {
            Configuration cfg = new Configuration(base.getResources().getConfiguration());
            cfg.densityDpi = Math.round(Rotary20.design(base) * 160f);
            return base.createConfigurationContext(cfg);
        } catch (Throwable t) {
            return base;
        }
    }

    public Lock22(Context ctx, LockScreen l, boolean gingerbread) {
        super(ctx);
        ls = l;
        gb = gingerbread;
        pre = gb ? "l23_" : "l22_";
        c = scaled(ctx);
        am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
        silentMode = am.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
        build();
        setFocusable(true);
        setFocusableInTouchMode(true);
        try {
            View.class.getMethod("setDefaultFocusHighlightEnabled", boolean.class).invoke(this, false);
        } catch (Throwable t) {
            // ignore
        }
    }

    private float d() {
        return c.getResources().getDisplayMetrics().density;
    }

    private int dp(float v) {
        return Math.round(v * d());
    }

    private int rid(String n) {
        return c.getResources().getIdentifier(n, "drawable", c.getPackageName());
    }

    private TextView tv(float sp) {
        TextView t = new TextView(c);
        t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(0xffffffff);
        return t;
    }

    private RelativeLayout.LayoutParams lp(int w, int h) {
        return new RelativeLayout.LayoutParams(w, h);
    }

    private void build() {
        Slide22.ACTIVE.clear();
        Slide22.ACTIVE.put(rid(pre + "jog_tab_left_unlock"), rid(pre + "jog_tab_left_confirm_green"));
        Slide22.ACTIVE.put(rid(pre + "jog_tab_bar_left_unlock"), rid(pre + "jog_tab_bar_left_end_confirm_green"));
        Slide22.ACTIVE.put(rid(pre + "jog_tab_right_sound_on"), rid(pre + "jog_tab_right_confirm_yellow"));
        Slide22.ACTIVE.put(rid(pre + "jog_tab_bar_right_sound_on"), rid(pre + "jog_tab_bar_right_end_confirm_yellow"));
        Slide22.ACTIVE.put(rid(pre + "jog_tab_right_sound_off"), rid(pre + "jog_tab_right_confirm_gray"));
        Slide22.ACTIVE.put(rid(pre + "jog_tab_bar_right_sound_off"), rid(pre + "jog_tab_bar_right_end_confirm_gray"));

        RelativeLayout r = new RelativeLayout(c);
        r.setBackgroundColor(0x70000000);
        r.setGravity(android.view.Gravity.CENTER_HORIZONTAL);

        carrier = tv(gb ? 18 : 22);
        carrier.setId(1);
        carrier.setSingleLine(true);
        carrier.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        carrier.setGravity(android.view.Gravity.RIGHT | android.view.Gravity.BOTTOM);
        carrier.setSelected(true); // required for Marquee to work
        RelativeLayout.LayoutParams p = lp(-2, -2);
        p.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        p.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
        p.topMargin = dp(10);
        p.rightMargin = dp(8);
        r.addView(carrier, p);

        emergency = tv(14);
        emergency.setId(2);
        emergency.setText("Emergency calls only");
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 1);
        p.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
        p.rightMargin = dp(8);
        r.addView(emergency, p);

        // DigitalClock
        RelativeLayout clock = new RelativeLayout(c);
        clock.setId(3);
        if (!gb) {
            clock.setPadding(0, 0, 0, dp(8));
        }
        timeDisplay = tv(72);
        timeDisplay.setId(31);
        timeDisplay.setSingleLine(true);
        timeDisplay.setEllipsize(null);
        timeDisplay.setShadowLayer(3.0f, 0, 0, 0xC0000000);
        try {
            timeDisplay.setTypeface(android.graphics.Typeface.createFromAsset(c.getAssets(), "Clockopia.ttf"));
        } catch (Throwable t) {
        }
        RelativeLayout.LayoutParams tp = lp(-2, -2);
        tp.bottomMargin = dp(10);
        clock.addView(timeDisplay, tp);
        amPm = tv(22);
        amPm.setSingleLine(true);
        amPm.setEllipsize(null);
        amPm.setShadowLayer(3.0f, 0, 0, 0xC0000000);
        amPm.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        RelativeLayout.LayoutParams ap = lp(-2, -2);
        ap.addRule(RelativeLayout.RIGHT_OF, 31);
        ap.addRule(RelativeLayout.ALIGN_BASELINE, 31);
        ap.leftMargin = dp(8);
        clock.addView(amPm, ap);
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 1);
        p.topMargin = dp(52);
        p.leftMargin = dp(20);
        if (gb) {
            p.bottomMargin = dp(8);
        }
        r.addView(clock, p);

        date = tv(18);
        date.setId(4);
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 3);
        p.leftMargin = dp(24);
        r.addView(date, p);

        status1 = tv(18);
        status1.setId(5);
        status1.setCompoundDrawablePadding(dp(4));
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 4);
        p.topMargin = dp(4);
        p.leftMargin = dp(24);
        r.addView(status1, p);

        status2 = tv(18);
        status2.setId(6);
        status2.setCompoundDrawablePadding(dp(4));
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 5);
        p.topMargin = dp(4);
        p.leftMargin = dp(24);
        r.addView(status2, p);

        screenLocked = tv(18);
        screenLocked.setId(7);
        screenLocked.setCompoundDrawablePadding(dp(4));
        p = lp(-2, -2);
        p.addRule(RelativeLayout.BELOW, 6);
        p.topMargin = dp(12);
        p.leftMargin = dp(24);
        r.addView(screenLocked, p);

        selector = new Slide22(c);
        selector.setHoldAfterTrigger(true, false);
        selector.setLeftHintText("Unlock");
        selector.setLeftTabResources(rid(pre + "ic_jog_dial_unlock"), rid(pre + "jog_tab_target_green"),
                rid(pre + "jog_tab_bar_left_unlock"), rid(pre + "jog_tab_left_unlock"));
        updateRightTab();
        selector.setOnTriggerListener(this);
        p = lp(-1, -2);
        p.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM);
        p.bottomMargin = dp(80);
        r.addView(selector, p);

        addView(r, new FrameLayout.LayoutParams(-1, -1));
    }

    private void updateRightTab() {
        boolean vibe = silentMode && am.getRingerMode() == AudioManager.RINGER_MODE_VIBRATE;
        selector.setRightTabResources(
                rid(pre + (silentMode ? (vibe ? "ic_jog_dial_vibrate_on" : "ic_jog_dial_sound_off") : "ic_jog_dial_sound_on")),
                rid(pre + (silentMode ? "jog_tab_target_yellow" : "jog_tab_target_gray")),
                rid(pre + (silentMode ? "jog_tab_bar_right_sound_on" : "jog_tab_bar_right_sound_off")),
                rid(pre + (silentMode ? "jog_tab_right_sound_on" : "jog_tab_right_sound_off")));
    }

    void refresh() {
        Date now = new Date();
        boolean h24 = android.text.format.DateFormat.is24HourFormat(c);
        timeDisplay.setText(android.text.format.DateFormat.format(h24 ? "k:mm" : "h:mm", now));
        amPm.setText(h24 ? "" : android.text.format.DateFormat.format("aa", now).toString().toUpperCase());
        String pat = "EEEE, MMMM d";
        try {
            pat = android.text.format.DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(), "EEEEMMMMd");
        } catch (Throwable t) {
            // keep default
        }
        date.setText(android.text.format.DateFormat.format(pat, now));
        String car = null;
        boolean emerg = false;
        try {
            TelephonyManager tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            int st = tm.getSimState();
            String plmn = tm.getNetworkOperatorName();
            if (st == TelephonyManager.SIM_STATE_ABSENT) {
                car = TextUtils.isEmpty(plmn) ? "No SIM card." : plmn;
                emerg = true;
            } else if (st == TelephonyManager.SIM_STATE_PIN_REQUIRED) {
                car = "SIM card is locked.";
                emerg = true;
            } else {
                String spn = tm.getSimOperatorName();
                if (TextUtils.isEmpty(plmn)) {
                    car = TextUtils.isEmpty(spn) ? "No service." : spn;
                } else if (!TextUtils.isEmpty(spn) && !spn.equals(plmn)) {
                    car = plmn + "|" + spn;
                } else {
                    car = plmn;
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        carrier.setText(car);
        emergency.setVisibility(emerg ? View.VISIBLE : View.GONE);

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
                    alarm = android.text.format.DateFormat.format(h24 ? "E kk:mm" : "E h:mm aa", i.getTriggerTime()).toString();
                }
            } else {
                alarm = Settings.System.getString(c.getContentResolver(), "next_alarm_formatted");
            }
        } catch (Throwable t) {
            // ignore
        }
        if (alarm != null && alarm.length() == 0) {
            alarm = null;
        }
        android.graphics.drawable.Drawable ci = charging == null ? null : c.getResources().getDrawable(rid(pre + "ic_lock_idle_charging"));
        android.graphics.drawable.Drawable ai = alarm == null ? null : c.getResources().getDrawable(rid(pre + "ic_lock_idle_alarm"));
        if (charging == null && alarm == null) {
            status1.setVisibility(View.INVISIBLE);
            status2.setVisibility(View.INVISIBLE);
        } else if (alarm == null) {
            status1.setVisibility(View.VISIBLE);
            status2.setVisibility(View.INVISIBLE);
            status1.setText(charging);
            status1.setCompoundDrawablesWithIntrinsicBounds(ci, null, null, null);
        } else if (charging == null) {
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

    public void onTrigger(View v, int whichHandle) {
        if (whichHandle == Slide22.OnTriggerListener.LEFT_HANDLE) {
            ls.unlockHide();
        } else if (whichHandle == Slide22.OnTriggerListener.RIGHT_HANDLE) {
            silentMode = !silentMode;
            try {
                if (silentMode) {
                    boolean vibe = Settings.System.getInt(c.getContentResolver(), "vibrate_in_silent", 1) == 1;
                    am.setRingerMode(vibe ? AudioManager.RINGER_MODE_VIBRATE : AudioManager.RINGER_MODE_SILENT);
                } else {
                    am.setRingerMode(AudioManager.RINGER_MODE_NORMAL);
                }
            } catch (Throwable t) {
                // Do Not Disturb access missing
            }
            updateRightTab();
            toast(silentMode ? "Sound is OFF" : "Sound is ON", silentMode ? 0xffffffff : 0xffe69310,
                    rid(pre + (silentMode ? "ic_lock_ringer_off" : "ic_lock_ringer_on")));
        }
    }

    public void onGrabbedStateChange(View v, int grabbedState) {
        if (grabbedState == Slide22.OnTriggerListener.RIGHT_HANDLE) {
            silentMode = am.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
            selector.setRightHintText(silentMode ? "Sound on" : "Sound off");
        }
    }

    /** LockScreen.toastMessage */
    private void toast(final String text, final int color, final int icon) {
        final TextView t = screenLocked;
        if (pend1 != null) {
            t.removeCallbacks(pend1);
            pend1 = null;
        }
        if (pend2 != null) {
            pend2.run();
            t.removeCallbacks(pend2);
            pend2 = null;
        }
        final CharSequence oldText = t.getText();
        final android.content.res.ColorStateList oldColors = t.getTextColors();
        pend1 = new Runnable() {
            public void run() {
                t.setText(text);
                t.setTextColor(color);
                t.setCompoundDrawablesWithIntrinsicBounds(icon, 0, 0, 0);
            }
        };
        t.postDelayed(pend1, 0);
        pend2 = new Runnable() {
            public void run() {
                t.setText(oldText);
                t.setTextColor(oldColors);
                t.setCompoundDrawablesWithIntrinsicBounds(0, 0, 0, 0);
            }
        };
        t.postDelayed(pend2, 3500);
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
