package com.techno.technoui.l51;

import android.accessibilityservice.AccessibilityService;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.animation.LayoutTransition;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.techno.technoui.UiNotificationListener;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Notification panel of AOSP 5.1: header (60dp, #384248) with time/date, quick settings container,
 * stack of Material cards (#fafafa, 2dp radius, 64dp icon slot) and the dismiss-all button.
 */
public class L51Shade extends FrameLayout implements L51Qs.Closer {
    final AccessibilityService svc;
    final WindowManager wm;
    final View scrim;
    final LinearLayout panel, stack, sysSuper;
    final android.widget.RelativeLayout header;
    final FrameLayout avatarBox, qsBox;
    final TextView ampm, batLevel;
    android.widget.RelativeLayout.LayoutParams sysSuperLp;
    final ScrollView scroll;
    final L51Qs qs;
    final TextView time, date, dateC;
    final L51Signal sig;
    final L51Battery bat;
    final ImageView settingsBtn;
    final TextView empty;
    final View dismissAll;
    boolean added, open, qsExpanded;
    float progress; // 0..1
    int panelH;
    ValueAnimator anim;
    StatusBarNotification[] list = new StatusBarNotification[0];

    public L51Shade(AccessibilityService s) {
        super(s);
        svc = s;
        wm = (WindowManager) s.getSystemService("window");
        scrim = new View(s);
        scrim.setBackgroundColor(0xff000000);
        addView(scrim, new LayoutParams(-1, -1));

        panel = new LinearLayout(s);
        panel.setOrientation(LinearLayout.VERTICAL);
        addView(panel, new LayoutParams(-1, -2, Gravity.TOP));

        // ---- header (StatusBarHeaderView, status_bar_expanded_header.xml)
        header = new android.widget.RelativeLayout(s);
        header.setBackground(new android.graphics.drawable.RippleDrawable(
                android.content.res.ColorStateList.valueOf(0x33ffffff),
                new android.graphics.drawable.ColorDrawable(0xff384248), null)); // notification_header_bg
        header.setPadding(L51Res.dp(s, 8), 0, L51Res.dp(s, 8), 0);
        header.setElevation(L51Res.dp(s, 4));
        header.setClickable(true);
        final int hh = L51Res.dp(s, 60);
        avatarBox = new FrameLayout(s);
        avatarBox.setId(0x7101);
        avatarBox.setBackground(new android.graphics.drawable.RippleDrawable(
                android.content.res.ColorStateList.valueOf(0x33ffffff), null, null));
        ImageView avatar = new ImageView(s);
        avatar.setImageDrawable(L51Res.drawable(s, "ic_qs_default_user"));
        avatar.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        FrameLayout.LayoutParams alp = new FrameLayout.LayoutParams(L51Res.dp(s, 24), L51Res.dp(s, 24), Gravity.CENTER);
        avatarBox.addView(avatar, alp);
        android.widget.RelativeLayout.LayoutParams rp = new android.widget.RelativeLayout.LayoutParams(L51Res.dp(s, 34), hh);
        rp.addRule(android.widget.RelativeLayout.ALIGN_PARENT_END);
        header.addView(avatarBox, rp);

        settingsBtn = new ImageView(s);
        settingsBtn.setId(0x7102);
        settingsBtn.setImageDrawable(L51Res.drawable(s, "ic_settings"));
        settingsBtn.setScaleType(ImageView.ScaleType.CENTER);
        settingsBtn.setBackground(new android.graphics.drawable.RippleDrawable(
                android.content.res.ColorStateList.valueOf(0x33ffffff), null, null));
        settingsBtn.setClickable(true);
        settingsBtn.setVisibility(View.INVISIBLE);
        settingsBtn.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    svc.startActivity(new Intent(android.provider.Settings.ACTION_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                } catch (Throwable t) {
                    // ignore
                }
                collapse();
            }
        });
        rp = new android.widget.RelativeLayout.LayoutParams(L51Res.dp(s, 48), hh);
        rp.addRule(android.widget.RelativeLayout.START_OF, 0x7101);
        header.addView(settingsBtn, rp);

        sysSuper = new LinearLayout(s);
        sysSuper.setId(0x7103);
        sysSuper.setPaddingRelative(0, 0, L51Res.dp(s, 4), 0);
        float d = s.getResources().getDisplayMetrics().density;
        FrameLayout sysIcons = new FrameLayout(s);
        LinearLayout row = new LinearLayout(s);
        row.setGravity(Gravity.CENTER_VERTICAL);
        sig = new L51Signal(s);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-2, -2);
        slp.setMarginStart(Math.round(2.5f * d));
        row.addView(sig, slp);
        bat = new L51Battery(s);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(Math.round(9.5f * d), Math.round(14.5f * d));
        row.addView(bat, blp);
        sysIcons.addView(row, new FrameLayout.LayoutParams(-2, L51Res.dp(s, 25), Gravity.CENTER_VERTICAL));
        sysSuper.addView(sysIcons, new LinearLayout.LayoutParams(-2, -2, Gravity.CENTER_VERTICAL));
        batLevel = new TextView(s);
        batLevel.setTextColor(Color.WHITE);
        batLevel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
        batLevel.setPaddingRelative(0, 0, L51Res.dp(s, 2), 0);
        batLevel.setVisibility(GONE);
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(-2, -2, Gravity.CENTER_VERTICAL);
        bl.setMarginStart(L51Res.dp(s, 6));
        sysSuper.addView(batLevel, bl);
        rp = new android.widget.RelativeLayout.LayoutParams(-2, hh);
        rp.addRule(android.widget.RelativeLayout.START_OF, 0x7101);
        rp.setMarginStart(L51Res.dp(s, 16));
        header.addView(sysSuper, rp);
        sysSuperLp = rp;

        // date (bottom aligned, 10dp bottom margin) and split clock above it
        date = new TextView(s);
        date.setId(0x7104);
        date.setTextColor(0xb2ffffff);
        date.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        date.setSingleLine(true);
        rp = new android.widget.RelativeLayout.LayoutParams(-2, -2);
        rp.addRule(android.widget.RelativeLayout.ALIGN_PARENT_BOTTOM);
        rp.setMarginStart(L51Res.dp(s, 16));
        rp.bottomMargin = L51Res.dp(s, 10);
        header.addView(date, rp);
        // date_collapsed (abbrev_wday_month_day_no_year_alarm) crossfades with date_expanded
        dateC = new TextView(s);
        dateC.setTextColor(0xb2ffffff);
        dateC.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        dateC.setSingleLine(true);
        android.widget.RelativeLayout.LayoutParams rc = new android.widget.RelativeLayout.LayoutParams(-2, -2);
        rc.addRule(android.widget.RelativeLayout.ALIGN_PARENT_BOTTOM);
        rc.setMarginStart(L51Res.dp(s, 16));
        rc.bottomMargin = L51Res.dp(s, 10);
        header.addView(dateC, rc);
        LinearLayout clk = new LinearLayout(s);
        clk.setOrientation(LinearLayout.HORIZONTAL);
        clk.setGravity(Gravity.BOTTOM);
        time = new TextView(s);
        time.setTextColor(Color.WHITE);
        time.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        time.setSingleLine(true);
        ampm = new TextView(s);
        ampm.setTextColor(Color.WHITE);
        ampm.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        ampm.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        ampm.setSingleLine(true);
        clk.addView(time, new LinearLayout.LayoutParams(-2, -2));
        clk.addView(ampm, new LinearLayout.LayoutParams(-2, -2));
        rp = new android.widget.RelativeLayout.LayoutParams(-2, -2);
        rp.addRule(android.widget.RelativeLayout.ABOVE, 0x7104);
        rp.setMarginStart(L51Res.dp(s, 16));
        header.addView(clk, rp);
        header.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                setQsExpanded(!qsExpanded);
            }
        });
        panel.addView(header, new LinearLayout.LayoutParams(-1, hh));
        // ---- QS container (qs_panel.xml): system_primary_color, 2dp radius, 8dp padding, 2dp elevation
        qs = new L51Qs(s, this);
        qsBox = new FrameLayout(s);
        GradientDrawable qbg = new GradientDrawable();
        qbg.setColor(0xff263238);
        qbg.setCornerRadius(L51Res.dp(s, 2));
        qsBox.setBackground(qbg);
        qsBox.setPadding(0, L51Res.dp(s, 8), 0, L51Res.dp(s, 8));
        qsBox.setElevation(L51Res.dp(s, 2));
        qsBox.addView(qs, new FrameLayout.LayoutParams(-1, -2));
        qsBox.setVisibility(GONE);
        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(-1, -2);
        qlp.setMargins(L51Res.dp(s, 8), 0, L51Res.dp(s, 8), 0);
        panel.addView(qsBox, qlp);

        // ---- notification stack
        scroll = new ScrollView(s);
        scroll.setOverScrollMode(OVER_SCROLL_NEVER);
        scroll.setVerticalScrollBarEnabled(false);
        stack = new LinearLayout(s);
        LayoutTransition lt = new LayoutTransition();
        lt.disableTransitionType(LayoutTransition.APPEARING);
        lt.disableTransitionType(LayoutTransition.DISAPPEARING);
        lt.disableTransitionType(LayoutTransition.CHANGE_APPEARING);
        lt.disableTransitionType(LayoutTransition.CHANGING);
        lt.setDuration(LayoutTransition.CHANGE_DISAPPEARING, 360);
        lt.setStartDelay(LayoutTransition.CHANGE_DISAPPEARING, 0);
        lt.setInterpolator(LayoutTransition.CHANGE_DISAPPEARING, AnimationUtils.loadInterpolator(s, android.R.interpolator.fast_out_slow_in));
        stack.setLayoutTransition(lt);
        stack.setOrientation(LinearLayout.VERTICAL);
        int side = L51Res.dp(s, 8);
        stack.setPadding(side, side, side, side); // notifications_top_padding / notification_side_padding
        stack.setClipChildren(false);
        scroll.setClipChildren(false);
        scroll.setClipToPadding(false);
        scroll.addView(stack, new FrameLayout.LayoutParams(-1, -2));
        empty = new TextView(s);
        empty.setText("No notifications");
        empty.setTextColor(0xb2ffffff);
        empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        empty.setGravity(Gravity.CENTER);
        dismissAll = new DismissButton(s);
        dismissAll.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                clearAll();
            }
        });
        panel.addView(scroll, new LinearLayout.LayoutParams(-1, -2));
        setQsFraction(0f);
        setClipChildren(false);
    }

    /** 48dp "dismiss all" button (dismiss_all_shape). */
    final class DismissButton extends ImageView {
        DismissButton(Context c) {
            super(c);
            setImageDrawable(L51Res.drawable(c, "dismiss_all_shape"));
            setScaleType(ScaleType.CENTER);
            setBackground(new L51Ripple(L51Res.dp(c, 95)));
            setClickable(true);
            setContentDescription("Clear all notifications");
        }
    }

    // ------------------------------------------------------------------ data
    public void setNotifications(StatusBarNotification[] n) {
        list = n == null ? new StatusBarNotification[0] : n;
        if (added) {
            rebuild();
        }
    }

    final java.util.HashSet<String> known = new java.util.HashSet<String>();

    void rebuild() {
        final boolean live = open && progress >= 1f;
        stack.removeAllViews();
        int n = 0;
        boolean clearable = false;
        java.util.HashSet<String> newKeys = new java.util.HashSet<String>();
        for (int i = list.length - 1; i >= 0; i--) {
            StatusBarNotification sbn = list[i];
            if (sbn == null) {
                continue;
            }
            L51Card card = new L51Card(svc, sbn, cardHost, n == 0);
            stack.addView(card, cardLp());
            if (live && !known.contains(sbn.getKey())) {
                // appear: 464ms fast_out_slow_in fade + slide-in from the top
                card.setAlpha(0f);
                card.setScaleY(0.9f);
                card.setPivotY(0f);
                card.animate().alpha(1f).scaleY(1f).setDuration(464)
                        .setInterpolator(AnimationUtils.loadInterpolator(svc, android.R.interpolator.fast_out_slow_in)).start();
            }
            newKeys.add(sbn.getKey());
            n++;
            if (sbn.isClearable()) {
                clearable = true;
            }
        }
        known.clear();
        known.addAll(newKeys);
        if (n == 0) {
            stack.addView(empty, new LinearLayout.LayoutParams(-1, L51Res.dp(svc, 96)));
        } else if (clearable) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(L51Res.dp(svc, 48), L51Res.dp(svc, 48));
            lp.gravity = Gravity.END;
            stack.addView(dismissAll, lp);
        }
    }

    LinearLayout.LayoutParams cardLp() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = L51Res.dp(svc, 4); // notification_padding
        return lp;
    }

    final L51Card.Host cardHost = new L51Card.Host() {
        @Override
        public void onDismissed(L51Card c) {
            try {
                UiNotificationListener.cancel(c.sbn.getKey());
            } catch (Throwable t) {
                // ignore
            }
            stack.removeView(c); // LayoutTransition animates the reflow of the rest
            if (stack.getChildCount() == 0 || (stack.getChildCount() == 1 && stack.getChildAt(0) == dismissAll)) {
                rebuild();
            }
        }

        @Override
        public void close() {
            L51Shade.this.close();
        }

        @Override
        public void onHeightChanged(L51Card c) {
            measureAndPlace();
        }

        @Override
        public void onSwipeState(boolean swiping) {
            scroll.requestDisallowInterceptTouchEvent(swiping);
        }
    };

    /** NotificationStackScrollLayout dismiss-all: staggered cascade, then the shade collapses. */
    void clearAll() {
        long delay = 0, step = 140;
        boolean any = false;
        for (int i = 0; i < stack.getChildCount(); i++) {
            View v = stack.getChildAt(i);
            if (v instanceof L51Card && ((L51Card) v).sbn.isClearable()) {
                ((L51Card) v).dismiss(0, 180 + delay, true, 260);
                delay += step;
                step = Math.max(50, step - 10);
                any = true;
            }
        }
        postDelayed(new Runnable() {
            @Override
            public void run() {
                collapse();
            }
        }, any ? 180 + delay + 260 : 0);
    }

    CharSequence appLabel(String pkg) {
        try {
            return svc.getPackageManager().getApplicationLabel(svc.getPackageManager().getApplicationInfo(pkg, 0));
        } catch (Throwable t) {
            return pkg;
        }
    }

    Drawable largeIcon(Context c, Notification nt) {
        try {
            Icon i = nt.getLargeIcon();
            if (i != null) {
                return i.loadDrawable(c);
            }
        } catch (Throwable t) {
            // ignore
        }
        return null;
    }

    Drawable smallIcon(Context c, StatusBarNotification sbn) {
        try {
            Icon i = sbn.getNotification().getSmallIcon();
            if (i != null) {
                return i.loadDrawable(svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY));
            }
        } catch (Throwable t) {
            // ignore
        }
        return null;
    }

    // ------------------------------------------------------------------ geometry / gestures
    void updateHeader() {
        boolean is24 = DateFormat.is24HourFormat(svc);
        Date now = new Date();
        time.setText(new SimpleDateFormat(is24 ? "HH:mm" : "h:mm", Locale.getDefault()).format(now));
        ampm.setText(is24 ? "" : new SimpleDateFormat(" a", Locale.getDefault()).format(now));
        date.setText(new SimpleDateFormat(DateFormat.getBestDateTimePattern(Locale.getDefault(), "eeeeMMMMd"), Locale.getDefault()).format(now));
        dateC.setText(new SimpleDateFormat(DateFormat.getBestDateTimePattern(Locale.getDefault(), "EEEMMMd"), Locale.getDefault()).format(now));
        try {
            android.content.Intent b = svc.registerReceiver(null, new android.content.IntentFilter(Intent.ACTION_BATTERY_CHANGED));
            if (b != null) {
                batLevel.setText((int) (100f * b.getIntExtra("level", 0) / Math.max(1, b.getIntExtra("scale", 100))) + "%");
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    ValueAnimator qsAnim;
    float qsT;
    int qsH;

    void setQsExpanded(boolean e) {
        qsExpanded = e;
        if (qsAnim != null) {
            qsAnim.cancel();
        }
        if (qsBox == null || !added) {
            setQsFraction(e ? 1f : 0f);
            return;
        }
        if (e) {
            qsBox.setVisibility(VISIBLE);
            qs.measure(MeasureSpec.makeMeasureSpec(Math.max(1, getWidth() - 2 * L51Res.dp(svc, 8)), MeasureSpec.EXACTLY), MeasureSpec.UNSPECIFIED);
            qsH = qs.getMeasuredHeight() + 2 * L51Res.dp(svc, 8);
        }
        qsAnim = ValueAnimator.ofFloat(qsT, e ? 1f : 0f);
        qsAnim.setDuration(400);
        qsAnim.setInterpolator(AnimationUtils.loadInterpolator(svc, android.R.interpolator.fast_out_slow_in));
        qsAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator a) {
                setQsFraction((Float) a.getAnimatedValue());
            }
        });
        qsAnim.start();
    }

    /** StatusBarHeaderView.setExpansion / QSPanel reveal: everything is a function of t. */
    void setQsFraction(float t) {
        qsT = t;
        int h = L51Res.dp(svc, 60) + Math.round(L51Res.dp(svc, 56) * t);
        header.getLayoutParams().height = h;
        android.view.ViewGroup.LayoutParams hl;
        for (int i = 0; i < header.getChildCount(); i++) {
            View c = header.getChildAt(i);
            if (c == avatarBox || c == settingsBtn) {
                c.getLayoutParams().height = c == avatarBox ? h : h;
            }
        }
        ((android.widget.RelativeLayout.LayoutParams) avatarBox.getLayoutParams()).width = L51Res.dp(svc, 34) + Math.round(L51Res.dp(svc, 14) * t);
        sysSuper.getLayoutParams().height = L51Res.dp(svc, 60);
        sysSuperLp.removeRule(android.widget.RelativeLayout.START_OF);
        sysSuperLp.addRule(android.widget.RelativeLayout.START_OF, t > 0.5f ? 0x7102 : 0x7101);
        settingsBtn.setVisibility(t > 0f ? VISIBLE : INVISIBLE);
        settingsBtn.setAlpha(t);
        settingsBtn.setRotation(90f * (1f - t));
        settingsBtn.setTranslationX(L51Res.dp(svc, 48) * (1f - t) * 0.5f);
        batLevel.setVisibility(t > 0f ? VISIBLE : GONE);
        batLevel.setAlpha(t);
        time.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f);
        View clkv = (View) time.getParent();
        clkv.setPivotX(0f);
        clkv.setPivotY(clkv.getHeight() > 0 ? clkv.getHeight() : L51Res.dp(svc, 24));
        float sc = 0.7f + 0.3f * t;
        clkv.setScaleX(sc);
        clkv.setScaleY(sc);
        date.setAlpha(t);
        dateC.setAlpha(1f - t);
        if (qsBox != null) {
            if (qsH == 0 && t >= 1f) {
                qs.measure(MeasureSpec.makeMeasureSpec(Math.max(1, getWidth() - 2 * L51Res.dp(svc, 8)), MeasureSpec.EXACTLY), MeasureSpec.UNSPECIFIED);
                qsH = qs.getMeasuredHeight() + 2 * L51Res.dp(svc, 8);
            }
            qsBox.setVisibility(t > 0f ? VISIBLE : GONE);
            if (t >= 1f) {
                qsBox.getLayoutParams().height = -2;
                qs.setTranslationY(0f);
            } else if (qsH > 0) {
                qsBox.getLayoutParams().height = Math.round(qsH * t);
                qs.setTranslationY(-(1f - t) * qsH);
            }
            qsBox.setAlpha(t);
        }
        header.requestLayout();
        panel.requestLayout();
        measureAndPlace();
    }

    int maxPanelHeight() {
        return getResources().getDisplayMetrics().heightPixels - L51Res.dp(svc, 25);
    }

    void measureAndPlace() {
        panel.post(new Runnable() {
            @Override
            public void run() {
                panelH = panel.getHeight();
                apply();
            }
        });
    }

    /** NotificationPanelView.setExpandedHeight: clip to E, units ride the pull edge until they reach home. */
    void apply() {
        scrim.setAlpha(0.62f * progress);
        panel.setTranslationY(0f);
        int w = getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels;
        int full = Math.max(panelH, 1);
        float e = progress * full;
        if (progress >= 1f) {
            panel.setClipBounds(null);
            resetRiders();
            return;
        }
        panel.setClipBounds(new android.graphics.Rect(0, 0, w, Math.round(e)));
        ride(header, header.getBottom(), e);
        if (qsBox.getVisibility() == VISIBLE) {
            ride(qsBox, qsBox.getBottom(), e);
        }
        int base = scroll.getTop() - scroll.getScrollY();
        for (int i = 0; i < stack.getChildCount(); i++) {
            View c = stack.getChildAt(i);
            ride(c, base + stack.getTop() + c.getBottom(), e);
        }
    }

    void ride(View v, int homeBottom, float e) {
        v.setTranslationY(Math.min(0f, e - homeBottom));
    }

    void resetRiders() {
        header.setTranslationY(0f);
        qsBox.setTranslationY(0f);
        for (int i = 0; i < stack.getChildCount(); i++) {
            stack.getChildAt(i).setTranslationY(0f);
        }
    }

    /** Called while the finger drags the status bar: progress derived from distance. */
    public void dragStart() {
        if (!added) {
            if (anim != null) {
                anim.cancel();
            }
            updateHeader();
            rebuild();
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-1, -1, 2032, 0x1000328 | 0x1000000, -3);
            lp.gravity = Gravity.TOP;
            lp.windowAnimations = 0x01030000;
            lp.setTitle("L51Shade");
            wm.addView(this, lp);
            added = true;
            progress = 0f;
            scroll.getLayoutParams().height = -2;
            post(new Runnable() {
                @Override
                public void run() {
                    int max = maxPanelHeight();
                    panel.measure(MeasureSpec.makeMeasureSpec(getWidth(), MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(max, MeasureSpec.AT_MOST));
                    panelH = panel.getMeasuredHeight();
                    int over = panelH - max;
                    if (over > 0) {
                        scroll.getLayoutParams().height = scroll.getMeasuredHeight() - over;
                        panel.requestLayout();
                    }
                    apply();
                }
            });
            apply();
        }
    }

    public void dragTo(float rawY) {
        if (!added) {
            dragStart();
        }
        float h = Math.max(panelH, getResources().getDisplayMetrics().heightPixels / 3f);
        progress = Math.max(0f, Math.min(1f, (rawY - L51Res.dp(svc, 25)) / h + 0.0f));
        apply();
    }

    public void dragEnd(float vy) {
        boolean o = vy > 800 || (vy > -800 && progress > 0.35f);
        animateTo(o ? 1f : 0f);
    }

    public boolean isOpen() {
        return added && open;
    }

    public void expand() {
        dragStart();
        animateTo(1f);
    }

    @Override
    public void close() {
        collapse();
    }

    public void collapse() {
        if (added) {
            animateTo(0f);
        }
    }

    void animateTo(final float to) {
        if (anim != null) {
            anim.cancel();
        }
        anim = ValueAnimator.ofFloat(progress, to);
        anim.setDuration(Math.max(150, (long) (Math.abs(to - progress) * (to > progress ? 360 : 300))));
        anim.setInterpolator(AnimationUtils.loadInterpolator(svc, to > progress ? android.R.interpolator.fast_out_slow_in : android.R.interpolator.fast_out_linear_in));
        anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator a) {
                progress = (Float) a.getAnimatedValue();
                apply();
            }
        });
        anim.addListener(new AnimatorListenerAdapter() {
            boolean cancelled;

            @Override
            public void onAnimationCancel(Animator a) {
                cancelled = true;
            }

            @Override
            public void onAnimationEnd(Animator a) {
                if (cancelled) {
                    return;
                }
                open = to >= 1f;
                if (to <= 0f) {
                    detach();
                }
            }
        });
        anim.start();
    }

    public void detach() {
        if (added) {
            try {
                wm.removeViewImmediate(this);
            } catch (Throwable t) {
                // ignore
            }
            added = false;
            open = false;
            progress = 0f;
            if (qsExpanded) {
                setQsExpanded(false);
            }
        }
    }

    float downY, lastY;
    VelocityTracker vtr;

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        int slop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        switch (e.getAction()) {
            case MotionEvent.ACTION_DOWN:
                downY = lastY = e.getRawY();
                return false;
            case MotionEvent.ACTION_MOVE:
                if (open && downY - e.getRawY() > slop * 2 && !scroll.canScrollVertically(1) || (open && e.getRawY() > panelH && downY - e.getRawY() > slop)) {
                    vtr = VelocityTracker.obtain();
                    return true;
                }
                return false;
            default:
                return false;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (vtr == null && e.getAction() == MotionEvent.ACTION_DOWN) {
            return true;
        }
        if (vtr == null && e.getAction() == MotionEvent.ACTION_UP && open && e.getRawY() > panelH) {
            collapse(); // tap on the scrim
            return true;
        }
        if (vtr != null) {
            vtr.addMovement(e);
            switch (e.getAction()) {
                case MotionEvent.ACTION_MOVE:
                    progress = Math.max(0f, Math.min(1f, 1f - (downY - e.getRawY()) / Math.max(panelH, 1)));
                    apply();
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    vtr.computeCurrentVelocity(1000);
                    float vy = vtr.getYVelocity();
                    vtr.recycle();
                    vtr = null;
                    animateTo(vy < -800 || (vy < 800 && progress < 0.65f) ? 0f : 1f);
                    return true;
                default:
                    return true;
            }
        }
        return true;
    }
}
