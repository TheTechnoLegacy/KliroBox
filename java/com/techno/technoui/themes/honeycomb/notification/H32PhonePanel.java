package com.techno.technoui.themes.honeycomb.notification;
import com.techno.technoui.themes.honeycomb.statusbar.H32PhoneBar;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.os.Handler;
import android.os.SystemClock;
import android.service.notification.StatusBarNotification;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RemoteViews;
import android.widget.ScrollView;
import android.widget.TextView;

import com.techno.technoui.themes.common.notification.FastSwipe;
import com.techno.technoui.settings.customfont.Fonts;
import com.techno.technoui.UiNotificationListener;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.util.ArrayList;
import java.util.Date;

/**
 * Android 2.3 (Gingerbread) notification shade: port of the expanded view / tracking view / close handle and the
 * windowshade physics of SystemUI's StatusBarService (gingerbread-release).
 */
public class H32PhonePanel extends FrameLayout {
    static final int EXPANDED_LEAVE_ALONE = -10000;
    static final int EXPANDED_FULL_OPEN = -10001;
    static final int ANIM_FRAME_DURATION = 1000 / 60;

    final AccessibilityService svc;
    final WindowManager wm;
    final Handler handler = new Handler();
    final float density;
    final float physScale; // AOSP constants are px at hdpi (1.5)

    int statusBarH, panelW, panelH, displayH, edgeBorder, closeH;
    WindowManager.LayoutParams params;
    boolean attached;

    // views
    final FrameLayout slider;
    final LinearLayout expandedView;
    final ScrollView scroll;
    final LinearLayout ongoingItems, latestItems;
    final TextView noNotificationsTitle, ongoingTitle, latestTitle, clearButton, carrier;
    final ImageView closeView;

    // state
    boolean expanded, expandedVisible, tracking, animating, animatingReveal;
    int trackingPosition, viewDelta;
    VelocityTracker velocityTracker;
    long curAnimationTime, animLastTime;
    float animY, animVel, animAccel, displayHeight;
    final ArrayList<Entry> ongoing = new ArrayList<Entry>();
    final ArrayList<Entry> latest = new ArrayList<Entry>();

    public static final class Entry {
        StatusBarNotification sbn;
        View row;
        boolean ok;
    }

    final Runnable animateRunnable = new Runnable() {
        @Override
        public void run() {
            doAnimation();
        }
    };
    final Runnable revealRunnable = new Runnable() {
        @Override
        public void run() {
            doRevealAnimation();
        }
    };

    // ------------------------------------------------------------------ units
    int dp(float v) {
        return Math.round(v * density);
    }

    int sp(float v) {
        return Math.round(v * svc.getResources().getDisplayMetrics().scaledDensity);
    }

    Drawable res(String name) {
        try {
            int id = svc.getResources().getIdentifier("h32p_" + name, "drawable", svc.getPackageName());
            return id == 0 ? null : svc.getResources().getDrawable(id);
        } catch (Throwable t) {
            return null;
        }
    }

    TextView text(float sp, int color, boolean bold) {
        TextView t = new TextView(svc);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setTypeface(Typeface.DEFAULT, bold ? Typeface.BOLD : Typeface.NORMAL);
        return t;
    }

    // ------------------------------------------------------------------ construction (status_bar_expanded.xml)
    public H32PhonePanel(AccessibilityService s) {
        super(s);
        svc = s;
        wm = (WindowManager) s.getSystemService("window");
        density = s.getResources().getDisplayMetrics().density;
        physScale = density / 1.5f;
        computeGeometry();
        setVisibility(GONE);

        slider = new FrameLayout(s);
        addView(slider, new FrameLayout.LayoutParams(-1, -1));

        // tracking view: #212121 filler + close handle
        LinearLayout track = new LinearLayout(s);
        track.setOrientation(LinearLayout.VERTICAL);
        // TrackingPatternView: status_bar_background tiled
        View filler = new View(s);
        Drawable tex = res("status_bar_background");
        if (tex instanceof android.graphics.drawable.NinePatchDrawable) {
            try {
                android.graphics.Bitmap tb = android.graphics.BitmapFactory.decodeResource(svc.getResources(),
                        svc.getResources().getIdentifier("h32p_status_bar_background", "drawable", svc.getPackageName()));
                android.graphics.drawable.BitmapDrawable bd = new android.graphics.drawable.BitmapDrawable(svc.getResources(), tb);
                bd.setTileModeXY(android.graphics.Shader.TileMode.REPEAT, android.graphics.Shader.TileMode.REPEAT);
                bd.setDither(false);
                tex = bd;
            } catch (Throwable t) {
                tex = null;
            }
        }
        if (tex != null) {
            filler.setBackground(tex);
        } else {
            filler.setBackgroundColor(0xff212121);
        }
        track.addView(filler, new LinearLayout.LayoutParams(-1, 0, 1f));
        closeView = new ImageView(s);
        closeView.setScaleType(ImageView.ScaleType.FIT_XY);
        Drawable close = res("shade_handlebar");
        closeView.setImageDrawable(close);
        closeView.setOnTouchListener(new OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent e) {
                // CloseDragHandle: always consume so the whole gesture reaches interceptTouchEvent
                interceptTouchEvent(e);
                return true;
            }
        });
        track.addView(closeView, new LinearLayout.LayoutParams(-1, -2));
        slider.addView(track, new FrameLayout.LayoutParams(-1, -1));
        closeH = close != null ? close.getIntrinsicHeight() : dp(24);

        // expanded view
        expandedView = new LinearLayout(s);
        expandedView.setOrientation(LinearLayout.VERTICAL);
        FrameLayout.LayoutParams elp = new FrameLayout.LayoutParams(-1, -1);
        elp.bottomMargin = closeH;
        slider.addView(expandedView, elp);

        // title bar
        LinearLayout titleBar = new LinearLayout(s);
        titleBar.setOrientation(LinearLayout.HORIZONTAL);
        titleBar.setBackground(res("shade_header_background"));
        Rect pad = new Rect();
        if (titleBar.getBackground() != null) {
            titleBar.getBackground().getPadding(pad);
        }
        titleBar.setPadding(pad.left, pad.top + dp(3), pad.right + dp(3), pad.bottom + dp(5));
        carrier = text(22f, 0xffbebebe, false);
        carrier.setPadding(dp(4), 0, 0, dp(1));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, -2, 1f);
        clp.topMargin = dp(1);
        clp.leftMargin = dp(5);
        clp.gravity = Gravity.CENTER_VERTICAL;
        titleBar.addView(carrier, clp);
        clearButton = text(14f, 0xff000000, false);
        clearButton.setText("Clear");
        clearButton.setGravity(Gravity.CENTER);
        clearButton.setBackground(res("btn_default_small"));
        Rect bp = new Rect();
        if (clearButton.getBackground() != null) {
            clearButton.getBackground().getPadding(bp);
        }
        clearButton.setPadding(dp(15), bp.top, dp(15), bp.bottom);
        clearButton.setClickable(true);
        clearButton.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    UiNotificationListener.cancelAll();
                } catch (Throwable t) {
                    // ignore
                }
                animateCollapse();
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(-2, -2);
        blp.gravity = Gravity.CENTER_VERTICAL;
        blp.topMargin = dp(4);
        blp.bottomMargin = dp(1);
        titleBar.addView(clearButton, blp);
        expandedView.addView(titleBar, new LinearLayout.LayoutParams(-1, -2));

        // scroll area + shadow
        FrameLayout frame = new FrameLayout(s);
        expandedView.addView(frame, new LinearLayout.LayoutParams(-1, 0, 1f));
        scroll = new ScrollView(s);
        scroll.setVerticalFadingEdgeEnabled(false);
        scroll.setOverScrollMode(OVER_SCROLL_IF_CONTENT_SCROLLS);
        frame.addView(scroll, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout list = new LinearLayout(s);
        list.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(list, new ViewGroup.LayoutParams(-1, -2));
        noNotificationsTitle = title("No notifications");
        ongoingTitle = title("Ongoing");
        latestTitle = title("Notifications");
        ongoingItems = new LinearLayout(s);
        ongoingItems.setOrientation(LinearLayout.VERTICAL);
        latestItems = new LinearLayout(s);
        latestItems.setOrientation(LinearLayout.VERTICAL);
        list.addView(noNotificationsTitle, new LinearLayout.LayoutParams(-1, -2));
        list.addView(ongoingTitle, new LinearLayout.LayoutParams(-1, -2));
        list.addView(ongoingItems, new LinearLayout.LayoutParams(-1, -2));
        list.addView(latestTitle, new LinearLayout.LayoutParams(-1, -2));
        list.addView(latestItems, new LinearLayout.LayoutParams(-1, -2));
        ImageView shadow = new ImageView(s);
        shadow.setImageDrawable(res("title_bar_shadow"));
        shadow.setScaleType(ImageView.ScaleType.FIT_XY);
        frame.addView(shadow, new FrameLayout.LayoutParams(-1, -1));

        setAreThereNotifications();
        updateNetworkName(false, null, false, null);
        slider.setTranslationY(-panelH);
        trackingPosition = -displayH;
        Fonts.apply(this);
    }

    TextView title(String s) {
        TextView t = text(14f, 0xffffffff, true); // TextAppearance.StatusBar.Title (textColorPrimary, Holo)
        t.setBackground(res("title_bar_portrait"));
        t.setPadding(dp(5), 0, 0, 0);
        t.setText(s);
        return t;
    }

    void computeGeometry() {
        DisplayMetrics real = new DisplayMetrics();
        wm.getDefaultDisplay().getRealMetrics(real);
        boolean land = svc.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
        statusBarH = H32PhoneBar.heightPx(svc);
        boolean nav = IcsSettings.isNavBarEnabled(svc);
        if (nav) {
            if (land) {
                panelW = real.widthPixels - IcsSettings.navBarThicknessPx(svc, true);
                panelH = real.heightPixels - statusBarH;
            } else {
                panelW = real.widthPixels;
                panelH = real.heightPixels - statusBarH - IcsSettings.navBarThicknessPx(svc, false);
            }
        } else {
            panelW = real.widthPixels;
            panelH = real.heightPixels - statusBarH;
        }
        displayH = statusBarH + panelH;
        edgeBorder = dp(5);
    }

    // ------------------------------------------------------------------ carrier label
    final BroadcastReceiver spnReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            updateNetworkName(i.getBooleanExtra("showSpn", false), i.getStringExtra("spn"),
                    i.getBooleanExtra("showPlmn", false), i.getStringExtra("plmn"));
        }
    };

    void updateNetworkName(boolean showSpn, String spn, boolean showPlmn, String plmn) {
        StringBuilder str = new StringBuilder();
        boolean something = false;
        if (showPlmn && plmn != null) {
            str.append(plmn);
            something = true;
        }
        if (showSpn && spn != null) {
            if (something) {
                str.append('\n');
            }
            str.append(spn);
            something = true;
        }
        if (!something) {
            try {
                String op = ((TelephonyManager) svc.getSystemService(Context.TELEPHONY_SERVICE)).getNetworkOperatorName();
                if (op != null && op.length() > 0) {
                    str.append(op);
                    something = true;
                }
            } catch (Throwable t) {
                // ignore
            }
        }
        carrier.setText(something ? str.toString() : "(No service)");
    }

    // ------------------------------------------------------------------ attach / detach
    public void attach() {
        if (attached) {
            return;
        }
        params = new WindowManager.LayoutParams(panelW, panelH, 2032, 0x318, -3);
        params.gravity = Gravity.TOP | Gravity.LEFT;
        params.x = 0;
        params.y = statusBarH;
        params.setTitle("H32PhonePanel");
        wm.addView(this, params);
        attached = true;
        try {
            Intent sticky = svc.registerReceiver(spnReceiver, new IntentFilter("android.provider.Telephony.SPN_STRINGS_UPDATED"));
            if (sticky != null) {
                spnReceiver.onReceive(svc, sticky);
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    public void detach() {
        handler.removeCallbacks(animateRunnable);
        handler.removeCallbacks(revealRunnable);
        try {
            svc.unregisterReceiver(spnReceiver);
        } catch (Throwable t) {
            // ignore
        }
        if (attached) {
            try {
                wm.removeViewImmediate(this);
            } catch (Throwable t) {
                // ignore
            }
            attached = false;
        }
    }

    public boolean isOpen() {
        return expandedVisible;
    }

    public void expand() {
        if (false) {
            return;
        }
        animateExpand();
    }

    public void collapse() {
        animateCollapse();
    }

    // ------------------------------------------------------------------ notifications
    public void setNotifications(StatusBarNotification[] list) {
        ongoingItems.removeAllViews();
        latestItems.removeAllViews();
        ongoing.clear();
        latest.clear();
        if (list != null) {
            for (StatusBarNotification n : list) {
                if (n != null) {
                    add(n);
                }
            }
        }
        setAreThereNotifications();
        Fonts.apply(this);
    }

    /** NotificationData.add: kept sorted by Notification.when (ascending). */
    void add(StatusBarNotification n) {
        boolean isOngoing = (n.getNotification().flags & Notification.FLAG_ONGOING_EVENT) != 0;
        ArrayList<Entry> l = isOngoing ? ongoing : latest;
        LinearLayout parent = isOngoing ? ongoingItems : latestItems;
        Entry e = new Entry();
        e.sbn = n;
        e.row = makeRow(n, parent);
        e.ok = e.row != null;
        if (!e.ok) {
            return;
        }
        int idx = l.size();
        for (int i = 0; i < l.size(); i++) {
            if (l.get(i).sbn.getNotification().when > n.getNotification().when) {
                idx = i;
                break;
            }
        }
        l.add(idx, e);
        parent.addView(e.row, idx);
    }

    void setAreThereNotifications() {
        boolean og = !ongoing.isEmpty();
        boolean lt = !latest.isEmpty();
        boolean clearable = false;
        for (Entry e : latest) {
            if ((e.sbn.getNotification().flags & Notification.FLAG_NO_CLEAR) == 0) {
                clearable = true;
            }
        }
        clearButton.setVisibility(clearable ? VISIBLE : INVISIBLE);
        ongoingTitle.setVisibility(og ? VISIBLE : GONE);
        latestTitle.setVisibility(lt ? VISIBLE : GONE);
        noNotificationsTitle.setVisibility(og || lt ? GONE : VISIBLE);
    }

    /** status_bar_latest_event.xml: 65sp row = 64sp LatestItemView + divider. */
    View makeRow(final StatusBarNotification n, ViewGroup parent) {
        LinearLayout row = new LinearLayout(svc);
        row.setOrientation(LinearLayout.VERTICAL);
        FrameLayout content = new FrameLayout(svc) {
            @Override
            public boolean dispatchTouchEvent(MotionEvent ev) {
                return onTouchEvent(ev); // LatestItemView
            }
        };
        content.setBackground(res("status_bar_item_background"));
        content.setFocusable(true);
        content.setClickable(true);
        content.setPadding(0, 0, sp(6), 0);
        content.setDescendantFocusability(FOCUS_BLOCK_DESCENDANTS);
        final PendingIntent ci = n.getNotification().contentIntent;
        content.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    if (ci != null) {
                        ci.send();
                    }
                } catch (Throwable t) {
                    // cancelled
                }
                if ((n.getNotification().flags & Notification.FLAG_AUTO_CANCEL) != 0) {
                    try {
                        UiNotificationListener.cancel(n.getKey());
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                animateCollapse();
            }
        });
        View inner = null;
        RemoteViews rv = n.getNotification().contentView;
        if (rv != null) {
            try {
                inner = rv.apply(svc, content);
            } catch (Throwable t) {
                inner = null;
            }
        }
        if (inner == null) {
            inner = defaultContent(n);
        }
        content.addView(inner);
        row.addView(content, new LinearLayout.LayoutParams(-1, sp(64)));
        View div = new View(svc);
        div.setBackground(res("divider_horizontal_bright"));
        row.addView(div, new LinearLayout.LayoutParams(-1, -2));
        row.setLayoutParams(new LinearLayout.LayoutParams(-1, sp(65)));
        return row;
    }

    /** status_bar_latest_event_content.xml as filled by Notification.setLatestEventInfo(). */
    View defaultContent(StatusBarNotification sbn) {
        Notification nt = sbn.getNotification();
        CharSequence title = nt.extras.getCharSequence(Notification.EXTRA_TITLE);
        CharSequence text = nt.extras.getCharSequence(Notification.EXTRA_TEXT);
        LinearLayout root = new LinearLayout(svc);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(5), dp(7), 0, 0);
        root.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));

        LinearLayout r1 = new LinearLayout(svc);
        r1.setPadding(0, dp(3), 0, 0);
        ImageView icon = new ImageView(svc);
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        Drawable d = smallIcon(sbn);
        if (d == null) {
            d = res("arrow_down_float");
        }
        icon.setImageDrawable(d);
        r1.addView(icon, new LinearLayout.LayoutParams(dp(25), dp(25)));
        TextView t = text(18f, 0xff000000, true); // TextAppearance.StatusBar.EventContent.Title (18sp bold, textColorPrimaryInverse)
        t.setSingleLine(true);
        t.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        t.setHorizontalFadingEdgeEnabled(true);
        t.setPadding(dp(4), 0, 0, 0);
        t.setText(title != null ? title : appLabel(sbn));
        r1.addView(t, new LinearLayout.LayoutParams(-1, -2, 1f));
        root.addView(r1, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout r2 = new LinearLayout(svc);
        TextView tx = text(14f, 0xff000000, false); // EventContent (textAppearanceSmall, textColorPrimaryInverse)
        tx.setSingleLine(true);
        tx.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        tx.setHorizontalFadingEdgeEnabled(true);
        tx.setPadding(dp(4), 0, 0, 0);
        tx.setText(text);
        r2.addView(tx, new LinearLayout.LayoutParams(-2, -2, 1f));
        if (nt.when != 0) {
            TextView tm = text(14f, 0xff000000, false);
            tm.setSingleLine(true);
            tm.setPadding(0, 0, dp(5), 0);
            tm.setText(timeText(nt.when));
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(-2, -2);
            tlp.leftMargin = dp(4);
            r2.addView(tm, tlp);
        }
        root.addView(r2, new LinearLayout.LayoutParams(-1, -2));
        return root;
    }

    CharSequence timeText(long when) {
        Date d = new Date(when);
        if (android.text.format.DateUtils.isToday(when)) {
            return android.text.format.DateFormat.getTimeFormat(svc).format(d);
        }
        return android.text.format.DateFormat.getDateFormat(svc).format(d);
    }

    CharSequence appLabel(StatusBarNotification sbn) {
        try {
            return svc.getPackageManager().getApplicationLabel(svc.getPackageManager().getApplicationInfo(sbn.getPackageName(), 0));
        } catch (Throwable t) {
            return sbn.getPackageName();
        }
    }

    /** Modern small icons are white silhouettes: tint them dark so they read on the light 2.3 item background. */
    Drawable smallIcon(StatusBarNotification sbn) {
        try {
            Icon i = sbn.getNotification().getSmallIcon();
            if (i == null) {
                return null;
            }
            Context pc = svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
            Drawable d = i.loadDrawable(pc);
            if (d != null) {
                int c = sbn.getNotification().color;
                d = d.mutate();
                d.setColorFilter(c != 0 ? c : 0xff555555, PorterDuff.Mode.SRC_IN);
            }
            return d;
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ StatusBarService: position / physics
    void makeExpandedVisible() {
        if (expandedVisible) {
            return;
        }
        expandedVisible = true;
        updateExpandedViewPos(EXPANDED_LEAVE_ALONE);
        params.flags &= ~0x10;
        try {
            wm.updateViewLayout(this, params);
        } catch (Throwable t) {
            // ignore
        }
        setVisibility(VISIBLE);
        H32PhoneBar.panelVisible(true);
    }

    public void animateExpand() {
        if (expanded) {
            return;
        }
        prepareTracking(0, true);
        performFling(0, 2000.0f * physScale, true);
    }

    public void animateCollapse() {
        if (!expandedVisible) {
            return;
        }
        int y = animating ? (int) animY : displayH - 1;
        // Let the fling think that we're open so it goes in the right direction
        expanded = true;
        prepareTracking(y, false);
        performFling(y, -2000.0f * physScale, true);
    }

    void performExpand() {
        if (expanded) {
            return;
        }
        expanded = true;
        makeExpandedVisible();
        updateExpandedViewPos(EXPANDED_FULL_OPEN);
    }

    void performCollapse() {
        if (!expandedVisible) {
            return;
        }
        expandedVisible = false;
        params.flags |= 0x10;
        try {
            wm.updateViewLayout(this, params);
        } catch (Throwable t) {
            // ignore
        }
        setVisibility(GONE);
        H32PhoneBar.panelVisible(false);
        scroll.scrollTo(0, 0);
        if (!expanded) {
            return;
        }
        expanded = false;
    }

    void doAnimation() {
        if (animating) {
            incrementAnim();
            if (animY >= displayH - 1) {
                animating = false;
                updateExpandedViewPos(EXPANDED_FULL_OPEN);
                performExpand();
            } else if (animY < statusBarH) {
                animating = false;
                updateExpandedViewPos(0);
                performCollapse();
            } else {
                updateExpandedViewPos((int) animY);
                curAnimationTime += ANIM_FRAME_DURATION;
                handler.postAtTime(animateRunnable, curAnimationTime);
            }
        }
    }

    void stopTracking() {
        tracking = false;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            velocityTracker = null;
        }
    }

    void incrementAnim() {
        long now = SystemClock.uptimeMillis();
        float t = ((float) (now - animLastTime)) / 1000; // ms -> s
        final float y = animY;
        final float v = animVel; // px/s
        final float a = animAccel; // px/s/s
        animY = y + (v * t) + (0.5f * a * t * t);
        animVel = v + (a * t);
        animLastTime = now;
    }

    void doRevealAnimation() {
        final int h = closeH + statusBarH;
        if (animatingReveal && animating && animY < h) {
            incrementAnim();
            if (animY >= h) {
                animY = h;
                updateExpandedViewPos((int) animY);
            } else {
                updateExpandedViewPos((int) animY);
                curAnimationTime += ANIM_FRAME_DURATION;
                handler.postAtTime(revealRunnable, curAnimationTime);
            }
        }
    }

    void prepareTracking(int y, boolean opening) {
        tracking = true;
        velocityTracker = VelocityTracker.obtain();
        if (opening) {
            animAccel = 2000.0f * physScale;
            animVel = 200 * physScale;
            animY = statusBarH;
            updateExpandedViewPos((int) animY);
            animating = true;
            animatingReveal = true;
            handler.removeCallbacks(animateRunnable);
            handler.removeCallbacks(revealRunnable);
            long now = SystemClock.uptimeMillis();
            animLastTime = now;
            curAnimationTime = now + ANIM_FRAME_DURATION;
            animating = true;
            handler.postAtTime(revealRunnable, curAnimationTime);
            makeExpandedVisible();
        } else {
            // it's open, close it?
            if (animating) {
                animating = false;
                handler.removeCallbacks(animateRunnable);
            }
            updateExpandedViewPos(y + viewDelta);
        }
    }

    void performFling(int y, float vel, boolean always) {
        animatingReveal = false;
        displayHeight = displayH;
        animY = y;
        animVel = vel;
        final float v200 = 200.0f * physScale;
        if (expanded) {
            if (!always && (vel > v200 || (y > (displayHeight - 25) && vel > -v200))) {
                // expanded, but they didn't move sufficiently to cause us to retract
                animAccel = 2000.0f * physScale;
                if (vel < 0) {
                    animVel = 0;
                }
            } else {
                animAccel = -2000.0f * physScale;
                if (vel > 0) {
                    animVel = 0;
                }
            }
        } else {
            if (always || (vel > v200 || (y > (displayHeight / 2) && vel > -v200))) {
                animAccel = 2000.0f * physScale;
                if (vel < 0) {
                    animVel = 0;
                }
            } else {
                animAccel = -2000.0f * physScale;
                if (vel > 0) {
                    animVel = 0;
                }
            }
        }
        long now = SystemClock.uptimeMillis();
        animLastTime = now;
        curAnimationTime = now + ANIM_FRAME_DURATION;
        animating = true;
        handler.removeCallbacks(animateRunnable);
        handler.removeCallbacks(revealRunnable);
        handler.postAtTime(animateRunnable, curAnimationTime);
        stopTracking();
    }

    /** Raw-screen-coordinate touch handling shared by the status bar and the close handle. */
    public boolean interceptTouchEvent(MotionEvent event) {
        if (false) {
            return false; // DISABLE_EXPAND while the recent apps dialog is up
        }
        if (com.techno.technoui.themes.common.notification.TapOpen.intercept(this, event)) {
            return true;
        }
        FastSwipe.track(event);
        final int statusBarSize = statusBarH;
        final int hitSize = statusBarSize * 2;
        final int action = event.getAction();
        if (action == MotionEvent.ACTION_DOWN) {
            final int y = (int) event.getRawY();
            if (!expanded) {
                viewDelta = statusBarSize - y;
            } else {
                // top of the tracking view on screen + its height == position of the handle's bottom edge
                viewDelta = trackingPosition + panelH - y;
            }
            if ((!expanded && y < hitSize) || (expanded && y > (displayH - hitSize))) {
                // drop events at the edge of the screen
                int x = (int) event.getRawX();
                if (x >= edgeBorder && x < panelW - edgeBorder) {
                    prepareTracking(y, !expanded);
                    velocityTracker.addMovement(event);
                }
            }
        } else if (tracking) {
            velocityTracker.addMovement(event);
            final int minY = statusBarSize + closeH;
            if (action == MotionEvent.ACTION_MOVE) {
                int y = (int) event.getRawY();
                if (animatingReveal && y < minY) {
                    // nothing
                } else {
                    animatingReveal = false;
                    updateExpandedViewPos(y + viewDelta);
                }
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                velocityTracker.computeCurrentVelocity(1000);
                float yVel = velocityTracker.getYVelocity();
                boolean negative = yVel < 0;
                float xVel = velocityTracker.getXVelocity();
                if (xVel < 0) {
                    xVel = -xVel;
                }
                float maxX = 150.0f * physScale;
                if (xVel > maxX) {
                    xVel = maxX; // limit how much we care about the x axis
                }
                float vel = (float) Math.hypot(yVel, xVel);
                if (negative) {
                    vel = -vel;
                }
                vel = FastSwipe.adjust(event, vel);
                performFling((int) event.getRawY(), vel, false);
            }
        }
        return false;
    }

    void updateExpandedViewPos(int expandedPosition) {
        final int h = statusBarH;
        final int disph = displayH;
        // If the expanded view is not visible, make sure it's still off screen.
        if (!expandedVisible) {
            trackingPosition = -disph;
            slider.setTranslationY(-panelH);
            return;
        }
        int pos;
        if (expandedPosition == EXPANDED_FULL_OPEN) {
            pos = h;
        } else if (expandedPosition == EXPANDED_LEAVE_ALONE) {
            pos = trackingPosition;
        } else {
            if (expandedPosition <= disph) {
                pos = expandedPosition;
            } else {
                pos = disph;
            }
            pos -= disph - h;
        }
        trackingPosition = pos;
        // the panel window starts at the status bar's bottom, so window coordinates are screen - h
        slider.setTranslationY(pos - h);
    }
}
