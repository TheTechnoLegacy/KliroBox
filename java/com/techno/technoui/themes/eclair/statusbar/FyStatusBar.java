package com.techno.technoui.themes.eclair.statusbar;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.TranslateAnimation;
import android.widget.FrameLayout;
import android.widget.ImageSwitcher;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.techno.technoui.settings.customfont.Fonts;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.statusbar.BatStyle;
import com.techno.technoui.themes.petitfour.notification.ClassicPanel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;

/**
 * The Android 1.0-2.2 status bar: port of com.android.server.status.StatusBarView, status_bar.xml
 * and the status bar half of StatusBarService.
 */
public class FyStatusBar extends FrameLayout {
    private final AccessibilityService service;
    private final float density;
    private final int iconSize;
    private final LinearLayout icons;
    private final IconMerger notificationIcons;
    private final LinearLayout ticker;
    private final DateView date;
    private final StatusBarPolicy policy;
    private final Ticker tickerQueue;
    /** read by name by BatStyle */
    private final View battery;
    private final HashMap<String, String> tickerTexts = new HashMap<String, String>();
    private boolean ticking;
    private Runnable pullDownListener;
    private View.OnTouchListener touchListener;
    private float downY;
    private boolean fired;

    public FyStatusBar(AccessibilityService accessibilityService) {
        super(accessibilityService);
        service = accessibilityService;
        Context c = accessibilityService;
        density = getResources().getDisplayMetrics().density;
        iconSize = Math.min(dp(25), heightPx(c));
        int side = IcsSettings.sidePaddingPx(c);
        setBackgroundResource(res("sb_statusbar_background"));

        icons = new LinearLayout(c);
        notificationIcons = new IconMerger(c);
        notificationIcons.setPadding(dp(6) + side, 0, 0, 0);
        notificationIcons.setGravity(Gravity.CENTER_VERTICAL);
        icons.addView(notificationIcons, new LinearLayout.LayoutParams(0, -1, 1f));
        LinearLayout statusIcons = new LinearLayout(c);
        statusIcons.setPadding(0, 0, dp(6) + side, 0);
        statusIcons.setGravity(Gravity.CENTER_VERTICAL);
        icons.addView(statusIcons, new LinearLayout.LayoutParams(-2, -1));
        addView(icons, new FrameLayout.LayoutParams(-1, -1));

        StatusBarIcon[] slots = new StatusBarIcon[8];
        for (int i = 0; i < slots.length; i++) {
            slots[i] = new StatusBarIcon(c, iconSize);
            statusIcons.addView(slots[i].view);
        }
        // the clock is a text icon: 16sp bold black, 6px of left padding (4dp on the hdpi phones of 2.x)
        String era = android.preference.PreferenceManager.getDefaultSharedPreferences(c)
                .getString("classic_era", "20");
        int textPad = dp("20".equals(era) ? 4 : 6);
        TextView clock = new TextView(c);
        clock.setTextSize(16);
        clock.setTextColor(0xff000000);
        clock.setTypeface(Typeface.DEFAULT_BOLD);
        clock.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
        clock.setPadding(textPad, 0, 0, 0);
        clock.setSingleLine(true);
        statusIcons.addView(clock, new LinearLayout.LayoutParams(-2, -1));
        battery = slots[6].view;
        policy = new StatusBarPolicy(c, slots[0], slots[1], slots[2], slots[3], slots[4], slots[5],
                slots[6], slots[7], clock);

        ticker = new LinearLayout(c);
        ticker.setPadding(dp(6) + side, 0, side, 0);
        ticker.setAnimationCacheEnabled(false);
        ImageSwitcher tickerIcon = new ImageSwitcher(c);
        tickerIcon.addView(tickerImage(c), new FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER_VERTICAL));
        tickerIcon.addView(tickerImage(c), new FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER_VERTICAL));
        LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(-2, -1);
        iconLp.rightMargin = dp(8);
        ticker.addView(tickerIcon, iconLp);
        TickerView tickerText = new TickerView(c);
        tickerText.setPadding(0, dp(2), dp(10), 0);
        tickerText.addView(tickerLine(c), new FrameLayout.LayoutParams(-1, -2));
        tickerText.addView(tickerLine(c), new FrameLayout.LayoutParams(-1, -2));
        ticker.addView(tickerText, new LinearLayout.LayoutParams(0, -2, 1f));
        ticker.setVisibility(GONE);
        addView(ticker, new FrameLayout.LayoutParams(-1, -1));

        date = new DateView(c);
        date.setSingleLine(true);
        date.setTextSize(16);
        date.setTypeface(Typeface.DEFAULT_BOLD);
        date.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
        date.setTextColor(0xff000000);
        date.setBackgroundResource(res("sb_statusbar_background"));
        date.setPadding(textPad + side, 0, textPad, 0);
        date.setVisibility(INVISIBLE);
        addView(date, new FrameLayout.LayoutParams(-2, -1));

        tickerQueue = new MyTicker(tickerIcon, tickerText);
        tickerText.ticker = tickerQueue;

        tickerIcon.setInAnimation(pushUpIn());
        tickerIcon.setOutAnimation(pushUpOut());
        tickerText.setInAnimation(pushUpIn());
        tickerText.setOutAnimation(pushUpOut());

        // the "more" icon always comes first
        StatusBarIcon more = new StatusBarIcon(c, iconSize);
        more.setImageResource(res("sb_stat_notify_more"));
        notificationIcons.moreIcon = more;
        notificationIcons.addView(more.view);

        Fonts.apply(this);
        BatStyle.install(this);
        ClassicPanel.statusBar(this);
    }

    private int res(String name) {
        return getResources().getIdentifier(name, "drawable", getContext().getPackageName());
    }

    private int dp(int v) {
        return Math.round(v * density);
    }

    private ImageView tickerImage(Context c) {
        ImageView v = new ImageView(c);
        v.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        return v;
    }

    private TextView tickerLine(Context c) {
        TextView t = new TextView(c);
        t.setTextSize(14);
        t.setSingleLine(true);
        t.setTextColor(0xff000000);
        Fonts.apply(t);
        return t;
    }

    public static int heightPx(Context context) {
        return IcsSettings.statusBarThicknessPx(context);
    }

    public static WindowManager.LayoutParams windowParams(Context context) {
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-1, heightPx(context), 2032, 0x328, -1);
        lp.gravity = Gravity.TOP;
        lp.setTitle("IcsStatusBar");
        return lp;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        policy.start();
    }

    @Override
    protected void onDetachedFromWindow() {
        tickerQueue.cancel();
        policy.stop();
        super.onDetachedFromWindow();
    }

    // ---- StatusBarView.onLayout: the date is quantized to the icons ----

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);
        int oldDateRight = date.getRight();
        int newDateRight = getDateSize(notificationIcons, oldDateRight, getViewOffset(notificationIcons));
        if (newDateRight < 0) {
            ViewGroup statusIcons = (ViewGroup) icons.getChildAt(1);
            int offset = getViewOffset(statusIcons);
            if (oldDateRight < offset) {
                newDateRight = oldDateRight;
            } else {
                newDateRight = getDateSize(statusIcons, oldDateRight, offset);
                if (newDateRight < 0) {
                    newDateRight = r - l;
                }
            }
        }
        int max = r - l - getPaddingRight();
        if (newDateRight > max) {
            newDateRight = max;
        }
        date.layout(date.getLeft(), date.getTop(), newDateRight, date.getBottom());
    }

    private int getViewOffset(View v) {
        int offset = 0;
        while (v != this) {
            offset += v.getLeft();
            ViewParent p = v.getParent();
            v = (View) p;
        }
        return offset;
    }

    private int getDateSize(ViewGroup g, int w, int offset) {
        final int n = g.getChildCount();
        for (int i = 0; i < n; i++) {
            View v = g.getChildAt(i);
            int l = v.getLeft() + offset;
            int r = v.getRight() + offset;
            if (w >= l && w <= r) {
                return r;
            }
        }
        return -1;
    }

    // ---- notification panel: makeExpandedVisible() / performCollapse() ----

    public void setExpanded(boolean open) {
        notificationIcons.setVisibility(open ? INVISIBLE : VISIBLE);
        if (!open) {
            notificationIcons.startAnimation(fadeIn());
        }
        if (open && ticking) {
            return;
        }
        setDateViewVisibility(open, open ? fadeIn() : fadeOut());
    }

    private void setDateViewVisibility(boolean visible, Animation anim) {
        if (!visible && date.getVisibility() != VISIBLE) {
            return;
        }
        date.setUpdates(visible);
        date.setVisibility(visible ? VISIBLE : INVISIBLE);
        date.startAnimation(anim);
    }

    private boolean expanded() {
        return notificationIcons.getVisibility() == INVISIBLE;
    }

    // ---- MyTicker ----

    private final class MyTicker extends Ticker {
        MyTicker(ImageSwitcher i, TickerView t) {
            super(i, t);
        }

        @Override
        void tickerStarting() {
            ticking = true;
            icons.setVisibility(GONE);
            ticker.setVisibility(VISIBLE);
            ticker.startAnimation(pushUpIn());
            icons.startAnimation(pushUpOut());
            if (expanded()) {
                setDateViewVisibility(false, pushUpOut());
            }
        }

        @Override
        void tickerDone() {
            icons.setVisibility(VISIBLE);
            ticker.setVisibility(GONE);
            icons.startAnimation(pushDownIn());
            ticker.startAnimation(tickingDone(pushDownOut()));
            if (expanded()) {
                setDateViewVisibility(true, pushDownIn());
            }
        }

        @Override
        void tickerHalting() {
            icons.setVisibility(VISIBLE);
            ticker.setVisibility(GONE);
            icons.startAnimation(fadeIn());
            ticker.startAnimation(tickingDone(fadeOut()));
            if (expanded()) {
                setDateViewVisibility(true, fadeIn());
            }
        }
    }

    private Animation tickingDone(Animation a) {
        a.setAnimationListener(new Animation.AnimationListener() {
            @Override
            public void onAnimationStart(Animation animation) {
            }

            @Override
            public void onAnimationEnd(Animation animation) {
                ticking = false;
            }

            @Override
            public void onAnimationRepeat(Animation animation) {
            }
        });
        return a;
    }

    // ---- res/anim: push_up_*, push_down_* (config_longAnimTime), fade_* ----

    private static Animation push(float fromY, float toY, float fromA, float toA) {
        AnimationSet set = new AnimationSet(true);
        TranslateAnimation t = new TranslateAnimation(Animation.ABSOLUTE, 0, Animation.ABSOLUTE, 0,
                Animation.RELATIVE_TO_PARENT, fromY, Animation.RELATIVE_TO_PARENT, toY);
        t.setDuration(500);
        AlphaAnimation a = new AlphaAnimation(fromA, toA);
        a.setDuration(500);
        set.addAnimation(t);
        set.addAnimation(a);
        return set;
    }

    private static Animation pushUpIn() {
        return push(1, 0, 0, 1);
    }

    private static Animation pushUpOut() {
        return push(0, -1, 1, 0);
    }

    private static Animation pushDownIn() {
        return push(-1, 0, 0, 1);
    }

    private static Animation pushDownOut() {
        return push(0, 1, 1, 0);
    }

    private static Animation fadeIn() {
        AlphaAnimation a = new AlphaAnimation(0, 1);
        a.setInterpolator(new DecelerateInterpolator());
        a.setDuration(500);
        return a;
    }

    private static Animation fadeOut() {
        AlphaAnimation a = new AlphaAnimation(1, 0);
        a.setInterpolator(new AccelerateInterpolator());
        a.setDuration(400);
        return a;
    }

    // ---- notifications ----

    /** modern small icons are white silhouettes; on the light bar they are drawn dark, inside the 25dp slot */
    private Drawable notificationIcon(StatusBarNotification sbn) {
        try {
            Notification n = sbn.getNotification();
            Context pkg = service.createPackageContext(sbn.getPackageName(), 0);
            Drawable d = null;
            if (Build.VERSION.SDK_INT >= 23 && n.getSmallIcon() != null) {
                d = n.getSmallIcon().loadDrawable(pkg);
            }
            if (d == null && n.icon != 0) {
                d = pkg.getResources().getDrawable(n.icon);
            }
            if (d == null) {
                return null;
            }
            d = d.mutate();
            d.setColorFilter(0xff404040, PorterDuff.Mode.SRC_IN);
            d.setLevel(n.iconLevel);
            return d;
        } catch (Exception e) {
            return null;
        }
    }

    private void styleNotificationImage(ImageView v) {
        v.setScaleX(0.75f);
        v.setScaleY(0.75f);
    }

    /** NotificationData: ongoing ones first, then the latest ones, each by "when" */
    public void setNotifications(StatusBarNotification[] list) {
        while (notificationIcons.getChildCount() > 1) {
            notificationIcons.removeViewAt(1);
        }
        if (list == null) {
            tickerTexts.clear();
            return;
        }
        StatusBarNotification[] sorted = list.clone();
        Arrays.sort(sorted, new Comparator<StatusBarNotification>() {
            @Override
            public int compare(StatusBarNotification a, StatusBarNotification b) {
                boolean oa = (a.getNotification().flags & Notification.FLAG_ONGOING_EVENT) != 0;
                boolean ob = (b.getNotification().flags & Notification.FLAG_ONGOING_EVENT) != 0;
                if (oa != ob) {
                    return oa ? -1 : 1;
                }
                long wa = a.getNotification().when;
                long wb = b.getNotification().when;
                return wa < wb ? -1 : wa > wb ? 1 : 0;
            }
        });
        ArrayList<String> keys = new ArrayList<String>();
        for (StatusBarNotification sbn : sorted) {
            keys.add(sbn.getKey());
            Drawable d = notificationIcon(sbn);
            if (d == null) {
                continue;
            }
            StatusBarIcon icon = new StatusBarIcon(service, iconSize);
            icon.setImageDrawable(d);
            styleNotificationImage(icon.image);
            icon.update(sbn.getNotification().number);
            notificationIcons.addView(icon.view);
        }
        tickerTexts.keySet().retainAll(keys);
    }

    public void tick(StatusBarNotification sbn) {
        tick(sbn, sbn.getNotification().tickerText);
    }

    /** performAddUpdateIcon(): tick only when the text is new for this notification */
    public void tick(StatusBarNotification sbn, CharSequence text) {
        if (text == null || text.toString().trim().length() == 0 || getWindowToken() == null) {
            return;
        }
        String old = tickerTexts.put(sbn.getKey(), text.toString());
        if (text.toString().equals(old)) {
            return;
        }
        Drawable d = notificationIcon(sbn);
        if (d != null) {
            // the ImageSwitcher draws at full size, so shrink inside the slot like the bar icons
            d = new android.graphics.drawable.InsetDrawable(d, iconSize / 8);
            tickerQueue.addEntry(sbn.getKey(), d, text);
        }
    }

    public void removeTickerEntry(StatusBarNotification sbn) {
        tickerTexts.remove(sbn.getKey());
        tickerQueue.removeEntry(sbn.getKey());
    }

    public void haltTicker() {
        tickerQueue.halt();
    }

    // ---- touch ----

    public void setPullDownListener(Runnable listener) {
        pullDownListener = listener;
    }

    public void setTouchListener(View.OnTouchListener listener) {
        touchListener = listener;
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (touchListener != null) {
            touchListener.onTouch(this, event);
            return true;
        }
        if (event.getAction() == MotionEvent.ACTION_DOWN) {
            downY = event.getY();
            fired = false;
        } else if (event.getAction() == MotionEvent.ACTION_MOVE && !fired && event.getY() - downY > 16 * density) {
            fired = true;
            if (pullDownListener != null) {
                pullDownListener.run();
            } else {
                service.performGlobalAction(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS);
            }
        }
        return true;
    }
}
