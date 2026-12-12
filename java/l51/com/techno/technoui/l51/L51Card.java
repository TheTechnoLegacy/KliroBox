package com.techno.technoui.l51;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RemoteViews;
import android.widget.TextView;

import java.util.Date;

/**
 * ExpandableNotificationRow of AOSP 5.1: #fafafa 2dp card with ripple, collapsed 64dp content view and big content
 * view built like Notification.Builder's material templates (base / big text / inbox / big picture / actions).
 */
public class L51Card extends ViewGroup {
    public interface Host {
        void onDismissed(L51Card c);

        void close();

        void onHeightChanged(L51Card c);

        void onSwipeState(boolean swiping);
    }

    static final int ESCAPE_MIN = 200, ESCAPE_MAX = 400, SNAP = 150, EXPAND_MS = 360;
    static final int TEXT1 = 0xde000000, TEXT2 = 0x8a000000, DIVIDER = 0x29000000, RIPPLE = 0x1f000000;

    final StatusBarNotification sbn;
    final Host host;
    final Context ctx; // service context
    View small, big;
    boolean expandable, expanded, userExpanded;
    int smallH, bigH;
    float curH;
    ValueAnimator heightAnim;
    final Interpolator fastOutSlowIn, fastOutLinearIn;

    // swipe
    float downX, downY, vx;
    boolean swiping, dragExpand;
    VelocityTracker vt;

    public L51Card(Context c, StatusBarNotification n, Host h, boolean topCard) {
        super(c);
        ctx = c;
        sbn = n;
        host = h;
        fastOutSlowIn = AnimationUtils.loadInterpolator(c, android.R.interpolator.fast_out_slow_in);
        fastOutLinearIn = AnimationUtils.loadInterpolator(c, android.R.interpolator.fast_out_linear_in);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xfffafafa); // notification_material_background_color
        bg.setCornerRadius(L51Res.dp(c, 2));
        setBackground(new RippleDrawable(ColorStateList.valueOf(RIPPLE), bg, null));
        setClickable(true);
        setClipChildren(true);
        smallH = L51Res.dp(c, 64);
        Notification nt = n.getNotification();
        try {
            small = build(false);
            big = build(true);
        } catch (Throwable t) {
            small = fallback();
            big = null;
        }
        if (small == null) {
            small = fallback();
        }
        addView(small);
        expandable = big != null;
        if (expandable) {
            addView(big);
            big.setAlpha(0f);
        }
        setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                fire(sbn.getNotification().contentIntent, true);
            }
        });
        setOnLongClickListener(null);
        userExpanded = false;
        expanded = topCard && expandable; // first notification starts expanded
        curH = -1;
    }

    // ------------------------------------------------------------------ content
    View fallback() {
        TextView t = new TextView(ctx);
        t.setText(appLabel());
        t.setTextColor(TEXT1);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(L51Res.dp(ctx, 64), 0, L51Res.dp(ctx, 8), 0);
        return t;
    }

    CharSequence appLabel() {
        try {
            return ctx.getPackageManager().getApplicationLabel(ctx.getPackageManager().getApplicationInfo(sbn.getPackageName(), 0));
        } catch (Throwable t) {
            return sbn.getPackageName();
        }
    }

    Context pkgContext() {
        try {
            return ctx.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY | Context.CONTEXT_INCLUDE_CODE);
        } catch (Throwable t) {
            return ctx;
        }
    }

    TextView tv(float sp, int color, boolean single) {
        TextView t = new TextView(ctx);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        if (single) {
            t.setSingleLine(true);
            t.setEllipsize(TextUtils.TruncateAt.END);
        }
        return t;
    }

    View build(boolean bigVariant) {
        Notification nt = sbn.getNotification();
        Bundle ex = nt.extras;
        // custom RemoteViews (apps that supply their own layout) are used as-is
        RemoteViews rv = bigVariant ? nt.bigContentView : nt.contentView;
        boolean custom = nt.contentView != null && ex.getString("android.template") == null;
        if (custom) {
            if (rv == null) {
                return null;
            }
            try {
                View v = rv.apply(pkgContext(), this);
                FrameLayout f = new FrameLayout(ctx);
                f.addView(v, new FrameLayout.LayoutParams(-1, -2));
                return f;
            } catch (Throwable t) {
                return bigVariant ? null : null;
            }
        }
        String template = ex.getString("android.template", "");
        boolean isBigText = template.endsWith("BigTextStyle");
        boolean isInbox = template.endsWith("InboxStyle");
        boolean isPicture = template.endsWith("BigPictureStyle");
        boolean hasActions = nt.actions != null && nt.actions.length > 0;
        if (bigVariant && !(isBigText || isInbox || isPicture || hasActions)) {
            return null;
        }
        CharSequence title = ex.getCharSequence(Notification.EXTRA_TITLE);
        CharSequence text = ex.getCharSequence(Notification.EXTRA_TEXT);
        CharSequence sub = ex.getCharSequence(Notification.EXTRA_SUB_TEXT);
        CharSequence info = ex.getCharSequence(Notification.EXTRA_INFO_TEXT);
        CharSequence summary = ex.getCharSequence(Notification.EXTRA_SUMMARY_TEXT);
        if (bigVariant) {
            CharSequence bt = ex.getCharSequence(Notification.EXTRA_TITLE_BIG);
            if (bt != null) {
                title = bt;
            }
        }
        if (title == null) {
            title = appLabel();
        }
        int number = nt.number;
        boolean hasProgress = (bigVariant ? !isBigText || true : true) && ex.getInt(Notification.EXTRA_PROGRESS_MAX, 0) != 0
                || ex.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE, false);

        final int dp64 = L51Res.dp(ctx, 64);
        FrameLayout root = new FrameLayout(ctx);

        // ---- icon group: 64dp slot, 12dp margins
        FrameLayout iconGroup = new FrameLayout(ctx);
        ImageView icon = new ImageView(ctx);
        icon.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        FrameLayout.LayoutParams ilp = new FrameLayout.LayoutParams(dp64, dp64);
        ilp.setMargins(L51Res.dp(ctx, 12), L51Res.dp(ctx, 12), L51Res.dp(ctx, 12), L51Res.dp(ctx, 12));
        iconGroup.addView(icon, new FrameLayout.LayoutParams(-1, -1));
        ((FrameLayout.LayoutParams) icon.getLayoutParams()).setMargins(L51Res.dp(ctx, 12), L51Res.dp(ctx, 12), L51Res.dp(ctx, 12), L51Res.dp(ctx, 12));
        Drawable largeIcon = null;
        try {
            Icon li = nt.getLargeIcon();
            if (li != null) {
                largeIcon = li.loadDrawable(ctx);
            }
        } catch (Throwable t) {
            // ignore
        }
        Drawable small = smallIconDrawable();
        if (largeIcon != null) {
            icon.setImageDrawable(largeIcon);
            ImageView right = new ImageView(ctx);
            right.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            int p3 = L51Res.dp(ctx, 3);
            right.setPadding(p3, p3, p3, p3);
            GradientDrawable rbg = new GradientDrawable();
            rbg.setShape(GradientDrawable.OVAL);
            rbg.setColor(nt.color != 0 ? nt.color : 0xff9e9e9e);
            right.setBackground(rbg);
            if (small != null) {
                small.mutate().setColorFilter(0xffffffff, PorterDuff.Mode.SRC_ATOP);
                right.setImageDrawable(small);
            }
            FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(L51Res.dp(ctx, 16), L51Res.dp(ctx, 16), Gravity.END | Gravity.BOTTOM);
            rlp.setMarginEnd(L51Res.dp(ctx, 8));
            rlp.bottomMargin = L51Res.dp(ctx, 8);
            iconGroup.addView(right, rlp);
        } else {
            GradientDrawable circle = new GradientDrawable();
            circle.setShape(GradientDrawable.OVAL);
            circle.setColor(nt.color != 0 ? nt.color : 0xff9e9e9e); // notification_icon_bg_color
            icon.setBackground(circle);
            int p = L51Res.dp(ctx, 11); // notification_large_icon_circle_padding
            icon.setPadding(p, p, p, p);
            if (small != null) {
                small.mutate().setColorFilter(0xffffffff, PorterDuff.Mode.SRC_ATOP);
                icon.setImageDrawable(small);
            }
        }

        // ---- main column
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setMinimumHeight(dp64);
        boolean line2 = sub != null && text != null || (sub == null && hasProgress);
        boolean line3 = text != null || info != null || number > 0;
        boolean threeLines = line2 && line3;
        // line1
        LinearLayout l1 = new LinearLayout(ctx);
        l1.setPadding(0, L51Res.dp(ctx, threeLines ? 4 : 10), 0, 0);
        l1.setPaddingRelative(0, L51Res.dp(ctx, threeLines ? 4 : 10), 0, 0);
        TextView t1 = tv(16f, TEXT1, true);
        t1.setText(title);
        l1.addView(t1, new LinearLayout.LayoutParams(0, -2, 1f));
        if (nt.when != 0 && ex.getBoolean(Notification.EXTRA_SHOW_WHEN, true)) {
            TextView time = tv(12f, TEXT2, true);
            time.setPaddingRelative(L51Res.dp(ctx, 8), 0, 0, 0);
            time.setGravity(Gravity.CENTER);
            time.setText(formatTime(nt.when));
            l1.addView(time, new LinearLayout.LayoutParams(-2, -2));
        }
        LinearLayout.LayoutParams l1lp = new LinearLayout.LayoutParams(-1, -2);
        l1lp.setMarginEnd(L51Res.dp(ctx, 8));
        col.addView(l1, l1lp);
        // line2: sub text case shows the content text here; or progress
        if (sub != null && text != null) {
            TextView t2 = tv(12f, TEXT2, true);
            t2.setText(text);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMarginEnd(L51Res.dp(ctx, 8));
            lp.topMargin = -L51Res.dp(ctx, 1);
            lp.bottomMargin = -L51Res.dp(ctx, 1);
            col.addView(t2, lp);
        } else if (sub == null && hasProgress) {
            ProgressBar pb = new ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal);
            pb.setMax(ex.getInt(Notification.EXTRA_PROGRESS_MAX, 0));
            pb.setProgress(ex.getInt(Notification.EXTRA_PROGRESS, 0));
            pb.setIndeterminate(ex.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE, false));
            pb.setProgressBackgroundTintList(ColorStateList.valueOf(TEXT2));
            int accent = nt.color != 0 ? nt.color : 0xff009688;
            pb.setProgressTintList(ColorStateList.valueOf(accent));
            pb.setIndeterminateTintList(ColorStateList.valueOf(accent));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, L51Res.dp(ctx, 15));
            lp.setMarginEnd(L51Res.dp(ctx, 8));
            col.addView(pb, lp);
        }
        // body for the big variants
        CharSequence line3Text = sub != null ? sub : text;
        if (bigVariant && isBigText) {
            CharSequence bigText = ex.getCharSequence(Notification.EXTRA_BIG_TEXT);
            if (bigText == null) {
                bigText = text;
            }
            TextView bt = tv(14f, TEXT2, false);
            bt.setText(bigText);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMarginEnd(L51Res.dp(ctx, 8));
            lp.bottomMargin = L51Res.dp(ctx, 10);
            col.addView(bt, lp);
            line3Text = summary;
        } else if (bigVariant && isInbox) {
            CharSequence[] lines = ex.getCharSequenceArray(Notification.EXTRA_TEXT_LINES);
            int n = lines == null ? 0 : Math.min(5, lines.length);
            for (int i = 0; i < n; i++) {
                TextView it = tv(14f, TEXT2, true);
                it.setText(lines[i]);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
                lp.setMarginEnd(L51Res.dp(ctx, 8));
                col.addView(it, lp);
            }
            line3Text = summary;
        } else if (bigVariant && isPicture) {
            line3Text = summary;
        }
        // line3: content text / summary + info
        boolean showLine3 = !(bigVariant && (isBigText || isInbox || isPicture)) ? line3 : (line3Text != null || info != null || number > 0);
        if (showLine3 && !(sub != null && text != null && !bigVariant && false)) {
            LinearLayout l3 = new LinearLayout(ctx);
            l3.setGravity(Gravity.CENTER_VERTICAL);
            TextView t3 = tv(14f, TEXT2, true);
            t3.setText(line3Text != null ? line3Text : text);
            l3.addView(t3, new LinearLayout.LayoutParams(0, -2, 1f));
            CharSequence infoStr = info != null ? info : (number > 0 ? String.valueOf(number) : null);
            if (infoStr != null) {
                TextView ti = tv(12f, TEXT2, true);
                ti.setGravity(Gravity.CENTER);
                ti.setPaddingRelative(L51Res.dp(ctx, 8), 0, 0, 0);
                ti.setText(infoStr);
                l3.addView(ti, new LinearLayout.LayoutParams(-2, -2));
            }
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMarginEnd(L51Res.dp(ctx, 8));
            if (bigVariant && isBigText) {
                lp.topMargin = L51Res.dp(ctx, 8);
                lp.bottomMargin = L51Res.dp(ctx, 10);
            }
            col.addView(l3, lp);
        }
        // actions (big only)
        if (bigVariant && hasActions) {
            View div = new View(ctx);
            div.setBackgroundColor(DIVIDER);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(-1, L51Res.dp(ctx, 1));
            dlp.topMargin = L51Res.dp(ctx, 10);
            col.addView(div, dlp);
            LinearLayout acts = new LinearLayout(ctx);
            int n = Math.min(3, nt.actions.length);
            for (int i = 0; i < n; i++) {
                final Notification.Action a = nt.actions[i];
                TextView b = tv(13f, TEXT2, true);
                b.setText(a.title);
                b.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                b.setPaddingRelative(L51Res.dp(ctx, 8), 0, 0, 0);
                b.setBackground(new RippleDrawable(ColorStateList.valueOf(RIPPLE), null, new ColorDrawable(0xffffffff)));
                b.setClickable(true);
                try {
                    Icon ai = a.getIcon();
                    Drawable ad = ai == null ? null : ai.loadDrawable(pkgContext());
                    if (ad != null) {
                        ad.mutate().setColorFilter(TEXT2, PorterDuff.Mode.MULTIPLY);
                        ad.setBounds(0, 0, L51Res.dp(ctx, 24), L51Res.dp(ctx, 24));
                        b.setCompoundDrawablesRelative(ad, null, null, null);
                        b.setCompoundDrawablePadding(L51Res.dp(ctx, 8));
                    }
                } catch (Throwable t) {
                    // no icon
                }
                b.setOnClickListener(new OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        fire(a.actionIntent, false);
                    }
                });
                acts.addView(b, new LinearLayout.LayoutParams(0, L51Res.dp(ctx, 48), 1f));
            }
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(-1, -2);
            alp.setMarginStart(-L51Res.dp(ctx, 8));
            alp.bottomMargin = L51Res.dp(ctx, 8);
            col.addView(acts, alp);
        }
        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(-1, -2, Gravity.TOP);
        clp.setMarginStart(dp64);
        if (bigVariant && isPicture) {
            Bitmap pic = null;
            try {
                pic = (Bitmap) ex.getParcelable(Notification.EXTRA_PICTURE);
            } catch (Throwable t) {
                // ignore
            }
            FrameLayout pf = new FrameLayout(ctx);
            ImageView pv = new ImageView(ctx);
            pv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            pv.setImageBitmap(pic);
            FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(-1, L51Res.dp(ctx, 192), Gravity.BOTTOM);
            plp.topMargin = dp64;
            pf.addView(pv, plp);
            View shadow = new View(ctx);
            GradientDrawable sh = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[] {0x33000000, 0});
            shadow.setBackground(sh);
            FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(-1, L51Res.dp(ctx, 6));
            slp.topMargin = dp64;
            pf.addView(shadow, slp);
            pf.addView(iconGroup, new FrameLayout.LayoutParams(dp64, dp64));
            // header (title/time/text) occupies the top 64dp
            FrameLayout.LayoutParams hlp = new FrameLayout.LayoutParams(-1, dp64, Gravity.TOP);
            hlp.setMarginStart(dp64);
            col.setMinimumHeight(dp64);
            pf.addView(col, hlp);
            if (hasActions) {
                // actions overlay (#CCEEEEEE) at the bottom
                LinearLayout overlay = new LinearLayout(ctx);
                overlay.setBackgroundColor(0xccEEEEEE);
                overlay.setPaddingRelative(dp64, 0, 0, 0);
                LinearLayout acts = new LinearLayout(ctx);
                int n = Math.min(3, nt.actions.length);
                for (int i = 0; i < n; i++) {
                    final Notification.Action a = nt.actions[i];
                    TextView b = tv(13f, TEXT2, true);
                    b.setText(a.title);
                    b.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                    b.setPaddingRelative(L51Res.dp(ctx, 8), 0, 0, 0);
                    b.setClickable(true);
                    b.setOnClickListener(new OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            fire(a.actionIntent, false);
                        }
                    });
                    acts.addView(b, new LinearLayout.LayoutParams(0, L51Res.dp(ctx, 48), 1f));
                }
                overlay.addView(acts, new LinearLayout.LayoutParams(-1, -2));
                pf.addView(overlay, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
            }
            return pf;
        }
        root.addView(iconGroup, new FrameLayout.LayoutParams(dp64, dp64));
        root.addView(col, clp);
        return root;
    }

    Drawable smallIconDrawable() {
        try {
            Icon i = sbn.getNotification().getSmallIcon();
            if (i != null) {
                return i.loadDrawable(pkgContext());
            }
        } catch (Throwable t) {
            // ignore
        }
        return null;
    }

    CharSequence formatTime(long when) {
        Date d = new Date(when);
        long now = System.currentTimeMillis();
        if (now - when < 24L * 3600L * 1000L && android.text.format.DateUtils.isToday(when)) {
            return DateFormat.getTimeFormat(ctx).format(d);
        }
        return DateFormat.getDateFormat(ctx).format(d);
    }

    void fire(PendingIntent pi, boolean cancel) {
        try {
            if (pi != null) {
                pi.send();
            }
        } catch (Throwable t) {
            // cancelled
        }
        if (cancel && (sbn.getNotification().flags & Notification.FLAG_AUTO_CANCEL) != 0) {
            try {
                com.techno.technoui.UiNotificationListener.cancel(sbn.getKey());
            } catch (Throwable t) {
                // ignore
            }
        }
        host.close();
    }

    // ------------------------------------------------------------------ measure / layout (animated height)
    @Override
    protected void onMeasure(int wSpec, int hSpec) {
        int w = MeasureSpec.getSize(wSpec);
        small.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(smallH, MeasureSpec.AT_MOST));
        int sh = Math.max(smallH, small.getMeasuredHeight());
        smallH = Math.max(L51Res.dp(ctx, 64), Math.min(sh, L51Res.dp(ctx, 64)));
        if (small instanceof FrameLayout && ((FrameLayout) small).getChildCount() == 1 && sbn.getNotification().contentView != null) {
            smallH = Math.max(L51Res.dp(ctx, 64), small.getMeasuredHeight());
        }
        small.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(smallH, MeasureSpec.EXACTLY));
        if (expandable) {
            big.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(L51Res.dp(ctx, 256), MeasureSpec.AT_MOST));
            bigH = Math.max(L51Res.dp(ctx, 65), Math.min(big.getMeasuredHeight(), L51Res.dp(ctx, 256)));
            if (big instanceof FrameLayout && ((FrameLayout) big).getChildAt(0) instanceof ImageView == false && bigH < smallH) {
                bigH = smallH;
            }
            big.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(bigH, MeasureSpec.EXACTLY));
        }
        if (curH < 0) {
            curH = expanded ? bigH : smallH;
        }
        setMeasuredDimension(w, Math.round(curH));
        applyFade();
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        small.layout(0, 0, small.getMeasuredWidth(), small.getMeasuredHeight());
        if (expandable) {
            big.layout(0, 0, big.getMeasuredWidth(), big.getMeasuredHeight());
        }
    }

    void applyFade() {
        if (!expandable) {
            small.setAlpha(1f);
            return;
        }
        float t = bigH == smallH ? (expanded ? 1f : 0f) : Math.max(0f, Math.min(1f, (curH - smallH) / (bigH - smallH)));
        // NotificationContentView cross-fade
        small.setAlpha(1f - t);
        big.setAlpha(t);
        small.setVisibility(t >= 1f ? INVISIBLE : VISIBLE);
        big.setVisibility(t <= 0f ? INVISIBLE : VISIBLE);
    }

    public void setExpanded(boolean e, boolean animate) {
        if (!expandable || e == expanded) {
            return;
        }
        expanded = e;
        float to = e ? bigH : smallH;
        if (heightAnim != null) {
            heightAnim.cancel();
        }
        if (!animate) {
            curH = to;
            requestLayout();
            host.onHeightChanged(this);
            return;
        }
        heightAnim = ValueAnimator.ofFloat(curH, to);
        heightAnim.setDuration(EXPAND_MS);
        heightAnim.setInterpolator(fastOutSlowIn);
        heightAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator a) {
                curH = (Float) a.getAnimatedValue();
                requestLayout();
                host.onHeightChanged(L51Card.this);
            }
        });
        heightAnim.start();
    }

    // ------------------------------------------------------------------ swipe (SwipeHelper) + drag-to-expand
    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        int slop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
        switch (e.getAction()) {
            case MotionEvent.ACTION_DOWN:
                downX = e.getX();
                downY = e.getY();
                swiping = false;
                dragExpand = false;
                break;
            case MotionEvent.ACTION_MOVE:
                float dx = e.getX() - downX, dy = e.getY() - downY;
                if (!swiping && !dragExpand) {
                    if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) && sbn.isClearable()) {
                        swiping = true;
                    } else if (Math.abs(dy) > slop * 2 && Math.abs(dy) > Math.abs(dx) * 1.5f && expandable
                            && ((dy > 0) != expanded)) {
                        dragExpand = true;
                    }
                    if (swiping || dragExpand) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        host.onSwipeState(true);
                        vt = VelocityTracker.obtain();
                        if (dragExpand) {
                            setExpanded(dy > 0, true);
                            dragExpand = false;
                            swiping = false;
                            vt.recycle();
                            vt = null;
                            return true;
                        }
                        return true;
                    }
                }
                break;
            default:
                break;
        }
        return false;
    }

    float alphaForOffset(float dx) {
        float size = getWidth();
        float fadeSize = 0.5f * size; // SWIPE_PROGRESS_FADE_END
        float pos = Math.abs(dx);
        float r = 1f;
        if (pos >= 0) {
            r = 1f - pos / fadeSize;
        }
        return Math.max(0f, Math.min(1f, r));
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (!swiping) {
            if (e.getAction() == MotionEvent.ACTION_UP || e.getAction() == MotionEvent.ACTION_CANCEL) {
                host.onSwipeState(false);
            }
            return super.onTouchEvent(e);
        }
        vt.addMovement(e);
        float dx = e.getX() - downX;
        switch (e.getAction()) {
            case MotionEvent.ACTION_MOVE:
                setTranslationX(dx);
                setAlpha(alphaForOffset(dx));
                return true;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                vt.computeCurrentVelocity(1000);
                float v = vt.getXVelocity(), pv = vt.getYVelocity();
                vt.recycle();
                vt = null;
                swiping = false;
                host.onSwipeState(false);
                float escape = 100f * getResources().getDisplayMetrics().density;
                boolean far = Math.abs(getTranslationX()) > 0.6f * getWidth();
                boolean fast = Math.abs(v) > escape && Math.abs(v) > Math.abs(pv) && (v > 0) == (getTranslationX() > 0);
                if ((far || fast) && e.getAction() == MotionEvent.ACTION_UP) {
                    dismiss(v, 0, false, 0);
                } else {
                    animate().translationX(0f).alpha(1f).setDuration(SNAP).setInterpolator(null).setListener(null).start();
                }
                return true;
            default:
                return true;
        }
    }

    /** SwipeHelper.dismissChild. */
    public void dismiss(float velocity, long delay, boolean accelerate, long fixedDuration) {
        float newPos = (velocity < 0 || (velocity == 0 && getTranslationX() < 0)) ? -getWidth() : getWidth();
        long duration;
        if (fixedDuration == 0) {
            duration = ESCAPE_MAX;
            if (velocity != 0) {
                duration = Math.min(duration, (long) (Math.abs(newPos - getTranslationX()) * 1000f / Math.abs(velocity)));
            } else {
                duration = ESCAPE_MIN;
            }
        } else {
            duration = fixedDuration;
        }
        ObjectAnimator a = ObjectAnimator.ofFloat(this, TRANSLATION_X, newPos);
        a.setInterpolator(accelerate ? fastOutLinearIn : new LinearInterpolator());
        a.setDuration(duration);
        a.setStartDelay(delay);
        final float alphaTo = 0f;
        a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator an) {
                setAlpha(alphaForOffset(getTranslationX()));
            }
        });
        a.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator an) {
                host.onDismissed(L51Card.this);
            }
        });
        a.start();
    }
}
