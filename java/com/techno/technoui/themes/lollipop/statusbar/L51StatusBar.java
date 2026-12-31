package com.techno.technoui.themes.lollipop.statusbar;
import com.techno.technoui.themes.lollipop.L51Res;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.service.notification.StatusBarNotification;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.statusbar.BatStyle;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Android 5.1 PhoneStatusBarView (layout/status_bar.xml + system_icons.xml): 25dp, opaque black. */
public class L51StatusBar extends FrameLayout {
    static final float ICON_ALPHA = 0.9f; // status_bar_icon_drawing_alpha (90%)

    final AccessibilityService svc;
    final LinearLayout contents, iconArea, systemIcons;
    final View notifArea;
    final TextView clock;
    final L51Signal signal;
    final View battery; // referenced by reflection (BatStyle)
    final int iconSize, drawSize;
    final ImageView more;

    public final class Merger extends LinearLayout {
        Merger(Context c) {
            super(c);
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
        }

        @Override
        protected void onMeasure(int w, int h) {
            super.onMeasure(w, h);
            int cap = Math.max(0, MeasureSpec.getSize(w) / iconSize);
            int n = getChildCount();
            boolean over = n > cap;
            int keep = over ? Math.max(0, cap - 1) : n;
            boolean changed = false;
            for (int i = 0; i < n; i++) {
                int vis = i < keep ? VISIBLE : GONE;
                if (getChildAt(i).getVisibility() != vis) {
                    getChildAt(i).setVisibility(vis);
                    changed = true;
                }
            }
            int mv = over ? VISIBLE : GONE;
            if (more.getVisibility() != mv) {
                more.setVisibility(mv);
                changed = true;
            }
            if (changed) {
                super.onMeasure(w, h);
            }
        }
    }

    final Merger merger;

    public L51StatusBar(AccessibilityService s) {
        super(s);
        svc = s;
        float d = s.getResources().getDisplayMetrics().density;
        iconSize = L51Res.dp(s, 24); // @android:dimen/status_bar_icon_size
        drawSize = L51Res.dp(s, 17); // status_bar_icon_drawing_size
        setBackgroundColor(0xff000000); // system_bar_background

        contents = new LinearLayout(s);
        contents.setOrientation(LinearLayout.HORIZONTAL);
        int extra = IcsSettings.sidePaddingPx(s);
        contents.setPadding(L51Res.dp(s, 6) + extra, 0, L51Res.dp(s, 8) + extra, 0);

        // notification_icon_area
        LinearLayout left = new LinearLayout(s);
        left.setOrientation(LinearLayout.HORIZONTAL);
        notifArea = left;
        more = new ImageView(s);
        more.setImageDrawable(L51Res.drawable(s, "stat_notify_more"));
        more.setVisibility(GONE);
        merger = new Merger(s);
        left.addView(more, new LinearLayout.LayoutParams(iconSize, -1));
        // IconMerger: icons first, then the "more" dot (moved here to follow the icons)
        left.removeView(more);
        left.addView(merger, new LinearLayout.LayoutParams(-2, -1));
        left.addView(more, new LinearLayout.LayoutParams(iconSize, -1));
        contents.addView(left, new LinearLayout.LayoutParams(0, -1, 1f));

        // system_icon_area
        iconArea = new LinearLayout(s);
        iconArea.setOrientation(LinearLayout.HORIZONTAL);
        systemIcons = new LinearLayout(s);
        systemIcons.setGravity(Gravity.CENTER_VERTICAL);
        signal = new L51Signal(s);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-2, -2);
        slp.setMarginStart(Math.round(2.5f * d));
        systemIcons.addView(signal, slp);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(Math.round(9.5f * d), Math.round(14.5f * d));
        blp.gravity = Gravity.CENTER_VERTICAL;
        battery = new L51Battery(s);
        systemIcons.addView(battery, blp);
        iconArea.addView(systemIcons, new LinearLayout.LayoutParams(-2, -1));

        clock = new TextView(s);
        clock.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f); // status_bar_clock_size
        clock.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        clock.setTextColor(Color.WHITE);
        clock.setSingleLine(true);
        clock.setPaddingRelative(L51Res.dp(s, 7), 0, 0, 0);
        clock.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        iconArea.addView(clock, new LinearLayout.LayoutParams(-2, -1));
        contents.addView(iconArea, new LinearLayout.LayoutParams(-2, -1));
        addView(contents, new FrameLayout.LayoutParams(-1, -1));

        // PhoneStatusBarTransitions, MODE_OPAQUE
        notifArea.setAlpha(ICON_ALPHA);
        signal.setAlpha(ICON_ALPHA);
        battery.setAlpha(ICON_ALPHA);
        clock.setAlpha(ICON_ALPHA);
        updateClock();
        BatStyle.install(this);
    }

    final BroadcastReceiver timeRx = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            updateClock();
        }
    };

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_TIME_TICK);
        f.addAction(Intent.ACTION_TIME_CHANGED);
        f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        f.addAction(Intent.ACTION_CONFIGURATION_CHANGED);
        getContext().registerReceiver(timeRx, f);
        updateClock();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            getContext().unregisterReceiver(timeRx);
        } catch (Throwable t) {
            // ignore
        }
    }

    void updateClock() {
        boolean is24 = DateFormat.is24HourFormat(getContext());
        String f = DateFormat.getBestDateTimePattern(Locale.getDefault(), is24 ? "Hm" : "hm");
        f = f.replace("a", "").replace(" ", "").replace(" ", "").trim(); // AM_PM_STYLE_GONE
        clock.setText(new SimpleDateFormat(f, Locale.getDefault()).format(new Date()));
    }

    /** Notification icons (StatusBarIconView: 24dp slot, 17dp drawing size). */
    public void setNotifications(StatusBarNotification[] list) {
        merger.removeAllViews();
        if (list == null) {
            return;
        }
        for (StatusBarNotification n : list) {
            if (n == null) {
                continue;
            }
            Notification nt = n.getNotification();
            try {
                Context pc = svc.createPackageContext(n.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
                Drawable dr = pc.getResources().getDrawable(nt.icon);
                if (dr == null) {
                    continue;
                }
                dr = dr.mutate();
                dr.setLevel(nt.iconLevel);
                ImageView v = new ImageView(svc);
                v.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int px = (iconSize - drawSize) / 2;
                v.setPadding(px, 0, px, 0);
                v.setImageDrawable(dr);
                v.setColorFilter(0xffffffff, PorterDuff.Mode.SRC_IN);
                v.setAdjustViewBounds(false);
                merger.addView(v, new LinearLayout.LayoutParams(iconSize, -1));
            } catch (Throwable t) {
                // skip icon
            }
        }
    }

    public static WindowManager.LayoutParams windowParams(Context c) {
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1,
                IcsSettings.statusBarThicknessPx(c), 2032, 0x1000328, -3);
        p.gravity = 0x30;
        p.setTitle("L51StatusBar");
        return p;
    }
}
