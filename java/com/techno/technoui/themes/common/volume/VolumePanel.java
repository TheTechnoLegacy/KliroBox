package com.techno.technoui.themes.common.volume;
import com.techno.technoui.themes.common.systembar.SysBar;

import android.accessibilityservice.AccessibilityService;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.media.Ringtone;
import android.media.RingtoneManager;
import android.media.ToneGenerator;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import com.techno.technoui.themes.gingerbread.volume.GbVolume;
import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.util.ArrayList;

/** Android 4.x style volume panel (with optional beep, custom sound and the CM-style "more" button). */
public class VolumePanel {
    static Handler chordH;
    static Runnable chordR;
    static boolean dnDown;
    static boolean upDown;
    static VolumePanel inst;

    static final int[] EXTRA = {2, 0, 3, 5, 4};

    final AudioManager am;
    final WindowManager wm;
    final AccessibilityService svc;
    final Handler h;
    final float d;
    boolean attached;
    boolean expanded;
    int stream;
    FrameLayout root;
    LinearLayout extra;
    ImageView moreBtn;
    ImageView secIcon;
    View secDiv;
    LinearLayout mainRow;
    TextView supView;
    int forced = -1;
    View divV;
    LinearLayout cardV;
    boolean transl;
    Row main;
    final ArrayList<Row> extras = new ArrayList<Row>();
    ToneGenerator tone;
    Ringtone ring;
    int beepStream;

    final Runnable hideR = new Runnable() {
        @Override
        public void run() {
            fadeOut();
        }
    };
    final Runnable remR = new Runnable() {
        @Override
        public void run() {
            remove();
        }
    };
    final Runnable beepR = new Runnable() {
        @Override
        public void run() {
            beep();
        }
    };
    final Runnable stopR = new Runnable() {
        @Override
        public void run() {
            stopBeep();
        }
    };

    public static final class Row {
        int stream;
        ImageView icon;
        VpSeek seek;
    }

    VolumePanel(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService("window");
        am = (AudioManager) s.getSystemService("audio");
        h = new Handler(Looper.getMainLooper());
        d = s.getResources().getDisplayMetrics().density;
    }

    SharedPreferences prefs() {
        return IcsSettings.prefs(svc);
    }

    static void chord(AccessibilityService s, KeyEvent e) {
        int k = e.getKeyCode();
        boolean down = e.getAction() == 0;
        if (k == 24) {
            upDown = down;
        } else if (k == 25) {
            dnDown = down;
        } else {
            return;
        }
        if (upDown && dnDown) {
            if (chordR == null) {
                if (chordH == null) {
                    chordH = new Handler(Looper.getMainLooper());
                }
                final AccessibilityService sv = s;
                chordR = new Runnable() {
                    @Override
                    public void run() {
                        chordR = null;
                        try {
                            sv.performGlobalAction(13);
                        } catch (Throwable t) {
                            // ignore
                        }
                    }
                };
                chordH.postDelayed(chordR, 3000L);
            }
        } else if (chordR != null) {
            chordH.removeCallbacks(chordR);
            chordR = null;
        }
    }

    static boolean onKey(AccessibilityService s, KeyEvent e) {
        int code = e.getKeyCode();
        if (code != KeyEvent.KEYCODE_VOLUME_UP && code != KeyEvent.KEYCODE_VOLUME_DOWN) {
            return false; // keyboards and other keys go on to the app
        }
        SharedPreferences p = IcsSettings.prefs(s);
        if (!p.getBoolean("use_volume_panel", false)) {
            return false;
        }
        chord(s, e);
        String th = p.getString("theme", "android_40");
        if ("android_23".equals(th)) {
            return GbVolume.onKey(s, e, false);
        }
        if ("android_10_22".equals(th)) {
            return GbVolume.onKey(s, e, true);
        }
        if ("android_40".equals(th) || SysBar.jb(th) || "android_44".equals(th) || "android_51".equals(th)) {
            if (e.getAction() == 0) {
                VolumePanel v = inst;
                if (v == null || v.svc != s) {
                    v = new VolumePanel(s);
                    inst = v;
                }
                v.adjust(e.getKeyCode() == 24 ? 1 : -1);
            }
            return true;
        }
        return false;
    }

    int activeStream() {
        if (forced >= 0) {
            return forced;
        }
        int m = am.getMode();
        if (m == 2 || m == 3) {
            return 0;
        }
        String def = prefs().getString("volume_default_stream", "auto");
        if (!"auto".equals(def)) {
            try {
                return Integer.parseInt(def);
            } catch (NumberFormatException e) {
                // fall through to automatic
            }
        }
        return am.isMusicActive() ? 3 : 2;
    }

    void adjust(int dir) {
        stream = activeStream();
        try {
            am.adjustStreamVolume(stream, dir, 0);
        } catch (Throwable t) {
            // ignore
        }
        show();
        if (stream == 2 && am.getRingerMode() == 2) {
            sched(stream);
        }
    }

    boolean beepOn() {
        return prefs().getBoolean("use_volume_beep", true);
    }

    boolean l51() {
        // the 5.1 theme always gets the 5.1 (Lollipop) panel
        return "android_51".equals(prefs().getString("theme", ""));
    }

    boolean moreOn() {
        return prefs().getBoolean("use_volume_more", false);
    }

    boolean isDefaultSound(String u) {
        if (u == null || u.length() == 0) {
            return u == null;
        }
        return u.equals(Settings.System.DEFAULT_RINGTONE_URI.toString())
                || u.equals(Settings.System.DEFAULT_NOTIFICATION_URI.toString())
                || u.equals(Settings.System.DEFAULT_ALARM_ALERT_URI.toString());
    }

    void sched(int st) {
        if (!beepOn()) {
            return;
        }
        beepStream = st;
        h.removeCallbacks(beepR);
        h.postDelayed(beepR, 300L);
    }

    void beep() {
        stopBeep();
        if (!beepOn()) {
            return;
        }
        try {
            String u = prefs().getString("volume_sound", null);
            if (u != null && u.length() == 0) {
                return;
            }
            if (!isDefaultSound(u)) {
                Ringtone r = RingtoneManager.getRingtone(svc, Uri.parse(u));
                if (r != null) {
                    try {
                        r.setStreamType(beepStream);
                    } catch (Throwable t) {
                        // ignore
                    }
                    ring = r;
                    r.play();
                    h.postDelayed(stopR, 1200L);
                    return;
                }
            }
            tone = new ToneGenerator(beepStream, 100);
            tone.startTone(28);
            h.postDelayed(stopR, 150L);
        } catch (Throwable t) {
            // ignore
        }
    }

    void stopBeep() {
        h.removeCallbacks(stopR);
        ToneGenerator t = tone;
        if (t != null) {
            tone = null;
            try {
                t.stopTone();
                t.release();
            } catch (Throwable x) {
                // ignore
            }
        }
        Ringtone r = ring;
        if (r != null) {
            ring = null;
            try {
                r.stop();
            } catch (Throwable x) {
                // ignore
            }
        }
    }

    int dp(float v) {
        return Math.round(d * v);
    }

    Row newRow(int st, boolean last) {
        final Row r = new Row();
        r.stream = st;
        int p = dp(16);
        r.icon = new ImageView(svc);
        r.seek = new VpSeek(svc);
        if (moreOn() && !l51()) {
            r.icon.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openSound();
                }
            });
        }
        if (l51()) {
            // 5.1.1: ring/notification icon toggles vibrate <-> normal
            r.icon.setClickable(true);
            r.icon.setSoundEffectsEnabled(false);
            r.icon.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    toggleRinger(r);
                }
            });
        }
        if (l51()) {
            r.icon.setScaleType(ImageView.ScaleType.CENTER);
            r.icon.setMinimumWidth(dp(48));
            r.icon.setMinimumHeight(dp(48));
            r.seek.setL51(true);
            r.seek.setThumb(new android.graphics.drawable.ColorDrawable(0) {
                @Override
                public int getIntrinsicWidth() {
                    return dp(12);
                }

                @Override
                public int getIntrinsicHeight() {
                    return dp(12);
                }
            });
        } else {
            r.icon.setPadding(p, p, p, p);
            r.icon.setBackgroundResource(0x7f020333);
            r.seek.setProgressDrawable(svc.getResources().getDrawable(0x7f020337));
            r.seek.setThumb(svc.getResources().getDrawable(0x7f02033c));
        }
        int half = r.seek.getThumb().getIntrinsicWidth() / 2;
        if (l51()) {
            half = dp(10);
        }
        r.seek.setThumbOffset(half);
        r.seek.setPadding(half, 0, half, 0);
        r.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar s, int v, boolean user) {
                if (user) {
                    dropTransl();
                    try {
                        am.setStreamVolume(r.stream, v, 0);
                    } catch (Throwable t) {
                        // ignore
                    }
                    updateIcon(r);
                    bump();
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar s) {
                bump();
            }

            @Override
            public void onStopTrackingTouch(SeekBar s) {
                bump();
                if (r.stream == 2 || r.stream == 5 || r.stream == 3 || r.stream == 4) {
                    sched(r.stream);
                }
            }
        });
        return r;
    }

    LinearLayout rowView(Row r, boolean withMore) {
        LinearLayout l = new LinearLayout(svc);
        l.setOrientation(0);
        l.setGravity(0x13);
        l.addView(r.icon, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -2, 1f);
        lp.setMargins(0, 0, dp(l51() ? 8 : 16), 0);
        if (l51() && r == main) {
            // volume_panel_item.xml: suppressor text shares the slot of the seekbar
            android.widget.FrameLayout holder = new android.widget.FrameLayout(svc);
            holder.addView(r.seek, new android.widget.FrameLayout.LayoutParams(-1, -2, 0x10));
            supView = new TextView(svc);
            supView.setTextSize(14f);
            supView.setTextColor(0xffffffff);
            supView.setPadding(dp(8), 0, dp(8), 0);
            supView.setSingleLine(true);
            supView.setEllipsize(android.text.TextUtils.TruncateAt.END);
            supView.setVisibility(View.GONE);
            holder.addView(supView, new android.widget.FrameLayout.LayoutParams(-1, -2, 0x10));
            l.addView(holder, lp);
        } else {
            l.addView(r.seek, lp);
        }
        if (l51() && r == main) {
            // volume_panel_item.xml: divider + secondary (notification) icon
            secDiv = new View(svc);
            secDiv.setBackgroundColor(0x1fffffff);
            LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(Math.max(1, dp(1)), dp(32));
            dl.setMargins(dp(8), 0, dp(8), 0);
            l.addView(secDiv, dl);
            secIcon = new ImageView(svc);
            secIcon.setScaleType(ImageView.ScaleType.CENTER);
            secIcon.setImageResource(l51Res("ic_ringer_audible"));
            secIcon.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startSecondary();
                }
            });
            l.addView(secIcon, new LinearLayout.LayoutParams(dp(48), dp(48)));
            mainRow = l;
            syncSecondary();
        }
        return l;
    }

    int l51Res(String n) {
        return svc.getResources().getIdentifier("l51v_" + n, "drawable", svc.getPackageName());
    }

    boolean hasVibrator() {
        try {
            return ((android.os.Vibrator) svc.getSystemService("vibrator")).hasVibrator();
        } catch (Throwable t) {
            return false;
        }
    }

    void toggleRinger(Row r) {
        if (!(r.stream == 2 || r.stream == 5) || !hasVibrator()) {
            return;
        }
        bump();
        try {
            am.setRingerMode(am.getRingerMode() == 2 ? 1 : 2);
        } catch (Throwable t) {
            // ignore (do-not-disturb policy access)
        }
        updateIcon(r);
    }

    /** Secondary icon only on non ring/notification streams (5.1.1 showSecondary). */
    void syncSecondary() {
        if (secIcon == null) {
            return;
        }
        boolean show = l51() && main != null && main.stream != 2 && main.stream != 5;
        int vis = show ? View.VISIBLE : View.GONE;
        secIcon.setVisibility(vis);
        secDiv.setVisibility(vis);
        if (mainRow != null) {
            for (int i = 0; i < mainRow.getChildCount(); i++) {
                View c = mainRow.getChildAt(i);
                c.animate().cancel();
                c.setAlpha(1f);
                c.setTranslationX(0f);
            }
        }
    }

    /** SecondaryIconTransition: fade the row out, slide the bell onto the icon, then show the notification slider. */
    void startSecondary() {
        if (mainRow == null || secIcon == null) {
            return;
        }
        secIcon.setClickable(false);
        bump();
        for (int i = 0; i < mainRow.getChildCount(); i++) {
            View c = mainRow.getChildAt(i);
            if (c != secIcon) {
                c.animate().alpha(0f).setDuration(200L).start();
            }
        }
        secIcon.animate().translationXBy(main.icon.getX() - secIcon.getX())
            .setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f))
            .setStartDelay(133L).setDuration(267L)
            .setListener(new android.animation.AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(android.animation.Animator a) {
                    secIcon.setClickable(true);
                    forced = 5;
                    stream = 5;
                    main.stream = 5;
                    syncSecondary();
                    update();
                    bump();
                }
            }).start();
    }

    void build() {
        if (root != null) {
            return;
        }
        root = new FrameLayout(svc);
        LinearLayout card = new LinearLayout(svc);
        card.setOrientation(1);
        if (l51()) {
            android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
            g.setColor(0xff384248);
            card.setBackground(g);
            card.setPadding(dp(8), dp(8), dp(8), dp(8));
            card.setElevation(dp(3));
        } else {
            card.setBackgroundResource(0x7f02031a);
        }
        boolean more = moreOn() && !l51();
        cardV = card;
        transl = false;
        divV = null;
        main = newRow(stream, false);
        LinearLayout first = rowView(main, more);
        if (more) {
            int p = dp(16);
            moreBtn = new ImageView(svc);
            if (l51()) {
                moreBtn.setScaleType(ImageView.ScaleType.CENTER);
                moreBtn.setMinimumWidth(dp(48));
                moreBtn.setMinimumHeight(dp(48));
            } else {
                moreBtn.setPadding(p, p, p, p);
                moreBtn.setBackgroundResource(0x7f020333);
            }
            moreBtn.setImageResource(0x7f02033d);
            moreBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dropTransl();
                    toggleMore();
                }
            });
            View div = new View(svc);
            div.setBackgroundColor(l51() ? 0x1fffffff : 0x33ffffff);
            // volume_adjust.xml: divider 32dip high (centered in the 48dip row, so the panel height is unchanged)
            LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(Math.max(1, dp(1)), dp(32));
            // volume_panel_item.xml (5.1.1): divider 1dp x 32dp, 8dp left/right margins
            dl.setMargins(l51() ? dp(8) : 0, 0, l51() ? dp(8) : 0, 0);
            first.addView(div, dl);
            first.addView(moreBtn, new LinearLayout.LayoutParams(-2, -2));
            divV = div;
            if (!l51()) {
                // CyanogenMod: translucent until first touched
                // (disabled: the app's panel drawable is already translucent, so content showed through)
                transl = false;
            }
        }
        card.addView(first, new LinearLayout.LayoutParams(-1, -2));
        extra = new LinearLayout(svc);
        extra.setOrientation(1);
        extra.setVisibility(View.GONE);
        extras.clear();
        if (more) {
            boolean voice = true;
            try {
                voice = ((android.telephony.TelephonyManager) svc.getSystemService("phone")).getPhoneType() != 0;
            } catch (Throwable t) {
                // ignore
            }
            boolean link = true;
            try {
                link = android.provider.Settings.System.getInt(svc.getContentResolver(), "volume_link_notification", 1) == 1;
            } catch (Throwable t) {
                // ignore
            }
            for (int st : EXTRA) {
                // CyanogenMod: no ring slider without a phone, no notification slider while linked to ring
                if (!voice && (st == 2 || st == 5 || st == 0)) {
                    continue;
                }
                if (voice && link && st == 5) {
                    continue;
                }
                Row r = newRow(st, false);
                extras.add(r);
                extra.addView(rowView(r, false), new LinearLayout.LayoutParams(-1, -2));
            }
        }
        card.addView(extra, new LinearLayout.LayoutParams(-1, -2));
        extra.getLayoutParams().height = -2;
        if (l51()) {
            // room for the 3dp shadow
            root.setPadding(dp(8), 0, dp(8), dp(8));
            root.setClipToPadding(false);
            root.setClipChildren(false);
        }
        root.addView(card, new FrameLayout.LayoutParams(-1, -2));
        root.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent e) {
                if (e.getAction() == 4) {
                    fadeOut();
                } else {
                    dropTransl();
                    bump();
                }
                return false;
            }
        });
    }

    android.animation.ValueAnimator expAnim;

    void setTransl(int a) {
        try {
            if (cardV != null && cardV.getBackground() != null) {
                cardV.getBackground().mutate().setAlpha(a);
            }
            if (moreBtn != null) {
                moreBtn.setAlpha(a / 255f);
                if (moreBtn.getBackground() != null) {
                    moreBtn.getBackground().mutate().setAlpha(a);
                }
            }
            if (divV != null) {
                divV.setAlpha(a / 255f);
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    /** CyanogenMod: 400ms accelerate from translucent (208) to opaque on first touch. */
    void dropTransl() {
        if (!transl) {
            return;
        }
        transl = false;
        android.animation.ValueAnimator a = android.animation.ValueAnimator.ofInt(208, 255);
        a.setDuration(400L);
        a.setInterpolator(new android.view.animation.AccelerateInterpolator());
        a.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator v) {
                setTransl(((Integer) v.getAnimatedValue()).intValue());
            }
        });
        a.start();
    }

    void openSound() {
        try {
            android.content.Intent i = new android.content.Intent("android.settings.SOUND_SETTINGS");
            i.addFlags(0x10000000 | 0x04000000);
            svc.startActivity(i);
            fadeOut();
        } catch (Throwable t) {
            // ignore
        }
    }

    /** CyanogenMod expand(): instant, hides the more button and divider; collapses only on the next show. */
    void toggleMore() {
        if (expanded) {
            return;
        }
        expanded = true;
        if (moreBtn != null) {
            moreBtn.setVisibility(View.GONE);
        }
        if (divV != null) {
            divV.setVisibility(View.GONE);
        }
        applyExpanded();
        bump();
    }

    /** Animates the extra rows; the window is first made big enough so nothing is cut off. */
    void animateExtra(final boolean open) {
        if (extra == null || root == null || !attached) {
            applyExpanded();
            return;
        }
        if (expAnim != null) {
            expAnim.cancel();
        }
        if (moreBtn != null) {
            moreBtn.setActivated(open);
        }
        applyExpandedDup();
        final android.view.ViewGroup.LayoutParams lp = extra.getLayoutParams();
        extra.setVisibility(View.VISIBLE);
        int ww = params().width;
        extra.measure(View.MeasureSpec.makeMeasureSpec(ww - (l51() ? dp(32) : 0), View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        final int full = extra.getMeasuredHeight();
        final int cur = extra.getHeight() > 0 && lp.height >= 0 ? extra.getHeight() : (open ? 0 : full);
        final int base = root.getHeight() - (extra.getVisibility() == View.VISIBLE ? extra.getHeight() : 0);
        try {
            WindowManager.LayoutParams wp = params();
            wp.height = Math.max(root.getHeight(), base + full) + dp(8);
            wm.updateViewLayout(root, wp);
        } catch (Throwable t) {
            // ignore
        }
        lp.height = cur;
        extra.setLayoutParams(lp);
        expAnim = android.animation.ValueAnimator.ofInt(cur, open ? full : 0);
        expAnim.setDuration(220L);
        expAnim.setInterpolator(new android.view.animation.DecelerateInterpolator());
        expAnim.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator a) {
                lp.height = (Integer) a.getAnimatedValue();
                extra.setLayoutParams(lp);
            }
        });
        expAnim.addListener(new android.animation.AnimatorListenerAdapter() {
            boolean cancelled;

            @Override
            public void onAnimationCancel(android.animation.Animator a) {
                cancelled = true;
            }

            @Override
            public void onAnimationEnd(android.animation.Animator a) {
                if (cancelled || root == null) {
                    return;
                }
                lp.height = -2;
                extra.setVisibility(open ? View.VISIBLE : View.GONE);
                extra.setLayoutParams(lp);
                try {
                    wm.updateViewLayout(root, params());
                } catch (Throwable t) {
                    // ignore
                }
            }
        });
        expAnim.start();
    }

    void applyExpanded() {
        if (extra == null) {
            return;
        }
        extra.setVisibility(expanded ? View.VISIBLE : View.GONE);
        if (moreBtn != null) {
            moreBtn.setActivated(expanded);
        }
        // the row of the active stream is the top one; hide its duplicate below
        for (Row r : extras) {
            View p = (View) r.seek.getParent();
            p.setVisibility(r.stream == main.stream ? View.GONE : View.VISIBLE);
        }
        try {
            if (attached) {
                wm.updateViewLayout(root, params());
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    void bump() {
        h.removeCallbacks(hideR);
        h.postDelayed(hideR, expanded ? 5000L : 3000L);
    }

    int fadeGen;

    void fadeOut() {
        if (!attached || root == null) {
            return;
        }
        final int g = ++fadeGen;
        // ViewPropertyAnimator runs the end action even when cancelled, so guard it with a generation
        Runnable end = new Runnable() {
            @Override
            public void run() {
                if (g == fadeGen) {
                    remove();
                }
            }
        };
        if (l51()) {
            // popup_exit_material: alpha 1 -> 0, decelerate_cubic, config_activityShortDur (150ms)
            root.animate().alpha(0f).setDuration(150L)
                    .setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f)).withEndAction(end);
        } else {
            root.animate().alpha(0f).setDuration(400L).withEndAction(end);
        }
    }

    WindowManager.LayoutParams params() {
        int w = Math.min(dp(l51() ? 344 : 480), svc.getResources().getDisplayMetrics().widthPixels);
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(w, -2, 2032, 0x40028, -3);
        p.gravity = 0x31;
        // android.R.style.Animation has no entries: stops the system's own window enter/exit animation
        p.windowAnimations = 0x01030000;
        p.y = l51() ? 0 : dp(80);
        return p;
    }

    void remove() {
        if (attached) {
            attached = false;
            try {
                root.setAlpha(0f);
                wm.removeViewImmediate(root);
            } catch (Throwable t) {
                // ignore
            }
            root = null;
            expanded = false;
            forced = -1;
        }
    }

    void show() {
        if (root != null && !attached) {
            root = null;
        }
        // rebuild when the "more" option changed or the panel is not shown
        if (root != null && (moreBtn != null) != (moreOn() && !l51())) {
            remove();
            root = null;
        }
        build();
        main.stream = stream;
        syncSecondary();
        update();
        applyExpandedDup();
        fadeGen++;
        root.animate().cancel();
        if (!attached) {
            root.setAlpha(0f);
            root.setTranslationY(0);
        } else if (root.getAlpha() < 1f || root.getTranslationY() != 0f) {
            root.animate().alpha(1f).translationY(0f).setDuration(120L);
        }
        if (!attached) {
            try {
                wm.addView(root, params());
                attached = true;
                root.animate().alpha(1f).translationY(0f).setDuration(150L)
                        .setInterpolator(new android.view.animation.DecelerateInterpolator(l51() ? 1.5f : 1f));
            } catch (Throwable t) {
                // ignore
            }
        }
        bump();
    }

    void applyExpandedDup() {
        for (Row r : extras) {
            View p = (View) r.seek.getParent();
            p.setVisibility(r.stream == main.stream ? View.GONE : View.VISIBLE);
        }
    }

    /** 5.1.1 mNotificationEffectsSuppressor (INotificationManager.getEffectsSuppressor, hidden API). */
    android.content.ComponentName suppressor() {
        try {
            Object b = Class.forName("android.os.ServiceManager").getMethod("getService", String.class)
                    .invoke(null, "notification");
            Object inm = Class.forName("android.app.INotificationManager$Stub")
                    .getMethod("asInterface", android.os.IBinder.class).invoke(null, b);
            return (android.content.ComponentName) inm.getClass().getMethod("getEffectsSuppressor").invoke(inm);
        } catch (Throwable t) {
            return null;
        }
    }

    String suppressorCaption(android.content.ComponentName c) {
        try {
            android.content.pm.PackageManager pm = svc.getPackageManager();
            android.content.pm.ServiceInfo info = pm.getServiceInfo(c, 0);
            if (info != null) {
                CharSequence q = info.loadLabel(pm);
                if (q != null && q.toString().trim().length() > 0) {
                    return q.toString().trim();
                }
            }
        } catch (Throwable t) {
            // fall through
        }
        return c.getPackageName();
    }

    void updateSuppressor() {
        if (supView == null || main == null) {
            return;
        }
        android.content.ComponentName c = (main.stream == 2 || main.stream == 5) ? suppressor() : null;
        if (c == null) {
            main.seek.setVisibility(View.VISIBLE);
            supView.setVisibility(View.GONE);
        } else {
            main.seek.setVisibility(View.GONE);
            supView.setVisibility(View.VISIBLE);
            supView.setText("Muted by " + suppressorCaption(c));
            main.icon.setImageResource(l51Res("ic_ringer_mute"));
        }
    }

    void update() {
        updateRow(main);
        if (l51()) {
            updateSuppressor();
        }
        for (Row r : extras) {
            updateRow(r);
        }
    }

    void updateRow(Row r) {
        int max = am.getStreamMaxVolume(r.stream);
        int v = am.getStreamVolume(r.stream);
        if (r.stream == 0) {
            max += 1;
        }
        r.seek.setMax(max);
        r.seek.setProgress(v);
        updateIcon(r);
    }

    void updateIcon(Row r) {
        int st = r.stream;
        boolean z = am.getStreamVolume(st) == 0;
        int res;
        if (l51()) {
            String n;
            if (st == 2 || st == 5) {
                int m = am.getRingerMode();
                n = m == 1 ? "ic_ringer_vibrate" : (m == 0 || z ? "ic_ringer_mute" : "ic_ringer_audible");
            } else if (st == 4) {
                n = z ? "ic_audio_alarm_mute" : "ic_audio_alarm";
            } else if (st == 0) {
                n = null;
            } else {
                n = z ? "ic_audio_vol_mute" : "ic_audio_vol";
            }
            if (n != null) {
                r.icon.setImageResource(l51Res(n));
                return;
            }
        }
        if (st == 2) {
            int m = am.getRingerMode();
            res = m == 1 ? 0x7f020324 : (z ? 0x7f020322 : 0x7f020320);
        } else if (st == 5) {
            res = z ? 0x7f02032c : 0x7f02032a;
        } else if (st == 4) {
            res = z ? 0x7f020328 : 0x7f020327;
        } else if (st == 0) {
            res = 0x7f020326;
        } else {
            res = z ? 0x7f02031e : 0x7f02031c;
        }
        r.icon.setImageResource(res);
    }

    /** Small white chevron used as the "more" button. */
    public static final class Chevron extends Drawable {
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        final float d;

        Chevron(float d) {
            this.d = d;
            p.setColor(0xffffffff);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(2.5f * d);
            p.setStrokeCap(Paint.Cap.SQUARE);
        }

        @Override
        public int getIntrinsicWidth() {
            return Math.round(24 * d);
        }

        @Override
        public int getIntrinsicHeight() {
            return Math.round(24 * d);
        }

        @Override
        public void draw(Canvas c) {
            float w = getBounds().width();
            float h = getBounds().height();
            Path q = new Path();
            q.moveTo(w * 0.2f, h * 0.38f);
            q.lineTo(w * 0.5f, h * 0.68f);
            q.lineTo(w * 0.8f, h * 0.38f);
            c.save();
            c.translate(getBounds().left, getBounds().top);
            c.drawPath(q, p);
            c.restore();
        }

        @Override
        public void setAlpha(int a) {
            p.setAlpha(a);
        }

        @Override
        public void setColorFilter(ColorFilter f) {
            p.setColorFilter(f);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
