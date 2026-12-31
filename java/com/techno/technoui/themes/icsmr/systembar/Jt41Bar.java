package com.techno.technoui.themes.icsmr.systembar;

import android.accessibilityservice.AccessibilityService;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Notification;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.SoundEffectConstants;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.techno.technoui.themes.common.assist.AssistHost;
import com.techno.technoui.themes.common.recents.Rc;

/**
 * layout/system_bar.xml of Android 4.1.2 (TabletStatusBarView): back / home / recents on the left; the
 * NotificationArea (IME switcher, notification icons at 40% alpha, clock, signal cluster, Bluetooth,
 * battery) on the right. A tap or upward fling anywhere on the NotificationArea opens the panel.
 */
public final class Jt41Bar extends FrameLayout {
    interface Host {
        void onKeyUsed(int action);
        boolean interceptKey(int action);
        void openPanel();
    }

    private final AccessibilityService svc;
    private final Host host;
    private final Jt41Status status;
    private final Jt41Status.Views sv = new Jt41Status.Views();
    private final Key back;
    private final LinearLayout area, feedback, icons, trigger;
    private final ImageView ime;
    private StatusBarNotification[] last;
    private boolean dnd, iconsOff, imeShown;

    /** policy/KeyButtonView: quiescent alpha 0.7, glow scaled to 1.8 while pressed, 500 ms fade out. */
    static final class Key extends ImageView {
        private static final float GLOW_MAX_SCALE = 1.8f, QUIESCENT = 0.70f;
        private final Drawable glow;
        private float glowAlpha, glowScale = 1f, drawingAlpha = QUIESCENT;
        private AnimatorSet anim;
        private final int slop;

        Key(Context c, String src) {
            super(c);
            setScaleType(ScaleType.FIT_CENTER); // ImageView default, as KeyButtonView leaves it
            setImageDrawable(Jt41R.d(c, src));
            glow = Jt41R.d(c, "ic_sysbar_highlight");
            setDrawingAlpha(QUIESCENT);
            setClickable(true);
            slop = ViewConfiguration.get(c).getScaledTouchSlop();
        }

        public void setDrawingAlpha(float x) {
            setImageAlpha((int) (x * 255));
            drawingAlpha = x;
        }

        public float getDrawingAlpha() {
            return drawingAlpha;
        }

        public void setGlowAlpha(float x) {
            glowAlpha = x;
            invalidate();
        }

        public float getGlowAlpha() {
            return glowAlpha;
        }

        public void setGlowScale(float x) {
            glowScale = x;
            invalidate();
            if (getParent() instanceof View) {
                ((View) getParent()).invalidate();
            }
        }

        public float getGlowScale() {
            return glowScale;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            if (glow != null && glowAlpha > 0f) {
                canvas.save();
                int w = getWidth(), h = getHeight();
                int drawW = (int) (h * (float) glow.getIntrinsicWidth() / glow.getIntrinsicHeight());
                int margin = (drawW - w) / 2;
                canvas.scale(glowScale, glowScale, w * 0.5f, h * 0.5f);
                glow.setBounds(-margin, 0, drawW - margin, h);
                glow.setAlpha((int) (drawingAlpha * glowAlpha * 255));
                glow.draw(canvas);
                canvas.restore();
            }
            super.onDraw(canvas);
        }

        @Override
        public void setPressed(boolean pressed) {
            if (pressed != isPressed()) {
                if (anim != null && anim.isRunning()) {
                    anim.cancel();
                }
                anim = new AnimatorSet();
                if (pressed) {
                    glowScale = Math.max(glowScale, GLOW_MAX_SCALE);
                    glowAlpha = Math.max(glowAlpha, QUIESCENT);
                    setDrawingAlpha(1f);
                    anim.playTogether(ObjectAnimator.ofFloat(this, "glowAlpha", 1f),
                            ObjectAnimator.ofFloat(this, "glowScale", GLOW_MAX_SCALE));
                    anim.setDuration(50);
                } else {
                    anim.playTogether(ObjectAnimator.ofFloat(this, "glowAlpha", 0f),
                            ObjectAnimator.ofFloat(this, "glowScale", 1f),
                            ObjectAnimator.ofFloat(this, "drawingAlpha", QUIESCENT));
                    anim.setDuration(500);
                }
                anim.start();
            }
            super.setPressed(pressed);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            switch (e.getAction()) {
                case MotionEvent.ACTION_DOWN:
                    setPressed(true);
                    performHapticFeedback(android.view.HapticFeedbackConstants.VIRTUAL_KEY);
                    return true;
                case MotionEvent.ACTION_MOVE:
                    setPressed(e.getX() >= -slop && e.getX() < getWidth() + slop && e.getY() >= -slop
                            && e.getY() < getHeight() + slop);
                    return true;
                case MotionEvent.ACTION_UP:
                    boolean doIt = isPressed();
                    setPressed(false);
                    if (doIt) {
                        playSoundEffect(SoundEffectConstants.CLICK);
                        performClick();
                    }
                    return true;
                case MotionEvent.ACTION_CANCEL:
                    setPressed(false);
                    return true;
                default:
                    return true;
            }
        }
    }

    /** navigationArea: the assistant trigger chosen in the settings is read from this row. */
    private static final class Nav extends LinearLayout {
        Nav(Context c) {
            super(c);
            setClipChildren(false);
            setClipToPadding(false);
            setMotionEventSplittingEnabled(false);
        }

        @Override
        public boolean onInterceptTouchEvent(MotionEvent e) {
            return AssistHost.intercept(this, e);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            return AssistHost.touch(this, e);
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            AssistHost.detached(this);
        }
    }

    Jt41Bar(AccessibilityService s, Host h, Jt41Status st, boolean showNav, boolean showStatus) {
        super(s);
        svc = s;
        host = h;
        status = st;
        setClipChildren(false);

        Nav nav = new Nav(s);
        back = key(nav, "ic_sysbar_back", 1);
        key(nav, "ic_sysbar_home", 2);
        key(nav, "ic_sysbar_recent", 3);
        addView(nav, new FrameLayout.LayoutParams(-2, -1, Gravity.LEFT));
        nav.setVisibility(showNav ? VISIBLE : GONE);

        area = new LinearLayout(s);
        area.setClickable(true);
        feedback = new LinearLayout(s);
        ime = new ImageView(s);
        ime.setScaleType(ImageView.ScaleType.CENTER);
        ime.setImageDrawable(Jt41R.d(s, "ic_sysbar_ime_default"));
        ime.setVisibility(GONE);
        ime.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    ((InputMethodManager) svc.getSystemService(Context.INPUT_METHOD_SERVICE)).showInputMethodPicker();
                } catch (Throwable t) {
                    // not allowed
                }
            }
        });
        LinearLayout.LayoutParams il = new LinearLayout.LayoutParams(-2, -1);
        il.leftMargin = Jt41R.dp(s, 8);
        feedback.addView(ime, il);
        icons = new LinearLayout(s);
        icons.setGravity(Gravity.CENTER_VERTICAL);
        icons.setAlpha(0.4f);
        LinearLayout.LayoutParams ic = new LinearLayout.LayoutParams(-2, -1);
        ic.leftMargin = Jt41R.dp(s, 8);
        feedback.addView(icons, ic);
        area.addView(feedback, new LinearLayout.LayoutParams(-2, -1));

        trigger = new LinearLayout(s);
        trigger.setGravity(Gravity.CENTER);
        Jt41R.Clock clock = new Jt41R.Clock(s);
        clock.setTextSize(1, 30);
        clock.setTextColor(0xff33b5e5); // holo_blue_light
        clock.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
        clock.setPadding(Jt41R.dp(s, 6), 0, 0, 0);
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(-2, -1);
        cl.rightMargin = Jt41R.dp(s, 8);
        trigger.addView(clock, cl);

        LinearLayout cluster = new LinearLayout(s);
        cluster.setGravity(Gravity.CENTER);
        // signal_cluster_view.xml: wifi_combo (marginRight -6dp), mobile_combo, airplane
        sv.wifi = new ImageView(s);
        sv.wifiGroup = sv.wifi;
        LinearLayout.LayoutParams wl = new LinearLayout.LayoutParams(-2, -2);
        wl.rightMargin = -Jt41R.dp(s, 6);
        cluster.addView(sv.wifi, wl);
        FrameLayout mobile = new FrameLayout(s);
        sv.mobile = new ImageView(s);
        sv.type = new ImageView(s);
        mobile.addView(sv.mobile, new FrameLayout.LayoutParams(-2, -2));
        mobile.addView(sv.type, new FrameLayout.LayoutParams(-2, -2));
        sv.mobileGroup = mobile;
        cluster.addView(mobile, new LinearLayout.LayoutParams(-2, -2));
        sv.airplane = new ImageView(s);
        cluster.addView(sv.airplane, new LinearLayout.LayoutParams(-2, -2));
        sv.bluetooth = new ImageView(s);
        sv.bluetooth.setPadding(Jt41R.dp(s, 4), 0, 0, 0);
        cluster.addView(sv.bluetooth, new LinearLayout.LayoutParams(-2, -2));
        sv.battery = new ImageView(s);
        sv.battery.setPadding(Jt41R.dp(s, 4), 0, 0, 0);
        cluster.addView(sv.battery, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-2, -1);
        cp.rightMargin = Jt41R.dp(s, 16);
        trigger.addView(cluster, cp);
        area.addView(trigger, new LinearLayout.LayoutParams(-2, -1));

        FrameLayout.LayoutParams ap = new FrameLayout.LayoutParams(-2, -1, Gravity.RIGHT);
        ap.topMargin = Jt41R.dp(s, 1);
        addView(area, ap);
        area.setVisibility(showStatus ? VISIBLE : GONE);
        area.setOnTouchListener(new TriggerTouch());
        status.bind(sv);
    }

    private Key key(LinearLayout row, String src, final int action) {
        Key k = new Key(svc, src);
        k.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!host.interceptKey(action)) {
                    Rc.perform(svc, action);
                }
                host.onKeyUsed(action);
            }
        });
        row.addView(k, new LinearLayout.LayoutParams(Jt41R.dp(svc, 80), -1));
        return k;
    }

    /** TabletStatusBar.NotificationTriggerTouchListener. */
    private final class TriggerTouch implements OnTouchListener {
        private VelocityTracker vt;
        private float x, y;
        private final Runnable hilite = new Runnable() {
            @Override
            public void run() {
                area.setBackground(new ColorDrawable(0x6633b5e5));
            }
        };

        private void hilite(boolean on) {
            if (on) {
                area.postDelayed(hilite, 100);
            } else {
                area.removeCallbacks(hilite);
                area.setBackground(null);
            }
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    vt = VelocityTracker.obtain();
                    x = e.getX();
                    y = e.getY();
                    hilite(true);
                    return true;
                case MotionEvent.ACTION_MOVE:
                    if (vt != null) {
                        vt.addMovement(e);
                        vt.computeCurrentVelocity(1000);
                        if (vt.getYVelocity() < -300) {
                            host.openPanel();
                            hilite(false);
                            vt.recycle();
                            vt = null;
                        }
                    }
                    return true;
                default:
                    hilite(false);
                    if (vt != null) {
                        int slop = ViewConfiguration.get(svc).getScaledTouchSlop();
                        if (e.getActionMasked() == MotionEvent.ACTION_UP && Math.abs(e.getX() - x) < slop
                                && Math.abs(e.getY() - y) < slop && e.getY() < v.getBottom()) {
                            host.openPanel();
                            v.playSoundEffect(SoundEffectConstants.CLICK);
                        }
                        vt.recycle();
                        vt = null;
                    }
                    return true;
            }
        }
    }

    /** NAVIGATION_HINT_BACK_ALT and the IME switch button while the keyboard is up. */
    void setImeVisible(boolean v) {
        if (v == imeShown) {
            return;
        }
        imeShown = v;
        back.setImageDrawable(Jt41R.d(svc, v ? "ic_sysbar_back_ime" : "ic_sysbar_back"));
        ime.setVisibility(v ? VISIBLE : GONE);
        setNotifications(last, dnd, iconsOff);
    }

    void setTickerShowing(boolean ticking) {
        feedback.setVisibility(ticking ? GONE : VISIBLE);
    }

    void setTriggerVisible(boolean v) {
        area.setAlpha(v ? 1f : 0f);
    }

    /** "Navigation Bar thickness", or the system's landscape height when that option is on. */
    static int height(android.content.Context c) {
        return com.techno.technoui.themes.common.prefs.IcsSettings.navBarThicknessPx(c, false);
    }

    private float scale() {
        return height(svc) / (float) Jt41R.dp(svc, 48);
    }

    // The bar is laid out at its original 48dp and scaled as a whole, so icons and clock keep their proportions.
    private int layoutW;

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int w = MeasureSpec.getSize(widthSpec), h = MeasureSpec.getSize(heightSpec), base = Jt41R.dp(svc, 48);
        layoutW = Math.round(w * (float) base / h);
        super.onMeasure(MeasureSpec.makeMeasureSpec(layoutW, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(base, MeasureSpec.EXACTLY));
        setMeasuredDimension(w, h);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        int base = Jt41R.dp(svc, 48);
        super.onLayout(changed, 0, 0, layoutW, base);
        float k = (b - t) / (float) base;
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            child.setPivotX(-child.getLeft());
            child.setPivotY(-child.getTop());
            child.setScaleX(k);
            child.setScaleY(k);
        }
    }

    /** config_maxNotificationIcons = 5 (sw720dp); fewer when a narrower screen has no room left. */
    private int maxIcons() {
        float w = svc.getResources().getDisplayMetrics().widthPixels / svc.getResources().getDisplayMetrics().density / scale();
        int fit = Math.max(1, Math.min(5, (int) ((w - 240 - 220) / 48)));
        return imeShown ? Math.max(1, fit - 1) : fit;
    }

    /** updateNotificationIcons(): the list arrives sorted, most important last. */
    void setNotifications(StatusBarNotification[] list, boolean doNotDisturb, boolean off) {
        last = list;
        dnd = doNotDisturb;
        iconsOff = off;
        icons.removeAllViews();
        if (off) {
            return;
        }
        if (doNotDisturb) {
            addIcon(Jt41R.d(svc, "ic_notification_dnd"));
            return;
        }
        if (list == null) {
            return;
        }
        int max = maxIcons();
        for (int i = list.length - 1; i >= 0 && icons.getChildCount() < max; i--) {
            Notification n = list[i].getNotification();
            if (n.priority <= Notification.PRIORITY_MIN) {
                continue;
            }
            Drawable d = smallIcon(svc, list[i]);
            if (d != null) {
                addIcon(d);
            }
        }
    }

    static Drawable smallIcon(Context c, StatusBarNotification sbn) {
        try {
            Context pc = c.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
            Notification n = sbn.getNotification();
            Drawable d = n.getSmallIcon() != null ? n.getSmallIcon().loadDrawable(pc) : pc.getResources().getDrawable(n.icon);
            d = d.mutate();
            d.setLevel(n.iconLevel);
            d.setColorFilter(0xffffffff, PorterDuff.Mode.SRC_IN);
            return d;
        } catch (Throwable t) {
            return null;
        }
    }

    private void addIcon(Drawable d) {
        ImageView v = new ImageView(svc);
        v.setScaleType(ImageView.ScaleType.FIT_CENTER);
        v.setImageDrawable(d);
        v.setPadding(Jt41R.dp(svc, 12), 0, Jt41R.dp(svc, 12), 0); // 8dp padding, 24dp drawing size in 32dp
        icons.addView(v, new LinearLayout.LayoutParams(Jt41R.dp(svc, 48), Jt41R.dp(svc, 48)));
    }

    void destroy() {
        status.unbind(sv);
    }
}
