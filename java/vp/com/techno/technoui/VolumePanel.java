package com.techno.technoui;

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

import com.techno.technoui.gb.GbVolume;
import com.techno.technoui.ics.IcsSettings;

import java.util.ArrayList;

/** Android 4.x style volume panel (with optional beep, custom sound and the CM-style "more" button). */
public class VolumePanel {
    static Handler chordH;
    static Runnable chordR;
    static boolean dnDown;
    static boolean upDown;
    static VolumePanel inst;

    static final int[] EXTRA = {2, 5, 3, 4, 0};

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

    static final class Row {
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
        if ("android_40".equals(th) || SysBar.jb(th) || "android_44".equals(th)) {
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
        return "l51".equals(prefs().getString("volume_panel_style", "ics"));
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
        lp.setMargins(0, 0, withMore ? 0 : dp(l51() ? 8 : 16), 0);
        l.addView(r.seek, lp);
        return l;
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
        boolean more = moreOn();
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
                    toggleMore();
                }
            });
            View div = new View(svc);
            div.setBackgroundColor(l51() ? 0x1fffffff : 0x33ffffff);
            LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(Math.max(1, dp(1)), -1);
            dl.setMargins(0, dp(8), 0, dp(8));
            first.addView(div, dl);
            first.addView(moreBtn, new LinearLayout.LayoutParams(-2, -2));
        }
        card.addView(first, new LinearLayout.LayoutParams(-1, -2));
        extra = new LinearLayout(svc);
        extra.setOrientation(1);
        extra.setVisibility(View.GONE);
        extras.clear();
        if (more) {
            for (int st : EXTRA) {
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
                    bump();
                }
                return false;
            }
        });
    }

    android.animation.ValueAnimator expAnim;

    void toggleMore() {
        expanded = !expanded;
        bump();
        animateExtra(expanded);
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
            root.animate().alpha(0f).translationY(-dp(48)).setDuration(200L).withEndAction(end);
        } else {
            root.animate().alpha(0f).setDuration(400L).withEndAction(end);
        }
    }

    WindowManager.LayoutParams params() {
        int w = Math.min(dp(l51() ? 360 : 480), svc.getResources().getDisplayMetrics().widthPixels);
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
        }
    }

    void show() {
        if (root != null && !attached) {
            root = null;
        }
        // rebuild when the "more" option changed or the panel is not shown
        if (root != null && (moreBtn != null) != moreOn()) {
            remove();
            root = null;
        }
        build();
        main.stream = stream;
        update();
        applyExpandedDup();
        fadeGen++;
        root.animate().cancel();
        if (!attached) {
            root.setAlpha(0f);
            root.setTranslationY(l51() ? -dp(48) : 0);
        } else if (root.getAlpha() < 1f || root.getTranslationY() != 0f) {
            root.animate().alpha(1f).translationY(0f).setDuration(120L);
        }
        if (!attached) {
            try {
                wm.addView(root, params());
                attached = true;
                root.animate().alpha(1f).translationY(0f).setDuration(l51() ? 250L : 150L)
                        .setInterpolator(new android.view.animation.DecelerateInterpolator());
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

    void update() {
        updateRow(main);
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
    static final class Chevron extends Drawable {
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
