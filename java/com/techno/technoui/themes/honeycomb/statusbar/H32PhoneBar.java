package com.techno.technoui.themes.honeycomb.statusbar;

import android.accessibilityservice.AccessibilityService;
import android.app.AlarmManager;
import android.app.Notification;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothProfile;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.media.AudioManager;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.text.StaticLayout;
import android.text.Layout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AlphaAnimation;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.TranslateAnimation;
import android.widget.FrameLayout;
import android.widget.ImageSwitcher;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextSwitcher;
import android.widget.TextView;

import com.techno.technoui.settings.customfont.Fonts;
import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.TimeZone;

/**
 * Android 3.2 phone status bar (layout/status_bar.xml, PhoneStatusBarView, IconMerger, Clock, DateView, Ticker and
 * PhoneStatusBarPolicy), used below sw600dp. Same structure as the 2.3 bar with the 3.2 art, 16sp bold clock.
 */
public class H32PhoneBar extends FrameLayout {
    static H32PhoneBar instance;
    static final int LONG_ANIM = 500, MEDIUM_ANIM = 400;

    final AccessibilityService svc;
    final Handler handler = new Handler();
    final float density;
    final int iconSize;
    final LinearLayout icons, ticker;
    final IconMerger notificationIcons;
    final LinearLayout statusIcons;
    final TextView clock;
    final DateView date;
    final FixedSizeDrawable dateBg;
    final ImageSwitcher tickerIcon;
    final TextSwitcher tickerText;
    OnTouchListener touch;
    boolean ticking, expandedVisible;

    // status icons (StatusBarPolicy slots, in config_statusBarIcons order)
    final SlotIcon gps, bluetooth, volume, wifi, dataConnection, phoneSignal, battery, alarmClock;

    public static int heightPx(Context c) {
        return IcsSettings.statusBarThicknessPx(c);
    }

    public static WindowManager.LayoutParams windowParams(Context c) {
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, heightPx(c), 2032, 0x328, -1);
        p.gravity = Gravity.TOP;
        p.setTitle("H32PhoneBar");
        return p;
    }

    int dp(float v) {
        return Math.round(v * density);
    }

    Drawable res(String name) {
        try {
            int id = svc.getResources().getIdentifier("h32p_" + name, "drawable", svc.getPackageName());
            return id == 0 ? null : svc.getResources().getDrawable(id);
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ construction (status_bar.xml)
    public H32PhoneBar(AccessibilityService s) {
        super(s);
        instance = this;
        svc = s;
        density = s.getResources().getDisplayMetrics().density;
        iconSize = dp(25); // status_bar_icon_size
        setBackground(res("status_bar_background"));
        setFocusable(true);

        icons = new LinearLayout(s);
        icons.setOrientation(LinearLayout.HORIZONTAL);
        addView(icons, new FrameLayout.LayoutParams(-1, -1));

        notificationIcons = new IconMerger(s);
        notificationIcons.setPaddingRelative(dp(6), 0, 0, 0);
        notificationIcons.setPadding(dp(6), 0, 0, 0);
        notificationIcons.setGravity(Gravity.CENTER_VERTICAL);
        icons.addView(notificationIcons, new LinearLayout.LayoutParams(0, -1, 1f));

        statusIcons = new LinearLayout(s);
        statusIcons.setOrientation(LinearLayout.HORIZONTAL);
        statusIcons.setPadding(0, 0, dp(6), 0);
        statusIcons.setGravity(Gravity.CENTER_VERTICAL);
        icons.addView(statusIcons, new LinearLayout.LayoutParams(-2, -1));

        clock = new TextView(s);
        clock.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        clock.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        clock.setTextColor(0xffffffff);
        clock.setSingleLine(true);
        clock.setPadding(0, 0, dp(6), 0);
        clock.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
        icons.addView(clock, new LinearLayout.LayoutParams(-2, -1));

        // ticker
        ticker = new LinearLayout(s);
        ticker.setOrientation(LinearLayout.HORIZONTAL);
        ticker.setPadding(dp(6), 0, 0, 0);
        ticker.setVisibility(GONE);
        addView(ticker, new FrameLayout.LayoutParams(-1, -1));
        tickerIcon = new ImageSwitcher(s);
        for (int i = 0; i < 2; i++) {
            tickerIcon.addView(new AnimatedImageView(s), new FrameLayout.LayoutParams(iconSize, iconSize));
        }
        LinearLayout.LayoutParams tip = new LinearLayout.LayoutParams(-2, -1);
        tip.rightMargin = dp(8);
        ticker.addView(tickerIcon, tip);
        tickerText = new TextSwitcher(s) {
            @Override
            protected void onSizeChanged(int w, int h, int ow, int oh) {
                super.onSizeChanged(w, h, ow, oh);
                tickerReflow();
            }
        };
        for (int i = 0; i < 2; i++) {
            TextView t = new TextView(s);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
            t.setTextColor(0xffffffff);
            t.setSingleLine(true);
            tickerText.addView(t, new FrameLayout.LayoutParams(-1, -2));
        }
        tickerText.setPadding(0, dp(2), dp(10), 0);
        ticker.addView(tickerText, new LinearLayout.LayoutParams(0, -2, 1f));
        tickerIcon.setInAnimation(anim("push_up_in"));
        tickerIcon.setOutAnimation(anim("push_up_out"));
        tickerText.setInAnimation(anim("push_up_in"));
        tickerText.setOutAnimation(anim("push_up_out"));

        // date view
        date = new DateView(s);
        date.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        date.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        date.setTextColor(0xffffffff);
        date.setSingleLine(true);
        date.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
        date.setPadding(6, 0, 6, 0);
        dateBg = new FixedSizeDrawable(res("status_bar_background"));
        dateBg.setFixedBounds(0, 0, 0, 0);
        date.setBackground(dateBg);
        date.setVisibility(INVISIBLE);
        addView(date, new FrameLayout.LayoutParams(-2, -1));

        // status icons in config_statusBarIcons order
        gps = new SlotIcon("gps");
        bluetooth = new SlotIcon("bluetooth");
        volume = new SlotIcon("volume");
        wifi = new SlotIcon("wifi");
        dataConnection = new SlotIcon("data_connection");
        phoneSignal = new SlotIcon("phone_signal");
        battery = new SlotIcon("battery");
        alarmClock = new SlotIcon("alarm_clock");
        SlotIcon[] order = {gps, bluetooth, volume, wifi, dataConnection, phoneSignal, battery, alarmClock};
        for (SlotIcon si : order) {
            statusIcons.addView(si.view, new LinearLayout.LayoutParams(iconSize, iconSize));
        }
        initPolicy();
        Fonts.apply(this);
    }

    // ------------------------------------------------------------------ views
    /** StatusBarIconView (+ number overlay). */
    public class IconView extends AnimatedImageView {
        Drawable numBg;
        Paint numPaint = new Paint();
        int numX, numY, number;
        String numText;

        IconView(Context c) {
            super(c);
            numPaint.setTextAlign(Paint.Align.CENTER);
            numPaint.setColor(0xffffffff);
            numPaint.setAntiAlias(true);
        }

        void setNumber(int n) {
            number = n;
            if (n > 0) {
                if (numBg == null) {
                    numBg = res("ic_notification_overlay");
                }
                placeNumber();
            } else {
                numBg = null;
                numText = null;
            }
            invalidate();
        }

        @Override
        protected void onSizeChanged(int w, int h, int ow, int oh) {
            super.onSizeChanged(w, h, ow, oh);
            if (numBg != null) {
                placeNumber();
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (numBg != null && numText != null) {
                numBg.draw(canvas);
                canvas.drawText(numText, numX, numY, numPaint);
            }
        }

        void placeNumber() {
            if (numBg == null) {
                return;
            }
            final String str = numText = Integer.toString(number);
            final int w = getWidth(), h = getHeight();
            final Rect r = new Rect();
            numPaint.getTextBounds(str, 0, str.length(), r);
            final int tw = r.right - r.left, th = r.bottom - r.top;
            numBg.getPadding(r);
            int dw = r.left + tw + r.right;
            if (dw < numBg.getMinimumWidth()) {
                dw = numBg.getMinimumWidth();
            }
            numX = w - r.right - ((dw - r.right - r.left) / 2);
            int dh = r.top + th + r.bottom;
            if (dh < numBg.getMinimumWidth()) {
                dh = numBg.getMinimumWidth();
            }
            numY = h - r.bottom - ((dh - r.top - th - r.bottom) / 2);
            numBg.setBounds(w - dw, h - dh, w, h);
        }
    }

    /** One status-bar slot of the right-hand side. */
    public class SlotIcon {
        final IconView view;
        final String slot;

        SlotIcon(String slot) {
            this.slot = slot;
            view = new IconView(svc);
            view.setVisibility(GONE);
        }

        void set(String drawableName, int level) {
            Drawable d = res(drawableName);
            if (d != null) {
                view.setImageDrawable(d);
                view.setImageLevel(level);
            }
        }

        void visible(boolean v) {
            view.setVisibility(v ? VISIBLE : GONE);
        }
    }

    // ------------------------------------------------------------------ AnimatedImageView / FixedSizeDrawable / DateView
    public static class AnimatedImageView extends ImageView {
        AnimationDrawable anim;
        boolean attached;

        AnimatedImageView(Context c) {
            super(c);
        }

        void updateAnim() {
            Drawable d = getDrawable();
            if (attached && anim != null) {
                anim.stop();
            }
            if (d instanceof AnimationDrawable) {
                anim = (AnimationDrawable) d;
                if (isShown()) {
                    anim.start();
                }
            } else {
                anim = null;
            }
        }

        @Override
        public void setImageDrawable(Drawable d) {
            super.setImageDrawable(d);
            updateAnim();
        }

        @Override
        public void onAttachedToWindow() {
            super.onAttachedToWindow();
            attached = true;
            updateAnim();
        }

        @Override
        public void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            if (anim != null) {
                anim.stop();
            }
            attached = false;
        }

        @Override
        protected void onVisibilityChanged(View changed, int vis) {
            super.onVisibilityChanged(changed, vis);
            if (anim != null) {
                if (vis == VISIBLE && attached) {
                    anim.start();
                } else {
                    anim.stop();
                }
            }
        }
    }

    public static class FixedSizeDrawable extends Drawable {
        final Drawable d;
        int l, t, r, b;

        FixedSizeDrawable(Drawable d) {
            this.d = d;
        }

        void setFixedBounds(int l, int t, int r, int b) {
            this.l = l;
            this.t = t;
            this.r = r;
            this.b = b;
        }

        @Override
        public void setBounds(Rect bounds) {
            if (d != null) {
                d.setBounds(l, t, r, b);
            }
        }

        @Override
        public void setBounds(int a, int bb, int c, int dd) {
            if (d != null) {
                d.setBounds(l, t, r, b);
            }
        }

        @Override
        public void draw(Canvas canvas) {
            if (d != null) {
                d.draw(canvas);
            }
        }

        @Override
        public int getOpacity() {
            return d != null ? d.getOpacity() : -3;
        }

        @Override
        public void setAlpha(int alpha) {
            if (d != null) {
                d.setAlpha(alpha);
            }
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
            if (d != null) {
                d.setColorFilter(cf);
            }
        }
    }

    public class DateView extends TextView {
        boolean updating;
        final BroadcastReceiver rcv = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent i) {
                updateDate();
            }
        };

        DateView(Context c) {
            super(c);
        }

        @Override
        protected int getSuggestedMinimumWidth() {
            return 0; // the large background bitmap must not force full width
        }

        void updateDate() {
            setText(DateFormat.getDateInstance(DateFormat.LONG).format(new Date()));
        }

        void setUpdates(boolean u) {
            if (u != updating) {
                updating = u;
                if (u) {
                    IntentFilter f = new IntentFilter();
                    f.addAction(Intent.ACTION_TIME_TICK);
                    f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
                    svc.registerReceiver(rcv, f);
                    updateDate();
                } else {
                    try {
                        svc.unregisterReceiver(rcv);
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            setUpdates(false);
        }
    }

    /** IconMerger: collapses overflowing notification icons into the "more" icon. */
    public class IconMerger extends LinearLayout {
        final IconView moreView;
        int moreNumber;

        IconMerger(Context c) {
            super(c);
            setOrientation(HORIZONTAL);
            moreView = new IconView(c);
            moreView.setImageDrawable(res("stat_notify_more"));
            super.addView(moreView, 0, new LinearLayout.LayoutParams(iconSize, iconSize));
        }

        void addIcon(IconView v, int index) {
            super.addView(v, index, new LinearLayout.LayoutParams(iconSize, iconSize));
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            super.onLayout(changed, l, t, r, b);
            final int maxWidth = r - l;
            final int N = getChildCount();
            int i;
            int fitRight = -1;
            for (i = N - 1; i >= 0; i--) {
                final View child = getChildAt(i);
                if (child.getVisibility() != GONE) {
                    fitRight = child.getRight();
                    break;
                }
            }
            int fitLeft = -1;
            int startIndex = -1;
            for (i = 0; i < N; i++) {
                final View child = getChildAt(i);
                if (child == moreView) {
                    startIndex = i + 1;
                } else if (child.getVisibility() != GONE) {
                    fitLeft = child.getLeft();
                    break;
                }
            }
            if (startIndex < 0) {
                return;
            }
            int adjust = 0;
            if (fitRight - fitLeft <= maxWidth) {
                adjust = fitLeft - moreView.getLeft();
                fitLeft -= adjust;
                fitRight -= adjust;
                moreView.layout(0, moreView.getTop(), 0, moreView.getBottom());
            }
            int extra = fitRight - r;
            int shift = -1;
            int breakingPoint = fitLeft + extra + adjust;
            int number = 0;
            for (i = startIndex; i < N; i++) {
                final IconView child = (IconView) getChildAt(i);
                if (child.getVisibility() != GONE) {
                    int childLeft = child.getLeft();
                    int childRight = child.getRight();
                    if (childLeft < breakingPoint) {
                        child.layout(0, child.getTop(), 0, child.getBottom());
                        int n = child.number;
                        Object tag = child.getTag();
                        if (tag instanceof Integer) {
                            n = (Integer) tag;
                        }
                        if (n == 0) {
                            number += 1;
                        } else if (n > 0) {
                            number += n;
                        }
                    } else {
                        if (shift < 0) {
                            shift = childLeft - fitLeft;
                        }
                        child.layout(childLeft - shift, child.getTop(), childRight - shift, child.getBottom());
                    }
                }
            }
            if (moreNumber != number) {
                moreNumber = number;
                moreView.setNumber(number);
            }
        }
    }

    // ------------------------------------------------------------------ StatusBarView layout / touch
    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);
        // put the date view quantized to the icons
        int oldDateRight = date.getRight();
        int newDateRight = getDateSize(notificationIcons, oldDateRight, offset(notificationIcons));
        if (newDateRight < 0) {
            int off = offset(statusIcons);
            if (oldDateRight < off) {
                newDateRight = oldDateRight;
            } else {
                newDateRight = getDateSize(statusIcons, oldDateRight, off);
                if (newDateRight < 0) {
                    newDateRight = r;
                }
            }
        }
        int max = r - getPaddingRight();
        if (newDateRight > max) {
            newDateRight = max;
        }
        date.layout(date.getLeft(), date.getTop(), newDateRight, date.getBottom());
        dateBg.setFixedBounds(-date.getLeft(), -date.getTop(), (r - l), (b - t));
    }

    int offset(View v) {
        int off = 0;
        while (v != this && v != null) {
            off += v.getLeft();
            v = (View) v.getParent();
        }
        return off;
    }

    int getDateSize(ViewGroup g, int w, int off) {
        final int N = g.getChildCount();
        for (int i = 0; i < N; i++) {
            View v = g.getChildAt(i);
            int l = v.getLeft() + off;
            int r = v.getRight() + off;
            if (w >= l && w <= r) {
                return r;
            }
        }
        return -1;
    }

    public void setTouchListener(OnTouchListener l) {
        touch = l;
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        // make sure onInterceptTouchEvent() sees the whole gesture even with no child target
        if (e.getAction() != MotionEvent.ACTION_DOWN && touch != null) {
            touch.onTouch(this, e);
        }
        return true;
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        boolean r = touch != null && touch.onTouch(this, e);
        return r ? true : super.onInterceptTouchEvent(e);
    }

    // ------------------------------------------------------------------ animations
    Animation anim(String name) {
        AnimationSet set = new AnimationSet(true);
        Animation a;
        if (name.equals("push_up_in")) {
            set.addAnimation(new TranslateAnimation(Animation.ABSOLUTE, 0, Animation.ABSOLUTE, 0, Animation.RELATIVE_TO_PARENT, 1f, Animation.RELATIVE_TO_PARENT, 0));
            set.addAnimation(new AlphaAnimation(0f, 1f));
        } else if (name.equals("push_up_out")) {
            set.addAnimation(new TranslateAnimation(Animation.ABSOLUTE, 0, Animation.ABSOLUTE, 0, Animation.RELATIVE_TO_PARENT, 0, Animation.RELATIVE_TO_PARENT, -1f));
            set.addAnimation(new AlphaAnimation(1f, 0f));
        } else if (name.equals("push_down_in")) {
            set.addAnimation(new TranslateAnimation(Animation.ABSOLUTE, 0, Animation.ABSOLUTE, 0, Animation.RELATIVE_TO_PARENT, -1f, Animation.RELATIVE_TO_PARENT, 0));
            set.addAnimation(new AlphaAnimation(0f, 1f));
        } else if (name.equals("push_down_out")) {
            set.addAnimation(new TranslateAnimation(Animation.ABSOLUTE, 0, Animation.ABSOLUTE, 0, Animation.RELATIVE_TO_PARENT, 0, Animation.RELATIVE_TO_PARENT, 1f));
            set.addAnimation(new AlphaAnimation(1f, 0f));
        } else if (name.equals("fade_in")) {
            a = new AlphaAnimation(0f, 1f);
            a.setInterpolator(new DecelerateInterpolator());
            a.setDuration(LONG_ANIM);
            return a;
        } else {
            a = new AlphaAnimation(1f, 0f);
            a.setInterpolator(new AccelerateInterpolator());
            a.setDuration(MEDIUM_ANIM);
            return a;
        }
        set.setDuration(LONG_ANIM);
        return set;
    }

    void setDateViewVisibility(boolean visible, String anim) {
        date.setUpdates(visible);
        date.setVisibility(visible ? VISIBLE : INVISIBLE);
        date.startAnimation(anim(anim));
    }

    void setNotificationIconVisibility(boolean visible, String anim) {
        int old = notificationIcons.getVisibility();
        int v = visible ? VISIBLE : INVISIBLE;
        if (old != v) {
            notificationIcons.setVisibility(v);
            notificationIcons.startAnimation(anim(anim));
        }
    }

    /** Called by the panel (StatusBarService.makeExpandedVisible / performCollapse). */
    public static void panelVisible(boolean visible) {
        H32PhoneBar s = instance;
        if (s == null) {
            return;
        }
        s.expandedVisible = visible;
        if (visible) {
            if (!s.ticking) {
                s.setDateViewVisibility(true, "fade_in");
            }
        } else {
            s.setNotificationIconVisibility(true, "fade_in");
            s.setDateViewVisibility(false, "fade_out");
        }
    }

    // ------------------------------------------------------------------ notification icons
    final ArrayList<StatusBarNotification> iconNotifs = new ArrayList<StatusBarNotification>();

    public void setNotifications(StatusBarNotification[] list) {
        while (notificationIcons.getChildCount() > 1) {
            notificationIcons.removeViewAt(1);
        }
        iconNotifs.clear();
        if (list != null) {
            for (StatusBarNotification n : list) {
                if (n != null) {
                    iconNotifs.add(n);
                }
            }
        }
        // NotificationData.chooseIndex: ascending Notification.when
        java.util.Collections.sort(iconNotifs, new java.util.Comparator<StatusBarNotification>() {
            @Override
            public int compare(StatusBarNotification a, StatusBarNotification b) {
                long x = a.getNotification().when, y = b.getNotification().when;
                return x < y ? -1 : (x > y ? 1 : 0);
            }
        });
        for (StatusBarNotification n : iconNotifs) {
            Drawable d = smallIcon(n);
            if (d == null) {
                continue;
            }
            IconView v = new IconView(svc);
            v.setImageDrawable(d);
            v.setTag(Integer.valueOf(n.getNotification().number));
            // modern apps set number on every notification and ship full-bleed glyphs; 2.3 icons had padding and rarely badges
            v.setPadding(dp(3), dp(3), dp(3), dp(3));
            notificationIcons.addIcon(v, notificationIcons.getChildCount());
        }
        Fonts.apply(this);
    }

    Drawable smallIcon(StatusBarNotification sbn) {
        try {
            Icon i = sbn.getNotification().getSmallIcon();
            if (i == null) {
                return null;
            }
            Context pc = svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
            return i.loadDrawable(pc);
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ ticker (Ticker.java)
    public final class Segment {
        StatusBarNotification n;
        Drawable icon;
        CharSequence text;
        int current, next;
        boolean first;

        StaticLayout layout(CharSequence s) {
            TextView tv = (TextView) tickerText.getChildAt(0);
            int w = Math.max(1, tickerText.getWidth() - tickerText.getPaddingLeft() - tickerText.getPaddingRight());
            TextPaint p = tv.getPaint();
            return new StaticLayout(s, p, w, Layout.Alignment.ALIGN_NORMAL, 1, 0, true);
        }

        CharSequence rtrim(CharSequence s, int start, int end) {
            while (end > start && !TextUtils.isGraphic(s.charAt(end - 1))) {
                end--;
            }
            return end > start ? s.subSequence(start, end) : null;
        }

        CharSequence getText() {
            if (current > text.length()) {
                return null;
            }
            CharSequence sub = text.subSequence(current, text.length());
            StaticLayout l = layout(sub);
            if (l.getLineCount() > 0) {
                int start = l.getLineStart(0), end = l.getLineEnd(0);
                next = current + end;
                return rtrim(sub, start, end);
            }
            return sub;
        }

        CharSequence advance() {
            first = false;
            int index = next;
            final int len = text.length();
            while (index < len && !TextUtils.isGraphic(text.charAt(index))) {
                index++;
            }
            if (index >= len) {
                return null;
            }
            CharSequence sub = text.subSequence(index, len);
            StaticLayout l = layout(sub);
            final int lc = l.getLineCount();
            for (int i = 0; i < lc; i++) {
                int start = l.getLineStart(i), end = l.getLineEnd(i);
                next = (i == lc - 1) ? len : index + l.getLineStart(i + 1);
                CharSequence r = rtrim(sub, start, end);
                if (r != null) {
                    current = index + start;
                    return r;
                }
            }
            current = len;
            return null;
        }

        Segment(StatusBarNotification n, Drawable icon, CharSequence text) {
            this.n = n;
            this.icon = icon;
            this.text = text;
            int index = 0;
            while (index < text.length() && !TextUtils.isGraphic(text.charAt(index))) {
                index++;
            }
            current = next = index;
            first = true;
        }
    }

    final ArrayList<Segment> segments = new ArrayList<Segment>();
    final Runnable advanceTicker = new Runnable() {
        @Override
        public void run() {
            while (segments.size() > 0) {
                Segment seg = segments.get(0);
                if (seg.first) {
                    tickerIcon.setImageDrawable(seg.icon);
                }
                CharSequence text = seg.advance();
                if (text == null) {
                    segments.remove(0);
                    continue;
                }
                tickerText.setText(text);
                handler.postDelayed(this, 3000);
                break;
            }
            if (segments.size() == 0) {
                tickerDone();
            }
        }
    };

    void tickerReflow() {
        if (segments.size() > 0) {
            CharSequence t = segments.get(0).getText();
            if (t != null) {
                tickerText.setCurrentText(t);
            }
        }
    }

    public void tick(StatusBarNotification n, CharSequence tickerTextStr) {
        if (n == null || tickerTextStr == null || tickerTextStr.length() == 0) {
            return;
        }
        int initial = segments.size();
        if (initial > 0) {
            Segment seg = segments.get(0);
            if (n.getPackageName().equals(seg.n.getPackageName())
                    && TextUtils.equals(seg.text, tickerTextStr)) {
                return;
            }
        }
        Drawable icon = smallIcon(n);
        Segment ns = new Segment(n, icon, tickerTextStr);
        for (int i = 0; i < segments.size(); i++) {
            Segment seg = segments.get(i);
            if (n.getId() == seg.n.getId() && n.getPackageName().equals(seg.n.getPackageName())) {
                segments.remove(i--);
            }
        }
        segments.add(ns);
        if (initial == 0 && segments.size() > 0) {
            Segment seg = segments.get(0);
            seg.first = false;
            tickerIcon.setAnimateFirstView(false);
            tickerIcon.reset();
            tickerIcon.setImageDrawable(seg.icon);
            tickerText.setAnimateFirstView(false);
            tickerText.reset();
            CharSequence t = seg.getText();
            tickerText.setText(t != null ? t : tickerTextStr);
            tickerStarting();
            handler.postDelayed(advanceTicker, 3000);
        }
    }

    public void removeTickerEntry(StatusBarNotification n) {
        for (int i = segments.size() - 1; i >= 0; i--) {
            Segment seg = segments.get(i);
            if (n.getId() == seg.n.getId() && n.getPackageName().equals(seg.n.getPackageName())) {
                segments.remove(i);
            }
        }
    }

    public void haltTicker() {
        handler.removeCallbacks(advanceTicker);
        segments.clear();
        if (ticking) {
            ticking = false;
            icons.setVisibility(VISIBLE);
            ticker.setVisibility(GONE);
            icons.startAnimation(anim("fade_in"));
            ticker.startAnimation(anim("fade_out"));
            if (expandedVisible) {
                setDateViewVisibility(true, "fade_in");
            }
        }
    }

    void tickerStarting() {
        ticking = true;
        icons.setVisibility(GONE);
        ticker.setVisibility(VISIBLE);
        ticker.startAnimation(anim("push_up_in"));
        icons.startAnimation(anim("push_up_out"));
        if (expandedVisible) {
            setDateViewVisibility(false, "push_up_out");
        }
    }

    void tickerDone() {
        ticking = false;
        icons.setVisibility(VISIBLE);
        ticker.setVisibility(GONE);
        icons.startAnimation(anim("push_down_in"));
        ticker.startAnimation(anim("push_down_out"));
        if (expandedVisible) {
            setDateViewVisibility(true, "push_down_in");
        }
    }

    // ------------------------------------------------------------------ Clock
    Calendar cal = Calendar.getInstance(TimeZone.getDefault());

    void updateClock() {
        cal.setTimeInMillis(System.currentTimeMillis());
        boolean b24 = android.text.format.DateFormat.is24HourFormat(svc);
        // twelve_hour_time_format "h:mm a" / twenty_four_hour_time_format "H:mm", AM/PM style GONE
        SimpleDateFormat f = new SimpleDateFormat(b24 ? "H:mm" : "h:mm");
        f.setTimeZone(cal.getTimeZone());
        clock.setText(f.format(cal.getTime()));
    }

    // ------------------------------------------------------------------ StatusBarPolicy
    TelephonyManager phone;
    ServiceState serviceState;
    SignalStrength signalStrength;
    int dataState = TelephonyManager.DATA_DISCONNECTED;
    int dataActivity = TelephonyManager.DATA_ACTIVITY_NONE;
    int netType = TelephonyManager.NETWORK_TYPE_UNKNOWN;
    int inet; // 0 normal, 1 "fully" (validated)
    boolean wifiConnected;
    int lastWifiLevel = -1;
    boolean registered;
    BluetoothAdapter btAdapter;

    final BroadcastReceiver policyReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            String a = i.getAction();
            if (a == null) {
                return;
            }
            try {
                if (a.equals(Intent.ACTION_BATTERY_CHANGED)) {
                    updateBattery(i);
                } else if (a.equals(Intent.ACTION_TIME_TICK) || a.equals(Intent.ACTION_TIME_CHANGED)
                        || a.equals(Intent.ACTION_CONFIGURATION_CHANGED)) {
                    updateClock();
                } else if (a.equals(Intent.ACTION_TIMEZONE_CHANGED)) {
                    String tz = i.getStringExtra("time-zone");
                    cal = Calendar.getInstance(tz != null ? TimeZone.getTimeZone(tz) : TimeZone.getDefault());
                    updateClock();
                } else if (a.equals(AudioManager.RINGER_MODE_CHANGED_ACTION)) {
                    updateVolume();
                } else if (a.equals(AlarmManager.ACTION_NEXT_ALARM_CLOCK_CHANGED) || a.equals("android.intent.action.ALARM_CHANGED")) {
                    updateAlarm();
                } else if (a.equals(BluetoothAdapter.ACTION_STATE_CHANGED)
                        || a.equals(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED)
                        || a.equals("android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED")
                        || a.equals("android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED")) {
                    updateBluetooth();
                } else if (a.equals(WifiManager.WIFI_STATE_CHANGED_ACTION) || a.equals(WifiManager.RSSI_CHANGED_ACTION)
                        || a.equals(WifiManager.NETWORK_STATE_CHANGED_ACTION) || a.equals(ConnectivityManager.CONNECTIVITY_ACTION)
                        || a.equals("android.net.conn.INET_CONDITION_ACTION")) {
                    updateConnectivity();
                } else if (a.equals("android.intent.action.SIM_STATE_CHANGED") || a.equals(Intent.ACTION_AIRPLANE_MODE_CHANGED)) {
                    updateSignalStrength();
                    updateDataIcon();
                }
            } catch (Throwable t) {
                // keep the bar alive
            }
        }
    };

    final PhoneStateListener phoneListener = new PhoneStateListener() {
        @Override
        public void onSignalStrengthsChanged(SignalStrength s) {
            signalStrength = s;
            updateSignalStrength();
        }

        @Override
        public void onServiceStateChanged(ServiceState s) {
            serviceState = s;
            updateSignalStrength();
            updateDataIcon();
        }

        @Override
        public void onDataConnectionStateChanged(int state, int networkType) {
            dataState = state;
            netType = networkType;
            updateDataIcon();
        }

        @Override
        public void onDataActivity(int direction) {
            dataActivity = direction;
            updateDataIcon();
        }
    };

    void initPolicy() {
        battery.set("stat_sys_battery_unknown", 0);
        battery.visible(true);
        phoneSignal.set("stat_sys_signal_null", 0);
        phoneSignal.visible(true);
        dataConnection.set("stat_sys_data_connected_g", 0);
        wifi.set("stat_sys_wifi_signal_1", 0);
        bluetooth.set("stat_sys_data_bluetooth", 0);
        gps.set("stat_sys_gps_acquiring_anim", 0);
        alarmClock.set("stat_notify_alarm", 0);
        volume.set("stat_sys_ringer_silent", 0);
        updateClock();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (registered) {
            return;
        }
        registered = true;
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_BATTERY_CHANGED);
        f.addAction(Intent.ACTION_TIME_TICK);
        f.addAction(Intent.ACTION_TIME_CHANGED);
        f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        f.addAction(Intent.ACTION_CONFIGURATION_CHANGED);
        f.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
        f.addAction(AudioManager.RINGER_MODE_CHANGED_ACTION);
        f.addAction(AlarmManager.ACTION_NEXT_ALARM_CLOCK_CHANGED);
        f.addAction("android.intent.action.ALARM_CHANGED");
        f.addAction(BluetoothAdapter.ACTION_STATE_CHANGED);
        f.addAction(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED);
        f.addAction("android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED");
        f.addAction("android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED");
        f.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.RSSI_CHANGED_ACTION);
        f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
        f.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
        f.addAction("android.intent.action.SIM_STATE_CHANGED");
        try {
            svc.registerReceiver(policyReceiver, f);
        } catch (Throwable t) {
            // ignore
        }
        try {
            phone = (TelephonyManager) svc.getSystemService(Context.TELEPHONY_SERVICE);
            phone.listen(phoneListener, PhoneStateListener.LISTEN_SERVICE_STATE | PhoneStateListener.LISTEN_SIGNAL_STRENGTHS
                    | PhoneStateListener.LISTEN_DATA_CONNECTION_STATE | PhoneStateListener.LISTEN_DATA_ACTIVITY);
        } catch (Throwable t) {
            // no READ_PHONE_STATE
        }
        updateClock();
        updateVolume();
        updateAlarm();
        updateBluetooth();
        updateConnectivity();
        updateSignalStrength();
        updateDataIcon();
        startGps();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        handler.removeCallbacks(advanceTicker);
        if (registered) {
            registered = false;
            try {
                svc.unregisterReceiver(policyReceiver);
            } catch (Throwable t) {
                // ignore
            }
            try {
                phone.listen(phoneListener, PhoneStateListener.LISTEN_NONE);
            } catch (Throwable t) {
                // ignore
            }
            stopGps();
        }
        if (instance == this) {
            instance = null;
        }
    }

    void updateBattery(Intent i) {
        int level = i.getIntExtra("level", 0);
        boolean plugged = i.getIntExtra("plugged", 0) != 0;
        battery.set(plugged ? "stat_sys_battery_charge" : "stat_sys_battery", level);
        battery.visible(true);
    }

    void updateAlarm() {
        boolean set = false;
        try {
            set = ((AlarmManager) svc.getSystemService(Context.ALARM_SERVICE)).getNextAlarmClock() != null;
        } catch (Throwable t) {
            // ignore
        }
        alarmClock.visible(set);
    }

    void updateVolume() {
        try {
            AudioManager am = (AudioManager) svc.getSystemService(Context.AUDIO_SERVICE);
            int m = am.getRingerMode();
            boolean vis = m == AudioManager.RINGER_MODE_SILENT || m == AudioManager.RINGER_MODE_VIBRATE;
            if (vis) {
                volume.set(m == AudioManager.RINGER_MODE_VIBRATE ? "stat_sys_ringer_vibrate" : "stat_sys_ringer_silent", 0);
            }
            volume.visible(vis);
        } catch (Throwable t) {
            // ignore
        }
    }

    void updateBluetooth() {
        try {
            if (btAdapter == null) {
                btAdapter = BluetoothAdapter.getDefaultAdapter();
            }
            boolean enabled = btAdapter != null && btAdapter.isEnabled();
            boolean connected = false;
            if (enabled) {
                try {
                    connected = btAdapter.getProfileConnectionState(BluetoothProfile.HEADSET) == BluetoothProfile.STATE_CONNECTED
                            || btAdapter.getProfileConnectionState(BluetoothProfile.A2DP) == BluetoothProfile.STATE_CONNECTED;
                } catch (Throwable t) {
                    // no permission
                }
            }
            bluetooth.set(connected ? "stat_sys_data_bluetooth_connected" : "stat_sys_data_bluetooth", 0);
            bluetooth.visible(enabled);
        } catch (Throwable t) {
            bluetooth.visible(false);
        }
    }

    // Wi-Fi + connectivity (updateWifi / updateConnectivity)
    void updateConnectivity() {
        int condition = 0;
        boolean wifiUp = false;
        try {
            ConnectivityManager cm = (ConnectivityManager) svc.getSystemService(Context.CONNECTIVITY_SERVICE);
            Network n = cm.getActiveNetwork();
            NetworkCapabilities caps = n == null ? null : cm.getNetworkCapabilities(n);
            if (caps != null) {
                condition = caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED) ? 1 : 0;
            }
            wifiUp = caps != null && caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI);
        } catch (Throwable t) {
            // ignore
        }
        inet = condition;
        wifiConnected = wifiUp;
        if (wifiUp) {
            int level = 0;
            try {
                WifiManager wm = (WifiManager) svc.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
                level = WifiManager.calculateSignalLevel(wm.getConnectionInfo().getRssi(), 4);
            } catch (Throwable t) {
                level = lastWifiLevel < 0 ? 0 : lastWifiLevel;
            }
            lastWifiLevel = level;
            wifi.set("stat_sys_wifi_signal_" + (level + 1) + (inet == 1 ? "_fully" : ""), 0);
            wifi.visible(true);
        } else {
            lastWifiLevel = -1;
            wifi.visible(false);
        }
        updateSignalStrength(); // apply any change in inet condition
        updateDataIcon();
    }

    boolean hasService() {
        if (serviceState == null) {
            return false;
        }
        int s = serviceState.getState();
        return s != ServiceState.STATE_OUT_OF_SERVICE && s != ServiceState.STATE_POWER_OFF;
    }

    void updateSignalStrength() {
        if (serviceState == null || (!hasService() && !emergencyOnly())) {
            boolean air = false;
            try {
                air = Settings.Global.getInt(svc.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) == 1;
            } catch (Throwable t) {
                // ignore
            }
            phoneSignal.set(air ? "stat_sys_signal_flightmode" : "stat_sys_signal_null", 0);
            return;
        }
        int level = 0;
        try {
            level = signalStrength == null ? 0 : Math.max(0, Math.min(4, signalStrength.getLevel()));
        } catch (Throwable t) {
            // keep 0
        }
        boolean roaming = false;
        try {
            roaming = phone != null && phone.isNetworkRoaming();
        } catch (Throwable t) {
            // ignore
        }
        phoneSignal.set((roaming ? "stat_sys_r_signal_" : "stat_sys_signal_") + level + (inet == 1 ? "_fully" : ""), 0);
    }

    boolean emergencyOnly() {
        try {
            return serviceState != null && (Boolean) ServiceState.class.getMethod("isEmergencyOnly").invoke(serviceState);
        } catch (Throwable t) {
            return false;
        }
    }

    void updateDataIcon() {
        boolean visible = true;
        String type;
        switch (netType) {
            case TelephonyManager.NETWORK_TYPE_EDGE:
                type = "e";
                break;
            case TelephonyManager.NETWORK_TYPE_UMTS:
            case TelephonyManager.NETWORK_TYPE_HSDPA:
            case TelephonyManager.NETWORK_TYPE_HSUPA:
            case TelephonyManager.NETWORK_TYPE_HSPA:
            case TelephonyManager.NETWORK_TYPE_HSPAP:
            case TelephonyManager.NETWORK_TYPE_EVDO_0:
            case TelephonyManager.NETWORK_TYPE_EVDO_A:
            case TelephonyManager.NETWORK_TYPE_EVDO_B:
            case TelephonyManager.NETWORK_TYPE_LTE:
                type = "3g";
                break;
            case TelephonyManager.NETWORK_TYPE_CDMA:
            case TelephonyManager.NETWORK_TYPE_1xRTT:
                type = "1x";
                break;
            default:
                type = "g";
                break;
        }
        int simState = TelephonyManager.SIM_STATE_READY;
        try {
            simState = phone == null ? simState : phone.getSimState();
        } catch (Throwable t) {
            // ignore
        }
        if (simState == TelephonyManager.SIM_STATE_ABSENT) {
            dataConnection.set("stat_sys_no_sim", 0);
        } else if (hasService() && dataState == TelephonyManager.DATA_CONNECTED) {
            String s;
            switch (dataActivity) {
                case TelephonyManager.DATA_ACTIVITY_IN:
                    s = "in";
                    break;
                case TelephonyManager.DATA_ACTIVITY_OUT:
                    s = "out";
                    break;
                case TelephonyManager.DATA_ACTIVITY_INOUT:
                    s = "inandout";
                    break;
                default:
                    s = "connected";
                    break;
            }
            dataConnection.set("stat_sys_data_" + (inet == 1 ? "fully_" : "") + s + "_" + type, 0);
        } else {
            visible = false;
        }
        dataConnection.visible(visible);
    }

    // GPS (GnssStatus replaces the GPS_FIX_CHANGE broadcasts; needs location permission)
    android.location.GnssStatus.Callback gnss;
    android.location.LocationManager lm;

    void startGps() {
        try {
            lm = (android.location.LocationManager) svc.getSystemService(Context.LOCATION_SERVICE);
            gnss = new android.location.GnssStatus.Callback() {
                @Override
                public void onStarted() {
                    gps.set("stat_sys_gps_acquiring_anim", 0);
                    gps.visible(true);
                }

                @Override
                public void onFirstFix(int ttffMillis) {
                    gps.set("stat_sys_gps_on", 0);
                    gps.visible(true);
                }

                @Override
                public void onStopped() {
                    gps.visible(false);
                }
            };
            lm.registerGnssStatusCallback(gnss, handler);
        } catch (Throwable t) {
            gnss = null; // no permission: the GPS slot stays hidden
        }
    }

    void stopGps() {
        try {
            if (lm != null && gnss != null) {
                lm.unregisterGnssStatusCallback(gnss);
            }
        } catch (Throwable t) {
            // ignore
        }
    }
}
