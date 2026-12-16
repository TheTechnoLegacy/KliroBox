package com.techno.technoui.kg43;

import android.accessibilityservice.AccessibilityService;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.techno.technoui.ics.IcsSettings;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/**
 * Android 4.2 - 4.3 lock screen (KeyguardHostView / KeyguardStatusView / KeyguardSelectorView),
 * shown as an accessibility overlay over the system lock screen.
 */
public final class LockScreen {
    static LockScreen inst;

    final AccessibilityService svc;
    final WindowManager wm;
    final Handler h = new Handler(Looper.getMainLooper());
    Root root;
    boolean attached;
    boolean testMode;

    public static void start(AccessibilityService s) {
        stop();
        inst = new LockScreen(s);
        inst.register();
    }

    public static void stop() {
        if (inst != null) {
            inst.unregister();
            inst.hide();
            inst = null;
        }
    }

    /** "Test the lock screen" in settings. Returns false when the accessibility service is not running. */
    public static boolean test() {
        if (inst == null) {
            return false;
        }
        inst.testMode = true;
        inst.show();
        return true;
    }

    LockScreen(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
    }

    final BroadcastReceiver rcv = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            String a = i.getAction();
            if (Intent.ACTION_SCREEN_ON.equals(a)) {
                if (enabled() && locked()) {
                    testMode = false;
                    show();
                }
            } else if (Intent.ACTION_SCREEN_OFF.equals(a)) {
                if (!testMode) {
                    hide();
                }
            } else if (Intent.ACTION_USER_PRESENT.equals(a)) {
                hide();
            }
        }
    };

    void register() {
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_SCREEN_OFF);
        f.addAction(Intent.ACTION_USER_PRESENT);
        svc.registerReceiver(rcv, f);
    }

    void unregister() {
        try {
            svc.unregisterReceiver(rcv);
        } catch (Throwable t) {
            // ignore
        }
    }

    SharedPreferences prefs() {
        return IcsSettings.prefs(svc);
    }

    boolean enabled() {
        return prefs().getBoolean("use_lock_screen", false);
    }

    boolean locked() {
        try {
            KeyguardManager k = (KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE);
            return Build.VERSION.SDK_INT >= 22 ? k.isKeyguardLocked() : k.inKeyguardRestrictedInputMode();
        } catch (Throwable t) {
            return true;
        }
    }

    int sbHeight() {
        int id = svc.getResources().getIdentifier("status_bar_height", "dimen", "android");
        return id > 0 ? svc.getResources().getDimensionPixelSize(id) : (int) (25 * svc.getResources().getDisplayMetrics().density);
    }

    void show() {
        if (attached) {
            return;
        }
        root = new Root(svc, this);
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                -1, -1, 2032,
                0x00080000 | 0x00000100 | 0x00000008 | 0x01000000, // show when locked, layout in screen, not focusable, hw accel
                -3);
        lp.gravity = Gravity.TOP | Gravity.LEFT;
        lp.y = sbHeight();
        android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
        wm.getDefaultDisplay().getMetrics(dm);
        lp.height = dm.heightPixels - lp.y;
        try {
            wm.addView(root, lp);
            attached = true;
            final WindowManager.LayoutParams flp = lp;
            final int want = lp.y;
            final View rv = root;
            h.post(new Runnable() {
                @Override
                public void run() {
                    // overlay windows may be inset below the status bar on top of lp.y: correct it
                    try {
                        int[] loc = new int[2];
                        rv.getLocationOnScreen(loc);
                        if (rv.getParent() != null && loc[1] != want) {
                            flp.y += want - loc[1];
                            flp.height = rv.getResources().getDisplayMetrics().heightPixels - want;
                            wm.updateViewLayout(rv, flp);
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            });
        } catch (Throwable t) {
            root = null;
        }
    }

    void hide() {
        if (attached && root != null) {
            try {
                wm.removeView(root);
            } catch (Throwable t) {
                // ignore
            }
        }
        attached = false;
        root = null;
        testMode = false;
    }

    void launch(Intent i) {
        try {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            svc.startActivity(i);
        } catch (Throwable t) {
            // ignore
        }
    }

    /** keyguard_host_view: status area at the top, glow pad at the bottom. */
    static final class Root extends FrameLayout {
        final LockScreen ls;
        final Context c;
        final float d;
        TextView time;
        TextView date;
        TextView alarm;
        GlowPadView glow;
        Drawable wall;
        int offY;
        final BroadcastReceiver tick = new BroadcastReceiver() {
            @Override
            public void onReceive(Context cx, Intent in) {
                refresh();
            }
        };

        Root(Context ctx, LockScreen l) {
            super(ctx);
            c = ctx;
            ls = l;
            d = ctx.getResources().getDisplayMetrics().density;
            offY = l.sbHeight();
            setWillNotDraw(false);
            loadWallpaper();
            build();
        }

        void loadWallpaper() {
            if (!ls.prefs().getBoolean("lock_screen_wallpaper", true)) {
                return;
            }
            try {
                wall = android.app.WallpaperManager.getInstance(c).getDrawable();
            } catch (Throwable t) {
                wall = null;
            }
        }

        @Override
        protected void onDraw(Canvas cv) {
            if (wall != null) {
                // center-crop the wallpaper over the whole screen; this window starts below the status bar
                int sw = getWidth();
                int sh = getHeight() + offY;
                int iw = Math.max(1, wall.getIntrinsicWidth());
                int ih = Math.max(1, wall.getIntrinsicHeight());
                float sc = Math.max(sw / (float) iw, sh / (float) ih);
                int dw = Math.round(iw * sc);
                int dh = Math.round(ih * sc);
                int l = (sw - dw) / 2;
                int t = (sh - dh) / 2 - offY;
                wall.setBounds(l, t, l + dw, t + dh);
                wall.draw(cv);
            } else {
                cv.drawColor(Color.BLACK);
            }
        }

        int dp(float v) {
            return Math.round(v * d);
        }

        void build() {
            // keyguard_status_view / keyguard_status_area (portrait)
            LinearLayout status = new LinearLayout(c);
            status.setOrientation(LinearLayout.VERTICAL);
            FrameLayout.LayoutParams sp = new FrameLayout.LayoutParams(-1, -2, Gravity.TOP);
            addView(status, sp);

            // Android 4.2 lock screen clock widget: centered, bold hour + light minutes, bold date, status line
            status.setGravity(Gravity.CENTER_HORIZONTAL);
            time = new TextView(c);
            time.setSingleLine(true);
            time.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 80f);
            time.setTextColor(Color.WHITE);
            time.setIncludeFontPadding(false);
            time.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(-2, -2);
            tp.gravity = Gravity.CENTER_HORIZONTAL;
            tp.topMargin = dp(8);
            status.addView(time, tp);

            date = new TextView(c);
            date.setSingleLine(true);
            date.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 16f);
            date.setTextColor(0xffffffff);
            date.setTypeface(Typeface.SANS_SERIF, Typeface.BOLD);
            date.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams dp1 = new LinearLayout.LayoutParams(-2, -2);
            dp1.gravity = Gravity.CENTER_HORIZONTAL;
            status.addView(date, dp1);

            alarm = new TextView(c);
            alarm.setSingleLine(true);
            alarm.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13f);
            alarm.setTextColor(0xffffffff);
            alarm.setCompoundDrawablePadding(dp(4));
            int ai = c.getResources().getIdentifier("kgv_ic_lock_idle_alarm", "drawable", c.getPackageName());
            if (ai != 0) {
                alarm.setCompoundDrawablesWithIntrinsicBounds(ai, 0, 0, 0);
            }
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(-2, -2);
            alp.gravity = Gravity.CENTER_HORIZONTAL;
            alp.topMargin = dp(2);
            status.addView(alarm, alp);

            // keyguard_message_area: "Charging, 98%"
            msg = new TextView(c);
            msg.setSingleLine(true);
            msg.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 14f);
            msg.setTextColor(0xffbebebe);
            msg.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(-2, -2);
            mp.gravity = Gravity.CENTER_HORIZONTAL;
            mp.topMargin = dp(10);
            status.addView(msg, mp);

            // keyguard_glow_pad_container: bottom|center_horizontal, marginBottom -60dp
            glow = new GlowPadView(c);
            if (!ls.prefs().getBoolean("lock_screen_shortcuts", true)) {
                glow.setTargetResources(rid("kgv_targets_unlock_only", "array"));
                glow.setTargetDescriptionsResourceId(rid("kgv_target_descriptions_unlock_only", "array"));
                glow.setDirectionDescriptionsResourceId(rid("kgv_direction_descriptions_unlock_only", "array"));
            }
            FrameLayout.LayoutParams gp = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            gp.bottomMargin = -dp(60);
            addView(glow, gp);
            glow.setOnTriggerListener(new GlowPadView.OnTriggerListener() {
                @Override
                public void onGrabbed(View v, int handle) {
                }

                @Override
                public void onReleased(View v, int handle) {
                }

                @Override
                public void onTrigger(View v, int target) {
                    int res = glow.getResourceIdForTarget(target);
                    if (res == rid("kgv_ic_lockscreen_camera", "drawable")) {
                        ls.launch(new Intent("android.media.action.STILL_IMAGE_CAMERA"));
                    } else if (res == rid("kgv_ic_action_assist_generic", "drawable")) {
                        ls.launch(new Intent(Intent.ACTION_ASSIST));
                    }
                    ls.h.post(new Runnable() {
                        @Override
                        public void run() {
                            ls.hide();
                        }
                    });
                }

                @Override
                public void onGrabbedStateChange(View v, int handle) {
                }

                @Override
                public void onFinishFinalAnimation() {
                }
            });
            buildEca();
            refresh();
        }

        /** keyguard_eca / keyguard_emergency_carrier_area: carrier text (+ emergency call when secure), 48dp at the bottom. */
        void buildEca() {
            LinearLayout eca = new LinearLayout(c);
            eca.setOrientation(LinearLayout.VERTICAL);
            eca.setGravity(Gravity.CENTER);
            carrier = new TextView(c);
            carrier.setSingleLine(true);
            carrier.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13f);
            carrier.setTextColor(0xffbebebe);
            eca.addView(carrier, new LinearLayout.LayoutParams(-2, -2));
            boolean secure = false;
            try {
                secure = ((KeyguardManager) c.getSystemService(Context.KEYGUARD_SERVICE)).isKeyguardSecure();
            } catch (Throwable t) {
                // ignore
            }
            if (secure) {
                TextView em = new TextView(c);
                em.setText("Emergency call");
                em.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13f);
                em.setTextColor(0xffbebebe);
                em.setGravity(Gravity.CENTER_VERTICAL);
                em.setCompoundDrawablePadding(dp(8));
                em.setCompoundDrawablesWithIntrinsicBounds(rid("kgv_lockscreen_emergency_button", "drawable"), 0, 0, 0);
                em.setPadding(dp(8), dp(4), dp(8), dp(4));
                em.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ls.launch(new Intent("com.android.phone.EmergencyDialer.DIAL"));
                        ls.hide();
                    }
                });
                LinearLayout.LayoutParams ep = new LinearLayout.LayoutParams(-2, -2);
                ep.topMargin = -dp(10);
                eca.addView(em, ep);
            }
            addView(eca, new FrameLayout.LayoutParams(-1, dp(48), Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL));
        }

        TextView carrier;
        TextView msg;

        int rid(String n, String t) {
            return c.getResources().getIdentifier(n, t, c.getPackageName());
        }

        Typeface clockFont() {
            try {
                return Typeface.createFromAsset(c.getAssets(), "AndroidClock.ttf");
            } catch (Throwable t) {
                return Typeface.create("sans-serif-thin", Typeface.NORMAL);
            }
        }

        void refresh() {
            Calendar cal = Calendar.getInstance();
            boolean h24 = DateFormat.is24HourFormat(c);
            String hr = DateFormat.format(h24 ? "kk" : "h", cal).toString();
            String mn = DateFormat.format(":mm", cal).toString();
            android.text.SpannableString ss = new android.text.SpannableString(hr + mn);
            ss.setSpan(new android.text.style.TypefaceSpan("sans-serif"), 0, hr.length(), 33);
            ss.setSpan(new android.text.style.StyleSpan(Typeface.BOLD), 0, hr.length(), 33);
            ss.setSpan(new android.text.style.TypefaceSpan("sans-serif-light"), hr.length(), ss.length(), 33);
            time.setText(ss);
            String pat = "EEE, MMMM d";
            try {
                pat = DateFormat.getBestDateTimePattern(Locale.getDefault(), "eeeMMMMd");
            } catch (Throwable t) {
                // keep fallback
            }
            date.setText(new SimpleDateFormat(pat, Locale.getDefault()).format(new Date()).toUpperCase());
            msg.setText(chargeText());
            msg.setVisibility(msg.getText().length() == 0 ? View.GONE : View.VISIBLE);
            carrier.setText(carrierText());
            String next = nextAlarm();
            if (next == null || next.length() == 0) {
                alarm.setVisibility(View.GONE);
            } else {
                alarm.setText(next.toUpperCase());
                alarm.setVisibility(View.VISIBLE);
            }
        }

        String chargeText() {
            try {
                Intent b = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
                if (b == null) {
                    return "";
                }
                int lvl = b.getIntExtra("level", 0) * 100 / Math.max(1, b.getIntExtra("scale", 100));
                int plug = b.getIntExtra("plugged", 0);
                int st = b.getIntExtra("status", 0);
                if (st == 5 || (plug != 0 && lvl >= 100)) {
                    return "Charged";
                }
                if (plug != 0) {
                    return "Charging, " + lvl + "%";
                }
                if (lvl <= 20) {
                    return "Battery low, " + lvl + "%";
                }
            } catch (Throwable t) {
                // ignore
            }
            return "";
        }

        String carrierText() {
            try {
                android.telephony.TelephonyManager tm = (android.telephony.TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
                if (tm.getSimState() == android.telephony.TelephonyManager.SIM_STATE_ABSENT) {
                    return "No SIM card.";
                }
                String n = tm.getNetworkOperatorName();
                return (n == null || n.length() == 0) ? "Emergency calls only" : n;
            } catch (Throwable t) {
                return "";
            }
        }

        String nextAlarm() {
            try {
                if (Build.VERSION.SDK_INT >= 21) {
                    android.app.AlarmManager am = (android.app.AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
                    android.app.AlarmManager.AlarmClockInfo i = am.getNextAlarmClock();
                    if (i == null) {
                        return null;
                    }
                    String f = DateFormat.is24HourFormat(c) ? "E HH:mm" : "E h:mm aa";
                    return DateFormat.format(f, i.getTriggerTime()).toString();
                }
                return Settings.System.getString(c.getContentResolver(), "next_alarm_formatted");
            } catch (Throwable t) {
                return null;
            }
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
            glow.resumeAnimations();
            glow.ping();
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            try {
                c.unregisterReceiver(tick);
            } catch (Throwable t) {
                // ignore
            }
            glow.suspendAnimations();
        }
    }
}
