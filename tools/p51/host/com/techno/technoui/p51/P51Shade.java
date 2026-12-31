package com.techno.technoui.p51;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.database.ContentObserver;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;

import com.techno.technoui.UiNotificationListener;
import com.techno.technoui.themes.lollipop.statusbar.L51Battery;
import com.techno.technoui.themes.lollipop.statusbar.L51Signal;
import com.techno.technoui.p51.qs.QSPanel;
import com.techno.technoui.p51.settings.BrightnessController;
import com.techno.technoui.p51.settings.ToggleSlider;
import com.techno.technoui.p51.statusbar.DismissView;
import com.techno.technoui.p51.statusbar.EmptyShadeView;
import com.techno.technoui.p51.statusbar.ExpandableNotificationRow;
import com.techno.technoui.p51.statusbar.NotificationContentView;
import com.techno.technoui.p51.statusbar.NotificationOverflowContainer;
import com.techno.technoui.p51.statusbar.SpeedBumpView;
import com.techno.technoui.p51.statusbar.phone.ActivityStarter;
import com.techno.technoui.p51.statusbar.phone.NotificationPanelView;
import com.techno.technoui.p51.statusbar.phone.PanelBar;
import com.techno.technoui.p51.statusbar.phone.PanelView;
import com.techno.technoui.p51.statusbar.phone.PhoneStatusBar;
import com.techno.technoui.p51.statusbar.phone.PhoneStatusBarView;
import com.techno.technoui.p51.statusbar.phone.QSTileHost;
import com.techno.technoui.p51.statusbar.phone.StatusBarHeaderView;
import com.techno.technoui.p51.statusbar.policy.BatteryController;
import com.techno.technoui.p51.statusbar.policy.NextAlarmController;
import com.techno.technoui.p51.statusbar.policy.UserInfoController;
import com.techno.technoui.p51.statusbar.stack.NotificationStackScrollLayout;

import java.util.ArrayList;
import java.util.HashMap;

/**
 * The window that hosts the 5.1.1 NotificationPanelView; the parts of PhoneStatusBar and
 * BaseStatusBar that drive the shade.
 */
public class P51Shade implements ActivityStarter {
    public boolean added;

    private final AccessibilityService svc;
    private final WindowManager wm;
    private final Context themed;
    private final PhoneStatusBar bar = new PhoneStatusBar();
    private final PhoneStatusBarView window;
    private final View scrim;
    private final NotificationPanelView panel;
    private final NotificationStackScrollLayout stack;
    private final EmptyShadeView emptyShade;
    private final DismissView dismissView;
    private final P51Rows rows;
    private final HashMap<String, ExpandableNotificationRow> byKey = new HashMap<String, ExpandableNotificationRow>();
    private final HashMap<String, Long> stamps = new HashMap<String, Long>();
    private StatusBarNotification[] list = new StatusBarNotification[0];
    private boolean clearing;
    private boolean open;
    private boolean touching;
    private BatteryController battery;
    private NextAlarmController alarms;
    /** Removes the window if the panel ended up closed without telling the bar (tap, peek). */
    private final Runnable sweep = new Runnable() {
        @Override
        public void run() {
            if (added && !touching && panel.isFullyCollapsed() && !panel.isTracking()) {
                detach();
            }
        }
    };

    public P51Shade(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        themed = new ContextThemeWrapper(s, android.R.style.Theme_Material);
        R.init(themed);
        bar.density = themed.getResources().getDisplayMetrics().density;
        bar.statusBarHeight = themed.getResources().getDimensionPixelSize(R.dimen.status_bar_height);

        window = new PhoneStatusBarView(themed);
        window.mBar = bar;
        bar.window = window;
        scrim = new View(themed);
        scrim.setBackgroundColor(0xff000000);
        scrim.setAlpha(0f);
        window.addView(scrim, new FrameLayout.LayoutParams(-1, -1));
        // QSPanel creates the BrightnessController while it is inflated
        BrightnessController.delegate = new Brightness();
        panel = (NotificationPanelView) LayoutInflater.from(themed).inflate(R.layout.status_bar_expanded, window, false);
        window.addView(panel);
        panel.setStatusBar(bar);
        panel.setBar(window);
        window.listener = new PanelBar.Listener() {
            @Override
            public void expansion(float fraction, boolean expanded) {
                // ScrimController: behind-scrim alpha follows the panel on a half cosine
                double f = Math.pow(1f - fraction, 2.0);
                scrim.setAlpha(0.62f * (float) (1 - 0.5 * (1 - Math.cos(3.14159f * f))));
                open = fraction >= 1f;
                if (!expanded) {
                    window.removeCallbacks(sweep);
                    window.postDelayed(sweep, 100);
                }
            }

            @Override
            public void closed() {
                window.removeCallbacks(sweep);
                window.post(sweep);
            }
        };

        rows = new P51Rows(themed, new Runnable() {
            @Override
            public void run() {
                collapse();
            }
        });

        stack = (NotificationStackScrollLayout) panel.findViewById(R.id.notification_stack_scroller);
        stack.setPhoneStatusBar(bar);
        LayoutInflater li = LayoutInflater.from(themed);
        NotificationOverflowContainer overflow = (NotificationOverflowContainer) li.inflate(
                R.layout.status_bar_notification_keyguard_overflow, stack, false);
        overflow.setVisibility(View.GONE);
        stack.addView(overflow);
        stack.setSpeedBumpView((SpeedBumpView) li.inflate(R.layout.status_bar_notification_speed_bump, stack, false));
        emptyShade = (EmptyShadeView) li.inflate(R.layout.status_bar_no_notifications, stack, false);
        stack.setEmptyShadeView(emptyShade);
        dismissView = (DismissView) li.inflate(R.layout.status_bar_notification_dismiss_all, stack, false);
        dismissView.setOnButtonClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                clearAll();
            }
        });
        stack.setDismissView(dismissView);

        setUpHeader();
        setUpQs();
    }

    private void setUpHeader() {
        StatusBarHeaderView header = (StatusBarHeaderView) panel.findViewById(R.id.header);
        ((ViewGroup) header.findViewById(R.id.battery)).addView(new L51Battery(themed), new FrameLayout.LayoutParams(-1, -1));
        ((ViewGroup) header.findViewById(R.id.signal_cluster)).addView(new L51Signal(themed));
        header.setActivityStarter(this);
        battery = new BatteryController(themed);
        alarms = new NextAlarmController(themed);
        header.setBatteryController(battery);
        header.setNextAlarmController(alarms);
        UserInfoController user = new UserInfoController(themed);
        user.set(null, themed.getDrawable(themed.getResources().getIdentifier("l51_ic_qs_default_user", "drawable",
                themed.getPackageName())));
        header.setUserInfoController(user);
    }

    private void setUpQs() {
        QSPanel qs = (QSPanel) panel.findViewById(R.id.quick_settings_panel);
        QSTileHost host = new QSTileHost(themed, Looper.getMainLooper(), this);
        P51Tiles.addAll(host);
        qs.setHost(host);
        qs.setTiles(host.getTiles());
        ((StatusBarHeaderView) panel.findViewById(R.id.header)).setQSPanel(qs);
    }

    /** settings/BrightnessController, limited to what an app may read and write. */
    private final class Brightness implements BrightnessController.Delegate {
        private ToggleSlider slider;
        private boolean listening;
        private boolean reading; // only a change made by the user is written back
        private final ContentObserver obs = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean self) {
                read();
            }
        };

        @Override
        public void init(ImageView icon, ToggleSlider s) {
            slider = s;
            s.setMax(255);
            read();
        }

        private void read() {
            reading = true;
            try {
                slider.setValue(Settings.System.getInt(svc.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS, 128));
            } catch (Throwable t) {
                // ignore
            }
            reading = false;
        }

        @Override
        public void listen(boolean on) {
            if (on == listening) {
                return;
            }
            listening = on;
            if (on) {
                svc.getContentResolver().registerContentObserver(
                        Settings.System.getUriFor(Settings.System.SCREEN_BRIGHTNESS), false, obs);
                read();
            } else {
                svc.getContentResolver().unregisterContentObserver(obs);
            }
        }

        @Override
        public void changed(boolean tracking, boolean automatic, int value) {
            if (reading) {
                return;
            }
            try {
                Settings.System.putInt(svc.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE, 0);
                Settings.System.putInt(svc.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS, Math.max(1, value));
            } catch (Throwable t) {
                // no WRITE_SETTINGS
            }
        }
    }

    @Override
    public void startActivity(Intent intent, boolean dismissShade) {
        try {
            svc.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (Throwable t) {
            // ignore
        }
        if (dismissShade) {
            collapse();
        }
    }

    // ------------------------------------------------------------------ notifications

    public void setNotifications(StatusBarNotification[] n) {
        list = n == null ? new StatusBarNotification[0] : n;
        if (!clearing) {
            update();
        }
    }

    private void update() {
        ArrayList<ExpandableNotificationRow> order = new ArrayList<ExpandableNotificationRow>();
        HashMap<String, ExpandableNotificationRow> keep = new HashMap<String, ExpandableNotificationRow>();
        boolean clearable = false;
        for (int i = list.length - 1; i >= 0; i--) {
            StatusBarNotification sbn = list[i];
            if (sbn == null) {
                continue;
            }
            ExpandableNotificationRow row = byKey.get(sbn.getKey());
            boolean fresh = row == null;
            Long stamp = stamps.get(sbn.getKey());
            if (fresh) {
                row = (ExpandableNotificationRow) LayoutInflater.from(themed)
                        .inflate(R.layout.status_bar_notification_row, stack, false);
                row.setExpansionLogger(new ExpandableNotificationRow.ExpansionLogger() {
                    @Override
                    public void logNotificationExpansion(String key, boolean userAction, boolean expanded) {
                    }
                }, sbn.getKey());
            }
            if (fresh || stamp == null || stamp != sbn.getPostTime()) {
                if (!bind(row, sbn, fresh)) {
                    continue;
                }
                stamps.put(sbn.getKey(), sbn.getPostTime());
            }
            keep.put(sbn.getKey(), row);
            order.add(row);
            clearable |= sbn.isClearable();
        }
        for (String key : new ArrayList<String>(byKey.keySet())) {
            if (!keep.containsKey(key)) {
                stack.removeView(byKey.get(key));
                stamps.remove(key);
            }
        }
        byKey.clear();
        byKey.putAll(keep);
        for (int i = 0; i < order.size(); i++) {
            ExpandableNotificationRow row = order.get(i);
            if (row.getParent() == null) {
                stack.addView(row);
            }
            stack.changeViewPosition(row, i);
            if (!row.isUserLocked()) {
                row.setSystemExpanded(i == 0);
            }
        }
        // the decor views stay at the end, in this order
        stack.changeViewPosition(emptyShade, stack.getChildCount() - 2);
        stack.changeViewPosition(dismissView, stack.getChildCount() - 1);
        bar.activeNotifications = !order.isEmpty();
        stack.updateDismissView(clearable);
        panel.setShadeEmpty(order.isEmpty());
    }

    private boolean bind(final ExpandableNotificationRow row, final StatusBarNotification sbn, boolean fresh) {
        NotificationContentView content = (NotificationContentView) row.findViewById(R.id.expanded);
        View small, big;
        try {
            small = rows.contracted(sbn, content);
            big = rows.expanded(sbn, content);
        } catch (Throwable t) {
            android.util.Log.e("p51", "row " + sbn.getPackageName(), t);
            return false;
        }
        if (!fresh) {
            content.reset(false);
        }
        content.setContractedChild(small);
        if (big != null) {
            content.setExpandedChild(big);
        }
        int min = themed.getResources().getDimensionPixelSize(R.dimen.notification_min_height);
        int max = themed.getResources().getDimensionPixelSize(R.dimen.notification_max_height);
        row.setHeightRange(min, max);
        row.setExpandable(big != null);
        row.setDescendantFocusability(ViewGroup.FOCUS_AFTER_DESCENDANTS);
        row.setStatusBarNotification(sbn);
        final android.app.PendingIntent pi = sbn.getNotification().contentIntent;
        row.setOnClickListener(pi == null ? null : new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    pi.send();
                } catch (Throwable t) {
                    // ignore
                }
                if ((sbn.getNotification().flags & android.app.Notification.FLAG_AUTO_CANCEL) != 0) {
                    cancel(sbn.getKey());
                }
                collapse();
            }
        });
        View veto = row.findViewById(R.id.veto);
        veto.setVisibility(sbn.isClearable() ? View.VISIBLE : View.GONE);
        veto.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                cancel(sbn.getKey());
                stack.removeView(row);
                byKey.remove(sbn.getKey());
                stamps.remove(sbn.getKey());
            }
        });
        row.notifyContentUpdated();
        row.requestLayout();
        return true;
    }

    private void cancel(String key) {
        try {
            UiNotificationListener.cancel(key);
        } catch (Throwable t) {
            // ignore
        }
    }

    /** PhoneStatusBar.clearAllNotifications: swipe the rows out in a cascade, then close. */
    private void clearAll() {
        final ArrayList<View> views = new ArrayList<View>();
        for (int i = 0; i < stack.getChildCount(); i++) {
            View c = stack.getChildAt(i);
            if (stack.canChildBeDismissed(c) && c.getVisibility() == View.VISIBLE) {
                views.add(c);
            }
        }
        final ArrayList<String> keys = new ArrayList<String>();
        for (StatusBarNotification sbn : list) {
            if (sbn != null && sbn.isClearable()) {
                keys.add(sbn.getKey());
            }
        }
        if (views.isEmpty()) {
            return;
        }
        clearing = true;
        stack.setDismissAllInProgress(true);
        final Runnable finish = new Runnable() {
            @Override
            public void run() {
                stack.post(new Runnable() {
                    @Override
                    public void run() {
                        stack.setDismissAllInProgress(false);
                        clearing = false;
                        for (String k : keys) {
                            cancel(k);
                        }
                    }
                });
                collapse();
            }
        };
        int step = 140, delay = 180;
        for (int i = views.size() - 1; i >= 0; i--) {
            stack.dismissViewAnimated(views.get(i), i == 0 ? finish : null, delay, 260);
            step = Math.max(50, step - 10);
            delay += step;
        }
    }

    // ------------------------------------------------------------------ window

    private void attach() {
        if (added) {
            return;
        }
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-1, -1, 2032,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                        | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED, PixelFormat.TRANSLUCENT);
        lp.gravity = Gravity.TOP;
        lp.setTitle("L51Shade");
        wm.addView(window, lp);
        added = true;
        update();
    }

    /** A touch on the status bar, delivered to the panel as PhoneStatusBar does. */
    public void onStatusBarTouch(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            attach();
        }
        if (!added) {
            return;
        }
        int action = e.getActionMasked();
        touching = action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL;
        if (!touching) {
            window.removeCallbacks(sweep);
            window.postDelayed(sweep, 700);
        }
        final MotionEvent copy = MotionEvent.obtain(e);
        copy.setLocation(e.getRawX(), e.getRawY());
        if (panel.getHeight() > 0) {
            panel.onTouchEvent(copy);
            copy.recycle();
        } else {
            // the window was added a moment ago: deliver in order after its first layout
            window.post(new Runnable() {
                @Override
                public void run() {
                    if (added) {
                        panel.onTouchEvent(copy);
                    }
                    copy.recycle();
                }
            });
        }
    }

    public boolean isOpen() {
        return added && open;
    }

    public void expand() {
        attach();
        window.post(new Runnable() {
            @Override
            public void run() {
                if (!added) {
                    return;
                }
                if (panel.getHeight() == 0) {
                    window.post(this);
                    return;
                }
                panel.expand();
                window.removeCallbacks(sweep);
                window.postDelayed(sweep, 700);
            }
        });
    }

    public void collapse() {
        if (added) {
            panel.collapse(false);
        }
    }

    /** The theme is going away: close the window and drop the receivers. */
    public void destroy() {
        detach();
        try {
            themed.unregisterReceiver(battery);
            themed.unregisterReceiver(alarms);
        } catch (Throwable t) {
            // ignore
        }
        BrightnessController.delegate = null;
    }

    public void detach() {
        if (!added) {
            return;
        }
        try {
            panel.resetViews();
            panel.instantCollapse();
            wm.removeViewImmediate(window);
        } catch (Throwable t) {
            // ignore
        }
        added = false;
        open = false;
        scrim.setAlpha(0f);
    }
}
