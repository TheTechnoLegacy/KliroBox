package com.techno.technoui.l51;

import android.accessibilityservice.AccessibilityService;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.app.KeyguardManager;
import android.app.Notification;
import android.content.Context;
import android.graphics.Outline;
import android.graphics.PixelFormat;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;

import com.techno.technoui.UiNotificationListener;
import com.techno.technoui.ics.IcsSettings;

import java.util.HashMap;
import java.util.HashSet;

/**
 * Heads-up notification of AOSP 5.1 (lollipop-mr1): HeadsUpNotificationView + the heads-up parts of
 * PhoneStatusBar / BaseStatusBar. Layout heads_up.xml (content_holder with 8dp side padding and 8dp elevation,
 * heads_up_scrim 55000000 -> 00000000 over heads_up_window_height 250dp), decay 10 s (heads_up_notification_decay),
 * 700 ms touch-sensitivity delay, 60 s snooze, edge swipe (vertical drag snoozes, drag down opens the shade),
 * horizontal swipe dismisses, heads_up_enter / heads_up_exit animations (config_shortAnimTime, overshoot).
 */
public final class L51Heads {
    static final int DECAY_MS = 10000;
    static final int SENSITIVITY_MS = 700;
    static final int SNOOZE_MS = 60000;
    static final int ANIM_MS = 200;

    final AccessibilityService svc;
    final WindowManager wm;
    final Handler h = new Handler(Looper.getMainLooper());
    final HashMap<String, Long> snoozed = new HashMap<String, Long>();
    final HashSet<String> interrupted = new HashSet<String>();
    final L51Shade shade;
    View scrim;
    Root root;
    StatusBarNotification current;
    L51Card card;
    boolean visible;
    final float d;

    final Runnable decay = new Runnable() {
        @Override
        public void run() {
            hide(true);
        }
    };

    public L51Heads(AccessibilityService s, L51Shade shade) {
        svc = s;
        this.shade = shade;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        d = s.getResources().getDisplayMetrics().density;
    }

    int dp(float v) {
        return Math.round(v * d);
    }

    // ------------------------------------------------------------------ BaseStatusBar.shouldInterrupt
    boolean shouldInterrupt(StatusBarNotification sbn) {
        Notification n = sbn.getNotification();
        if ((n.flags & 0x200) != 0) { // FLAG_GROUP_SUMMARY
            return false;
        }
        Long until = snoozed.get(sbn.getPackageName());
        if (until != null) {
            if (until > SystemClock.elapsedRealtime()) {
                return false;
            }
            snoozed.remove(sbn.getPackageName());
        }
        boolean high = false;
        if (android.os.Build.VERSION.SDK_INT >= 24) {
            try {
                NotificationListenerService.RankingMap rm = UiNotificationListener.instance.getCurrentRanking();
                NotificationListenerService.Ranking r = new NotificationListenerService.Ranking();
                if (rm != null && rm.getRanking(sbn.getKey(), r)) {
                    high = r.getImportance() >= 4; // IMPORTANCE_HIGH == PRIORITY_HIGH + noisy
                }
            } catch (Throwable t) {
                high = n.priority >= Notification.PRIORITY_HIGH;
            }
        } else {
            boolean noisy = (n.defaults & (Notification.DEFAULT_SOUND | Notification.DEFAULT_VIBRATE)) != 0
                    || n.sound != null || n.vibrate != null;
            high = n.priority >= Notification.PRIORITY_HIGH && (noisy || !android.text.TextUtils.isEmpty(n.tickerText));
        }
        boolean fullscreen = n.fullScreenIntent != null;
        boolean allowed = true;
        try {
            allowed = n.extras == null || n.extras.getInt("headsup", 1) != 0; // EXTRA_AS_HEADS_UP != HEADS_UP_NEVER
        } catch (Throwable t) {
            // keep
        }
        boolean screenOn = true;
        try {
            screenOn = ((PowerManager) svc.getSystemService(Context.POWER_SERVICE)).isInteractive();
        } catch (Throwable t) {
            // keep
        }
        boolean locked = false;
        try {
            locked = ((KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE)).isKeyguardLocked();
        } catch (Throwable t) {
            // keep
        }
        return (fullscreen || high) && allowed && screenOn && !locked;
    }

    // ------------------------------------------------------------------ theme hooks
    public void onPosted(StatusBarNotification sbn) {
        try {
            if (!IcsSettings.prefs(svc).getBoolean("l51_heads_up", true)) {
                return;
            }
            Notification n = sbn.getNotification();
            // BaseStatusBar.alertAgain: an update flagged ONLY_ALERT_ONCE that already interrupted stays quiet
            if (interrupted.contains(sbn.getKey()) && (n.flags & Notification.FLAG_ONLY_ALERT_ONCE) != 0) {
                return;
            }
            if (!shouldInterrupt(sbn)) {
                return;
            }
            interrupted.add(sbn.getKey());
            show(sbn);
        } catch (Throwable t) {
            // never break the notification path
        }
    }

    public void onRemoved(StatusBarNotification sbn) {
        interrupted.remove(sbn.getKey());
        if (current != null && current.getKey().equals(sbn.getKey())) {
            hide(true); // HeadsUpNotificationView.clear() -> scheduleHeadsUpClose
        }
    }

    // ------------------------------------------------------------------ show / hide
    void show(StatusBarNotification sbn) {
        if (root != null) {
            removeNow(); // a new heads up bumps the previous one
        }
        current = sbn;
        final int sidePad = dp(8); // notification_side_padding
        // heads_up_scrim: its own non-touchable window so only the card is touchable
        scrim = new View(svc);
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[] {0x55000000, 0x00000000});
        scrim.setBackground(g);
        WindowManager.LayoutParams sp = new WindowManager.LayoutParams(-1, dp(250), 2032,
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE | WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
                PixelFormat.TRANSLUCENT);
        sp.gravity = Gravity.TOP;
        sp.setTitle("Heads Up scrim");

        root = new Root(svc);
        FrameLayout holder = new FrameLayout(svc);
        holder.setPadding(sidePad, 0, sidePad, 0);
        holder.setElevation(dp(8));
        holder.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View view, Outline outline) {
                outline.setRect(view.getPaddingLeft(), view.getPaddingTop(), view.getWidth() - view.getPaddingRight(),
                        view.getHeight() - view.getPaddingBottom());
            }
        });
        card = new L51Card(svc, sbn, cardHost, true);
        holder.addView(card, new FrameLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams hlp = new FrameLayout.LayoutParams(-1, -2);
        hlp.gravity = Gravity.TOP;
        root.addView(holder, hlp);
        root.holder = holder;
        root.setClipChildren(false);
        root.setClipToPadding(false);
        root.setPadding(0, 0, 0, dp(16)); // room for the 8dp elevation shadow
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-1, -2, 2032,
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL | WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH
                        | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
                PixelFormat.TRANSLUCENT);
        lp.gravity = Gravity.TOP;
        lp.setTitle("Heads Up");
        try {
            wm.addView(scrim, sp);
            wm.addView(root, lp);
        } catch (Throwable t) {
            removeNow();
            return;
        }
        root.startTouch = SystemClock.elapsedRealtime() + SENSITIVITY_MS;
        visible = true;
        // heads_up_enter: translate -50% -> 0 (overshoot) + alpha 0 -> 1 (decelerate_quad), config_shortAnimTime
        float from = -0.5f * dp(250);
        scrim.setAlpha(0f);
        root.setAlpha(0f);
        root.setTranslationY(from);
        scrim.setTranslationY(from);
        root.animate().translationY(0f).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator(2f)).start();
        root.animate().alpha(1f).setDuration(ANIM_MS).setInterpolator(new DecelerateInterpolator(2f)).start();
        scrim.animate().translationY(0f).alpha(1f).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator(2f)).start();
        resetDecay();
    }

    void resetDecay() {
        h.removeCallbacks(decay);
        if (visible && current != null && current.isClearable()) {
            h.postDelayed(decay, DECAY_MS);
        }
    }

    /** heads_up_exit: translate 0 -> -50% (overshoot), alpha 1 -> 0 (accelerate_quad). */
    void hide(boolean animate) {
        h.removeCallbacks(decay);
        if (root == null) {
            return;
        }
        visible = false;
        final View r = root;
        final View sc = scrim;
        root = null;
        scrim = null;
        card = null;
        current = null;
        if (!animate) {
            kill(r, sc);
            return;
        }
        float to = -0.5f * dp(250);
        r.animate().translationY(to).alpha(0f).setDuration(ANIM_MS).setInterpolator(new AccelerateInterpolator(2f))
                .setListener(new AnimatorListenerAdapter() {
                    @Override
                    public void onAnimationEnd(Animator a) {
                        kill(r, sc);
                    }
                }).start();
        if (sc != null) {
            sc.animate().translationY(to).alpha(0f).setDuration(ANIM_MS).setInterpolator(new AccelerateInterpolator(2f)).start();
        }
    }

    void kill(View r, View sc) {
        try {
            wm.removeView(r);
        } catch (Throwable t) {
            // gone
        }
        try {
            if (sc != null) {
                wm.removeView(sc);
            }
        } catch (Throwable t) {
            // gone
        }
    }

    void removeNow() {
        hide(false);
    }

    public void detach() {
        h.removeCallbacks(decay);
        hide(false);
    }

    final L51Card.Host cardHost = new L51Card.Host() {
        @Override
        public void onDismissed(L51Card c) {
            // HeadsUpNotificationView.dismiss(): clearable -> clear the notification, else push it to the shade
            try {
                if (c.sbn.isClearable()) {
                    UiNotificationListener.cancel(c.sbn.getKey());
                }
            } catch (Throwable t) {
                // ignore
            }
            hide(false);
        }

        @Override
        public void close() {
            hide(true);
        }

        @Override
        public void onHeightChanged(L51Card c) {
            if (root != null) {
                root.requestLayout();
            }
        }

        @Override
        public void onSwipeState(boolean swiping) {
            if (root != null) {
                root.requestDisallowInterceptTouchEvent(swiping);
            }
        }
    };

    void snooze() {
        if (current != null) {
            snoozed.put(current.getPackageName(), SystemClock.elapsedRealtime() + SNOOZE_MS);
        }
        hide(true);
    }

    final class Root extends FrameLayout {
        View holder;
        long startTouch;
        float firstX, firstY;
        boolean consuming;

        Root(Context c) {
            super(c);
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            resetDecay(); // HeadsUpNotificationView.onTouchEvent -> resetHeadsUpDecayTimer
            return super.dispatchTouchEvent(ev);
        }

        @Override
        public boolean onInterceptTouchEvent(MotionEvent ev) {
            if (SystemClock.elapsedRealtime() < startTouch) {
                return true;
            }
            // EdgeSwipeHelper
            float slop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    firstX = ev.getX();
                    firstY = ev.getY();
                    consuming = false;
                    break;
                case MotionEvent.ACTION_MOVE:
                    float dY = ev.getY() - firstY;
                    float daX = Math.abs(ev.getX() - firstX);
                    float daY = Math.abs(dY);
                    if (!consuming && daX < daY && daY > slop) {
                        snooze();
                        if (dY > 0 && shade != null) {
                            shade.expand(); // animateExpandNotificationsPanel
                        }
                        consuming = true;
                    }
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    consuming = false;
                    break;
                default:
                    break;
            }
            return consuming;
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (SystemClock.elapsedRealtime() < startTouch) {
                return false;
            }
            return consuming;
        }
    }
}
