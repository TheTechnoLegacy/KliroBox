package com.techno.technoui.themes.lollipop;

import android.accessibilityservice.AccessibilityService;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.app.KeyguardManager;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.graphics.Outline;
import android.graphics.PixelFormat;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewOutlineProvider;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;

import com.techno.technoui.UiNotificationListener;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.lollipop.panel.P51Rows;
import com.techno.technoui.themes.lollipop.panel.P51Shade;
import com.techno.technoui.themes.lollipop.panel.R;
import com.techno.technoui.themes.lollipop.panel.SwipeHelper;
import com.techno.technoui.themes.lollipop.panel.statusbar.ExpandableNotificationRow;
import com.techno.technoui.themes.lollipop.panel.statusbar.NotificationContentView;

import java.util.HashMap;
import java.util.HashSet;

/**
 * The 5.1 heads-up: HeadsUpNotificationView.java and the heads-up parts of BaseStatusBar and
 * PhoneStatusBar (android-5.1.1_r38). The card is the shade's own status_bar_notification_row.
 * The one difference: AOSP has a single 250dp window with a touchable region, which an app cannot
 * set, so the scrim sits in a second, non-touchable window.
 */
public final class L51Heads implements SwipeHelper.Callback {
    static final int DECAY_MS = 10000;       // heads_up_notification_decay
    static final int SENSITIVITY_MS = 700;   // heads_up_sensitivity_delay
    static final int SNOOZE_MS = 60000;      // heads_up_default_snooze_length_ms
    static final int ANIM_MS = 200;          // config_shortAnimTime

    final AccessibilityService svc;
    final WindowManager wm;
    final P51Shade shade;
    final Runnable changed;
    final float d;
    final Handler h = new Handler(Looper.getMainLooper());
    final HashMap<String, Long> snoozed = new HashMap<String, Long>();
    final HashSet<String> interrupted = new HashSet<String>();

    Root root;
    FrameLayout holder;
    View scrim;
    ExpandableNotificationRow row;
    StatusBarNotification current;

    final Runnable decay = new Runnable() {
        @Override
        public void run() {
            close();
        }
    };

    L51Heads(AccessibilityService s, P51Shade shade, Runnable changed) {
        svc = s;
        this.shade = shade;
        this.changed = changed;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        d = s.getResources().getDisplayMetrics().density;
    }

    int dp(float v) {
        return Math.round(v * d);
    }

    boolean enabled() {
        return IcsSettings.prefs(svc).getBoolean("l51_heads_up", true)
                && !"off".equals(IcsSettings.notificationsMode(svc));
    }

    /** While a notification is up it is not in the shade yet, as in BaseStatusBar.addNotification. */
    StatusBarNotification[] withoutCurrent(StatusBarNotification[] list) {
        if (current == null || list == null) {
            return list;
        }
        java.util.ArrayList<StatusBarNotification> out = new java.util.ArrayList<StatusBarNotification>();
        for (StatusBarNotification n : list) {
            if (n != null && !n.getKey().equals(current.getKey())) {
                out.add(n);
            }
        }
        return out.toArray(new StatusBarNotification[out.size()]);
    }

    // ------------------------------------------------------------------ BaseStatusBar.shouldInterrupt
    boolean shouldInterrupt(StatusBarNotification sbn) {
        Notification n = sbn.getNotification();
        if ((n.flags & 0x200) != 0) { // FLAG_GROUP_SUMMARY: 5.1 only ever got the posted child
            return false;
        }
        Long until = snoozed.get(sbn.getPackageName());
        if (until != null) {
            if (until > SystemClock.elapsedRealtime()) {
                return false;
            }
            snoozed.remove(sbn.getPackageName());
        }
        boolean high = n.priority >= Notification.PRIORITY_HIGH;
        boolean noisy = (n.defaults & (Notification.DEFAULT_SOUND | Notification.DEFAULT_VIBRATE)) != 0
                || n.sound != null || n.vibrate != null;
        high = high && (noisy || !android.text.TextUtils.isEmpty(n.tickerText));
        if (Build.VERSION.SDK_INT >= 24) {
            // since 8.0 the importance of the channel says what the priority used to
            try {
                NotificationListenerService.RankingMap map = UiNotificationListener.instance.getCurrentRanking();
                NotificationListenerService.Ranking r = new NotificationListenerService.Ranking();
                if (map != null && map.getRanking(sbn.getKey(), r)) {
                    high = r.getImportance() >= 4; // IMPORTANCE_HIGH
                }
            } catch (Throwable t) {
                // keep the 5.1 rule
            }
        }
        boolean allowed = n.extras == null || n.extras.getInt("headsup", 1) != 0; // HEADS_UP_NEVER
        boolean screenOn = ((PowerManager) svc.getSystemService(Context.POWER_SERVICE)).isInteractive();
        KeyguardManager km = (KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE);
        return (n.fullScreenIntent != null || high) && allowed && screenOn && !km.isKeyguardLocked();
    }

    // ------------------------------------------------------------------ BaseStatusBar add / update / remove
    void onPosted(StatusBarNotification sbn) {
        try {
            boolean showing = current != null && current.getKey().equals(sbn.getKey());
            // alertAgain: an ONLY_ALERT_ONCE update of one that already interrupted stays quiet
            boolean again = !interrupted.contains(sbn.getKey())
                    || (sbn.getNotification().flags & Notification.FLAG_ONLY_ALERT_ONCE) == 0;
            boolean interrupt = enabled() && shouldInterrupt(sbn);
            if (showing) {
                if (!interrupt) {
                    close(); // releaseAndClose
                    return;
                }
                current = sbn;
                if (bind(row, sbn, false) && again) {
                    resetDecay();
                }
            } else if (interrupt && again && !shade.isOpen()) {
                show(sbn);
            }
        } catch (Throwable t) {
            android.util.Log.e("p51", "heads up", t);
            removeWindows();
            current = null;
            changed.run();
        }
    }

    void onRemoved(StatusBarNotification sbn) {
        interrupted.remove(sbn.getKey());
        if (current != null && current.getKey().equals(sbn.getKey())) {
            close(); // clear()
        }
    }

    // ------------------------------------------------------------------ HeadsUpNotificationView.showNotification
    private void show(StatusBarNotification sbn) {
        removeWindows(); // a new one bumps the previous one back to the shade
        Context themed = new ContextThemeWrapper(svc, android.R.style.Theme_Material);
        root = new Root(svc);
        holder = new FrameLayout(svc);
        row = (ExpandableNotificationRow) LayoutInflater.from(themed)
                .inflate(R.layout.status_bar_notification_row, holder, false);
        row.setExpansionLogger(new ExpandableNotificationRow.ExpansionLogger() {
            @Override
            public void logNotificationExpansion(String key, boolean userAction, boolean expanded) {
            }
        }, sbn.getKey());
        if (!bind(row, sbn, true)) {
            root = null;
            holder = null;
            row = null;
            return;
        }
        row.setSystemExpanded(true);
        row.setHeadsUp(true);

        int side = dp(8); // notification_side_padding
        holder.setPadding(side, 0, side, 0);
        holder.setElevation(dp(8));
        holder.setClipChildren(false);
        holder.setClipToPadding(false);
        holder.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View v, Outline o) {
                o.setRect(v.getPaddingLeft(), v.getPaddingTop(), v.getWidth() - v.getPaddingRight(),
                        v.getHeight() - v.getPaddingBottom());
            }
        });
        holder.addView(row, new FrameLayout.LayoutParams(-1, -2));
        root.addView(holder, new FrameLayout.LayoutParams(-1, -2));
        root.setClipChildren(false);
        root.setClipToPadding(false);
        root.setPadding(0, 0, 0, dp(16)); // room for the shadow

        int flags = WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                | WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED;
        scrim = new View(svc);
        scrim.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                new int[] {0x55000000, 0x00000000})); // drawable/heads_up_scrim
        WindowManager.LayoutParams sp = new WindowManager.LayoutParams(-1, dp(250), 2032,
                flags | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE, PixelFormat.TRANSLUCENT);
        sp.gravity = Gravity.TOP;
        sp.setTitle("Heads Up scrim");
        // values-sw600dp: a 416dp column instead of the full width
        int width = svc.getResources().getConfiguration().smallestScreenWidthDp >= 600 ? dp(416) : -1;
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(width, -2, 2032,
                flags | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM
                        | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH, PixelFormat.TRANSLUCENT);
        lp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        lp.setTitle("Heads Up");
        wm.addView(scrim, sp);
        wm.addView(root, lp);

        current = sbn;
        interrupted.add(sbn.getKey());
        root.startTouch = SystemClock.elapsedRealtime() + SENSITIVITY_MS;
        enter();
        resetDecay();
        changed.run();
    }

    /** BaseStatusBar.inflateViews with isHeadsUp: the big view is headsUpContentView, mid height at most. */
    private boolean bind(ExpandableNotificationRow r, final StatusBarNotification sbn, boolean fresh) {
        NotificationContentView content = (NotificationContentView) r.findViewById(R.id.expanded);
        P51Rows rows = new P51Rows(r.getContext(), new Runnable() {
            @Override
            public void run() {
                close();
            }
        });
        View small, big = null;
        try {
            small = rows.contracted(sbn, content);
            Notification n = sbn.getNotification();
            if (n.headsUpContentView != null) {
                big = n.headsUpContentView.apply(r.getContext(), content);
            } else if (n.actions != null && n.actions.length > 0) {
                // 5.1's Builder made a heads-up view itself only for actions: the big base template
                StatusBarNotification plain = sbn.clone();
                Notification p = plain.getNotification();
                p.contentView = null;
                p.bigContentView = null;
                if (p.extras != null) {
                    p.extras.remove(Notification.EXTRA_PICTURE);
                    p.extras.remove(Notification.EXTRA_TEXT_LINES);
                    p.extras.remove(Notification.EXTRA_BIG_TEXT);
                    p.extras.remove(Notification.EXTRA_TITLE_BIG);
                    p.extras.remove(Notification.EXTRA_SUMMARY_TEXT);
                }
                big = rows.expanded(plain, content);
            }
        } catch (Throwable t) {
            android.util.Log.e("p51", "heads up row " + sbn.getPackageName(), t);
            return false;
        }
        if (!fresh) {
            content.reset(false);
        }
        content.setContractedChild(small);
        if (big != null) {
            content.setExpandedChild(big);
        }
        int min = dp(64);  // notification_min_height
        int mid = dp(128); // notification_mid_height
        r.setHeightRange(min, mid);
        r.setExpandable(big != null);
        r.setStatusBarNotification(sbn);
        final PendingIntent pi = sbn.getNotification().contentIntent;
        r.setOnClickListener(pi == null ? null : new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                close(); // NotificationClicker: releaseAndClose, then send
                try {
                    pi.send();
                } catch (Throwable t) {
                    // ignore
                }
                if ((sbn.getNotification().flags & Notification.FLAG_AUTO_CANCEL) != 0) {
                    cancel(sbn);
                }
            }
        });
        r.findViewById(R.id.veto).setVisibility(View.GONE);
        r.notifyContentUpdated();
        r.requestLayout();
        // there is no stack here to hand the row its height: give it what the stack would, after layout
        final ExpandableNotificationRow sized = r;
        r.post(new Runnable() {
            @Override
            public void run() {
                sized.setActualHeight(sized.getIntrinsicHeight(), false);
            }
        });
        return true;
    }

    private void cancel(StatusBarNotification sbn) {
        try {
            UiNotificationListener.cancel(sbn.getKey());
        } catch (Throwable t) {
            // ignore
        }
    }

    // ------------------------------------------------------------------ PhoneStatusBar
    private void resetDecay() {
        h.removeCallbacks(decay);
        if (current != null && current.isClearable()) {
            h.postDelayed(decay, DECAY_MS);
        }
    }

    /** anim/heads_up_enter: from -50% of the 250dp window with overshoot, alpha with decelerate_quad. */
    private void enter() {
        float from = -dp(125);
        for (View v : new View[] {root, scrim}) {
            v.setTranslationY(from);
            v.setAlpha(0f);
        }
        root.animate().translationY(0f).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator()).start();
        scrim.animate().translationY(0f).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator()).start();
        fade(root, 1f, new DecelerateInterpolator());
        fade(scrim, 1f, new DecelerateInterpolator());
    }

    private void fade(final View v, float to, android.animation.TimeInterpolator curve) {
        android.animation.ObjectAnimator a = android.animation.ObjectAnimator.ofFloat(v, View.ALPHA, v.getAlpha(), to);
        a.setDuration(ANIM_MS);
        a.setInterpolator(curve);
        a.start();
    }

    /** release() + scheduleHeadsUpClose(): anim/heads_up_exit, and the notification goes to the shade. */
    void close() {
        h.removeCallbacks(decay);
        if (root == null) {
            return;
        }
        final View r = root;
        final View s = scrim;
        root = null;
        scrim = null;
        holder = null;
        row = null;
        current = null;
        float to = -dp(125);
        r.animate().translationY(to).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator())
                .setListener(new AnimatorListenerAdapter() {
                    @Override
                    public void onAnimationEnd(Animator a) {
                        remove(r);
                        remove(s);
                    }
                }).start();
        s.animate().translationY(to).setDuration(ANIM_MS).setInterpolator(new OvershootInterpolator()).start();
        fade(r, 0f, new AccelerateInterpolator());
        fade(s, 0f, new AccelerateInterpolator());
        changed.run();
    }

    private void remove(View v) {
        if (v != null) {
            try {
                wm.removeViewImmediate(v);
            } catch (Throwable t) {
                // already gone
            }
        }
    }

    private void removeWindows() {
        h.removeCallbacks(decay);
        remove(root);
        remove(scrim);
        root = null;
        scrim = null;
        holder = null;
        row = null;
    }

    void detach() {
        removeWindows();
        current = null;
    }

    private void snooze() {
        if (current != null) {
            snoozed.put(current.getPackageName(), SystemClock.elapsedRealtime() + SNOOZE_MS);
        }
        close();
    }

    private void openShade() {
        if (IcsSettings.prefs(svc).getBoolean("use_notification_panel", true)) {
            shade.expand();
        } else {
            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
        }
    }

    // ------------------------------------------------------------------ SwipeHelper.Callback
    @Override
    public View getChildAtPosition(MotionEvent ev) {
        return holder;
    }

    @Override
    public View getChildContentView(View v) {
        return v;
    }

    @Override
    public boolean canChildBeDismissed(View v) {
        return true;
    }

    @Override
    public boolean isAntiFalsingNeeded() {
        return false;
    }

    @Override
    public float getFalsingThresholdFactor() {
        return 1f;
    }

    @Override
    public void onBeginDrag(View v) {
        h.removeCallbacks(decay);
    }

    /** dismiss(): a clearable one is cleared, anything else only goes back to the shade. */
    @Override
    public void onChildDismissed(View v) {
        if (v != holder || current == null) {
            return;
        }
        StatusBarNotification sbn = current;
        boolean clear = sbn.isClearable();
        removeWindows();
        current = null;
        if (clear) {
            cancel(sbn);
        }
        changed.run();
    }

    @Override
    public void onDragCancelled(View v) {
        v.setAlpha(1f);
    }

    @Override
    public void onChildSnappedBack(View v) {
        resetDecay();
    }

    @Override
    public boolean updateSwipeProgress(View v, boolean dismissable, float progress) {
        if (scrim != null) {
            scrim.setAlpha(progress);
        }
        return false;
    }

    /** HeadsUpNotificationView's touch handling: EdgeSwipeHelper first, then SwipeHelper. */
    final class Root extends FrameLayout {
        long startTouch;
        private final SwipeHelper swipe;
        private final float slop;
        private boolean consuming;
        private float firstX, firstY;

        Root(Context c) {
            super(c);
            swipe = new SwipeHelper(0, L51Heads.this, c); // SwipeHelper.X
            swipe.setMaxSwipeProgress(1f);
            slop = ViewConfiguration.get(c).getScaledTouchSlop();
        }

        private boolean edge(MotionEvent ev) {
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    firstX = ev.getRawX();
                    firstY = ev.getRawY();
                    consuming = false;
                    break;
                case MotionEvent.ACTION_MOVE:
                    float dY = ev.getRawY() - firstY;
                    float daX = Math.abs(ev.getRawX() - firstX);
                    float daY = Math.abs(dY);
                    if (!consuming && daX < daY && daY > slop) {
                        snooze();
                        if (dY > 0) {
                            openShade();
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
        public boolean onInterceptTouchEvent(MotionEvent ev) {
            if (SystemClock.elapsedRealtime() < startTouch) {
                return true;
            }
            return edge(ev) || swipe.onInterceptTouchEvent(ev) || super.onInterceptTouchEvent(ev);
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (SystemClock.elapsedRealtime() < startTouch) {
                return false;
            }
            resetDecay();
            return edge(ev) || swipe.onTouchEvent(ev) || super.onTouchEvent(ev);
        }
    }
}
