package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardPatternView;
import com.techno.technoui.themes.jellybean.lockscreen.LockPatternView42;
import com.techno.technoui.themes.keylimepie.lockscreen.K44;
import com.techno.technoui.themes.lollipop.lockscreen.LockPatternView51;

import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.CountDownTimer;
import android.telephony.TelephonyManager;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextClock;
import android.widget.TextView;
import java.util.List;

/**
 * The pattern screen of every lock screen style, laid out like the real thing of that era:
 *  1.x / 2.0-2.3 / 3.2: keyguard_screen_unlock_portrait (2.3.6 / 3.2.4) with that era's bitmap dots,
 *  4.0 / 4.1: keyguard_screen_unlock_portrait (4.0.4) with the holo dots,
 *  4.2-4.3 / 4.4: KeyguardPatternView (status view, message area, bouncer frame, emergency/carrier area),
 *  5.1: KeyguardPatternView with the material LockPatternView (dots drawn with paint) in the bouncer.
 * Failed attempts: 5 wrong -> 30 s lockout (KeyguardPatternView / PatternUnlockScreen).
 */
public final class PatternGate extends FrameLayout {
    public interface Result {
        void onUnlocked();
        void onCancelled();
    }

    private static final int FAILED_ATTEMPTS_BEFORE_TIMEOUT = 5;
    private static final long TIMEOUT_MS = 30000;
    private static final long PATTERN_CLEAR_TIMEOUT_MS = 2000;

    private static int failed;
    private static long lockoutUntil;

    private final Result result;
    private final String style;
    private final float d;
    private LockPatternView42 pv42;
    private LockPatternView51 pv51;
    private TextView message;
    private CountDownTimer timer;

    private final Runnable clear = new Runnable() {
        public void run() {
            if (pv42 != null) {
                pv42.clearPattern();
            }
            if (pv51 != null) {
                pv51.clearPattern();
            }
        }
    };

    PatternGate(Context c, String style, Result r) {
        super(c);
        this.style = style == null ? "android_42" : style;
        result = r;
        d = c.getResources().getDisplayMetrics().density;
        setClickable(true);
        boolean ok = false;
        try {
            if ("android_42".equals(this.style) || "android_44".equals(this.style)) {
                buildKeyguard(c, "android_44".equals(this.style));
                ok = true;
            }
        } catch (Throwable t) {
            removeAllViews();
            pv42 = null;
        }
        if (!ok) {
            if ("android_51".equals(this.style)) {
                build51(c);
            } else if ("android_40".equals(this.style) || "android_41".equals(this.style)) {
                build40(c);
            } else {
                build2x(c, "android_32".equals(this.style));
            }
        }
    }

    // ---- helpers
    private int dp(float v) {
        return Math.round(v * d);
    }

    private TextView tv(Context c, float sp, int color) {
        TextView t = new TextView(c);
        t.setTextSize(sp);
        t.setTextColor(color);
        return t;
    }

    private String carrier(Context c) {
        try {
            String n = ((TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE)).getNetworkOperatorName();
            return n == null ? "" : n;
        } catch (Throwable t) {
            return "";
        }
    }

    private Button emergency(Context c, int color) {
        Button b = new Button(c);
        b.setBackgroundColor(0);
        b.setText("Emergency call");
        b.setTextColor(color);
        b.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    Intent i = new Intent(Intent.ACTION_DIAL, Uri.parse("tel:112"));
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    getContext().startActivity(i);
                } catch (Throwable t) {
                    // ignore
                }
            }
        });
        return b;
    }

    private LockPatternView42 pattern42(Context c, String skin) {
        pv42 = new LockPatternView42(c, skin);
        pv42.setOnPatternListener(new LockPatternView42.OnPatternListener() {
            public void onPatternStart() {
                started();
            }
            public void onPatternCleared() {
            }
            public void onPatternCellAdded(List<LockPatternView42.Cell> p) {
            }
            public void onPatternDetected(List<LockPatternView42.Cell> p) {
                detected(PatternStore.idx(p));
            }
        });
        pv42.setTactileFeedbackEnabled(true);
        return pv42;
    }

    private LockPatternView51 pattern51(Context c) {
        pv51 = new LockPatternView51(c);
        pv51.setOnPatternListener(new LockPatternView51.OnPatternListener() {
            public void onPatternStart() {
                started();
            }
            public void onPatternCleared() {
            }
            public void onPatternCellAdded(List<LockPatternView51.Cell> p) {
            }
            public void onPatternDetected(List<LockPatternView51.Cell> p) {
                detected(PatternStore.idx51(p));
            }
        });
        pv51.setTactileFeedbackEnabled(true);
        return pv51;
    }

    // ---- 1.x - 3.2: keyguard_screen_unlock_portrait (2.3.6 / 3.2.4)
    private void build2x(Context c, boolean is32) {
        setBackgroundColor(is32 ? 0 : 0x70000000);
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        RelativeLayout top = new RelativeLayout(c);
        TextView carrier = tv(c, 18, 0xffffffff);
        carrier.setId(1);
        carrier.setSingleLine(true);
        carrier.setGravity(Gravity.RIGHT | Gravity.BOTTOM);
        carrier.setText(carrier(c));
        RelativeLayout.LayoutParams cp = new RelativeLayout.LayoutParams(-2, -2);
        cp.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        cp.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
        cp.topMargin = dp(6);
        cp.rightMargin = dp(8);
        top.addView(carrier, cp);
        FrameLayout clock = new FrameLayout(c);
        clock.setId(2);
        String fmt = android.text.format.DateFormat.is24HourFormat(c) ? "kk:mm" : "h:mm";
        if (is32) {
            Typeface bg = font(c, "fonts/l40_AndroidClock.ttf");
            Typeface fg = font(c, "fonts/l40_AndroidClock_Highlight.ttf");
            clock.addView(clockText(c, fmt, 56, 0xb3ffffff, bg));
            clock.addView(clockText(c, fmt, 56, 0x7affffff, fg));
        } else {
            TextView t = clockText(c, fmt, 56, 0xffffffff, null);
            t.setShadowLayer(3f, 0, 0, 0xc0000000);
            clock.addView(t);
        }
        RelativeLayout.LayoutParams tp = new RelativeLayout.LayoutParams(-2, -2);
        tp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
        tp.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        tp.topMargin = dp(15);
        tp.leftMargin = dp(20);
        top.addView(clock, tp);
        TextClock date = new TextClock(c);
        date.setFormat12Hour("EEE, MMM d");
        date.setFormat24Hour("EEE, MMM d");
        date.setTextSize(18);
        date.setTextColor(0xffffffff);
        RelativeLayout.LayoutParams dpm = new RelativeLayout.LayoutParams(-2, -2);
        dpm.addRule(RelativeLayout.BELOW, 2);
        dpm.leftMargin = dp(24);
        top.addView(date, dpm);
        col.addView(top, new LinearLayout.LayoutParams(-1, -2));
        View div = new View(c);
        div.setBackgroundColor(0x33ffffff);
        LinearLayout.LayoutParams dv = new LinearLayout.LayoutParams(-1, Math.max(1, dp(1)));
        dv.topMargin = dp(8);
        dv.bottomMargin = dp(8);
        col.addView(div, dv);
        message = tv(c, 18, 0xffffffff);
        message.setText("Draw pattern to unlock");
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(-2, -2);
        mp.leftMargin = dp(12);
        mp.gravity = Gravity.LEFT;
        col.addView(message, mp);
        LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(-1, 0, 1f);
        pp.topMargin = dp(2);
        col.addView(pattern42(c, is32 ? "ip32" : ("android_1x".equals(style) || "android_20".equals(style) ? "ip21" : "ip23")), pp);
        FrameLayout foot = new FrameLayout(c);
        Button e = emergency(c, 0xffffffff);
        e.setCompoundDrawablePadding(dp(8));
        foot.addView(e, new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER));
        col.addView(foot, new LinearLayout.LayoutParams(-1, -2));
        addView(col, new FrameLayout.LayoutParams(-1, -1));
    }

    private Typeface font(Context c, String path) {
        try {
            return Typeface.createFromAsset(c.getAssets(), path);
        } catch (Throwable t) {
            return null;
        }
    }

    private TextView clockText(Context c, String fmt, float sp, int color, Typeface tf) {
        TextClock t = new TextClock(c);
        t.setFormat12Hour(fmt);
        t.setFormat24Hour(fmt);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        if (tf != null) {
            t.setTypeface(tf);
        }
        return t;
    }

    // ---- 4.0 / 4.1: keyguard_screen_unlock_portrait (4.0.4)
    private void build40(Context c) {
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        FrameLayout clock = new FrameLayout(c);
        String fmt = android.text.format.DateFormat.is24HourFormat(c) ? "kk:mm" : "h:mm";
        clock.addView(clockText(c, fmt, 80, 0xffffffff, font(c, "fonts/l40_AndroidClock.ttf")));
        clock.addView(clockText(c, fmt, 80, 0xffffffff, font(c, "fonts/l40_AndroidClock_Highlight.ttf")));
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-2, -2);
        cp.gravity = Gravity.RIGHT;
        cp.topMargin = dp(22);
        cp.bottomMargin = dp(12);
        cp.rightMargin = dp(42);
        col.addView(clock, cp);
        TextClock date = new TextClock(c);
        date.setFormat12Hour("EEE, MMM d");
        date.setFormat24Hour("EEE, MMM d");
        date.setTextSize(14);
        date.setTextColor(0xffffffff);
        LinearLayout.LayoutParams dp1 = new LinearLayout.LayoutParams(-2, -2);
        dp1.gravity = Gravity.RIGHT;
        dp1.rightMargin = dp(42);
        col.addView(date, dp1);
        message = tv(c, 14, 0xffffffff);
        message.setText("Draw pattern to unlock");
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(-2, -2);
        mp.gravity = Gravity.RIGHT;
        mp.rightMargin = dp(42);
        col.addView(message, mp);
        LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(-1, 0, 1f);
        pp.leftMargin = pp.rightMargin = dp(8);
        pp.bottomMargin = dp(4);
        col.addView(pattern42(c, "ipt"), pp);
        TextView car = tv(c, 14, 0xffffffff);
        car.setText(carrier(c));
        car.setSingleLine(true);
        LinearLayout.LayoutParams carp = new LinearLayout.LayoutParams(-2, -2);
        carp.gravity = Gravity.CENTER_HORIZONTAL;
        col.addView(car, carp);
        LinearLayout bar = new LinearLayout(c);
        bar.setGravity(Gravity.CENTER);
        Button e = emergency(c, 0xffffffff);
        e.setTextSize(14);
        bar.addView(e, new LinearLayout.LayoutParams(0, -2, 1f));
        col.addView(bar, new LinearLayout.LayoutParams(-1, -2));
        addView(col, new FrameLayout.LayoutParams(-1, -1));
    }

    // ---- 4.2 - 4.4: KeyguardPatternView inside the keyguard (status view on top, bouncer frame, eca)
    private void buildKeyguard(Context c, boolean is44) {
        android.view.LayoutInflater inf = android.view.LayoutInflater.from(c);
        int status, msg, eca, bounce;
        if (is44) {
            K44.init(c);
            K.init(c);
            status = K44.layout("keyguard_status_view");
            msg = K44.layout("keyguard_message_area");
            eca = K44.layout("keyguard_emergency_carrier_area");
            bounce = c.getResources().getIdentifier("i44_kg_bouncer_bg_white", "drawable", c.getPackageName());
        } else {
            K.init(c);
            status = K.layout("keyguard_status_view");
            msg = K.layout("keyguard_message_area");
            eca = K.layout("keyguard_emergency_carrier_area");
            bounce = c.getResources().getIdentifier("i42_kg_bouncer_bg_white", "drawable", c.getPackageName());
        }
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.addView(inf.inflate(status, col, false), new LinearLayout.LayoutParams(-1, -2));
        LinearLayout sec = new LinearLayout(c);
        sec.setOrientation(LinearLayout.VERTICAL);
        sec.setGravity(Gravity.CENTER_HORIZONTAL);
        View m = inf.inflate(msg, sec, false);
        message = (TextView) m;
        message.setText("Draw pattern to unlock");
        sec.addView(m, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout frame = new FrameLayout(c);
        if (bounce != 0) {
            frame.setBackgroundResource(bounce);
        }
        LockPatternView42 p = pattern42(c, "ipt");
        FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER_HORIZONTAL);
        fp.leftMargin = fp.rightMargin = dp(8);
        fp.bottomMargin = dp(4);
        frame.addView(p, fp);
        sec.addView(frame, new LinearLayout.LayoutParams(-1, 0, 1f));
        View e = inf.inflate(eca, sec, false);
        sec.addView(e, new LinearLayout.LayoutParams(-1, -2));
        col.addView(sec, new LinearLayout.LayoutParams(-1, 0, 1f));
        addView(col, new FrameLayout.LayoutParams(-1, -1));
    }

    // ---- 5.1: KeyguardPatternView in the bouncer, material pattern view
    private void build51(Context c) {
        setBackgroundColor(0x9e000000); // ScrimController: scrim behind, 0.62
        LinearLayout sec = new LinearLayout(c);
        sec.setOrientation(LinearLayout.VERTICAL);
        sec.setGravity(Gravity.CENTER_HORIZONTAL);
        message = tv(c, 14, 0xb3ffffff);
        message.setGravity(Gravity.CENTER);
        message.setText("Draw your pattern to unlock");
        message.setSingleLine(true);
        sec.addView(message, new LinearLayout.LayoutParams(-1, -2));
        FrameLayout frame = new FrameLayout(c);
        FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER_HORIZONTAL);
        fp.leftMargin = fp.rightMargin = dp(8);
        fp.bottomMargin = dp(4);
        frame.addView(pattern51(c), fp);
        sec.addView(frame, new LinearLayout.LayoutParams(-1, 0, 1f));
        Button e = emergency(c, 0xb3ffffff);
        e.setAllCaps(true);
        e.setTextSize(14);
        sec.addView(e, new LinearLayout.LayoutParams(-2, -2));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-1, (int) (c.getResources().getDisplayMetrics().heightPixels * 0.62f), Gravity.BOTTOM);
        addView(sec, lp);
    }

    // ---- behaviour (KeyguardPatternView / PatternUnlockScreen)
    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        long left = lockoutUntil - System.currentTimeMillis();
        if (left > 0) {
            startLockout(left);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(clear);
        if (timer != null) {
            timer.cancel();
        }
    }

    private void setPatternEnabled(boolean e) {
        if (pv42 != null) {
            pv42.setEnabled(e);
            if (e) {
                pv42.enableInput();
            } else {
                pv42.disableInput();
            }
        }
        if (pv51 != null) {
            pv51.setEnabled(e);
            if (e) {
                pv51.enableInput();
            } else {
                pv51.disableInput();
            }
        }
    }

    private void startLockout(long ms) {
        clear.run();
        setPatternEnabled(false);
        timer = new CountDownTimer(ms, 1000) {
            public void onTick(long left) {
                message.setText("Try again in " + (left / 1000 + 1) + " seconds.");
            }
            public void onFinish() {
                setPatternEnabled(true);
                message.setText("Draw pattern to unlock");
                failed = 0;
            }
        }.start();
    }

    private void started() {
        removeCallbacks(clear);
        message.setText("Draw pattern to unlock");
    }

    private void detected(int[] cells) {
        if (PatternStore.check(getContext(), cells)) {
            failed = 0;
            result.onUnlocked();
            return;
        }
        if (pv42 != null) {
            pv42.setDisplayMode(LockPatternView42.DisplayMode.Wrong);
        }
        if (pv51 != null) {
            pv51.setDisplayMode(LockPatternView51.DisplayMode.Wrong);
        }
        if (cells.length >= PatternStore.MIN_LENGTH) {
            failed++;
        }
        if (failed >= FAILED_ATTEMPTS_BEFORE_TIMEOUT) {
            lockoutUntil = System.currentTimeMillis() + TIMEOUT_MS;
            startLockout(TIMEOUT_MS);
        } else {
            message.setText(style.equals("android_40") || style.equals("android_41") || style.equals("android_32") || style.equals("android_1x")
                    || style.equals("android_20") || style.equals("android_22") || style.equals("android_23")
                    ? "Sorry, try again" : "Wrong Pattern");
            postDelayed(clear, PATTERN_CLEAR_TIMEOUT_MS);
        }
    }

    void cancel() {
        result.onCancelled();
    }
}
