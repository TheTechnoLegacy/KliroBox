package com.techno.technoui.themes.icsmr.systembar;

import android.accessibilityservice.AccessibilityService;
import android.animation.ObjectAnimator;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.provider.Settings;
import android.service.notification.StatusBarNotification;
import android.text.format.DateFormat;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;

import com.techno.technoui.UiNotificationListener;
import com.techno.technoui.themes.common.recents.Rc;
import com.techno.technoui.themes.jellybean.notification.JbNotificationRow;
import com.techno.technoui.themes.jellybean.notification.JbNotificationRowLayout;
import com.techno.technoui.themes.jellybean.notification.JbScroll;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;

/**
 * layout/system_bar_notification_panel.xml of Android 4.1.2 with NotificationPanelTitle and SettingsView:
 * 478dp wide, 56dp above the screen bottom, header 130dp, newest rows at the bottom.
 */
final class Jt41Panel extends FrameLayout implements JbNotificationRow.Host, JbNotificationRowLayout.Listener {
    interface Host {
        void onPanelShown(boolean shown);
        void onDoNotDisturbChanged();
    }

    private final AccessibilityService svc;
    private final Context holo;
    private final WindowManager wm;
    private final Host host;
    private final Jt41Status status;
    private final Jt41Status.Views sv = new Jt41Status.Views();
    private final LinearLayout frame;
    private final JbScroll scroller;
    private final JbNotificationRowLayout pile;
    private final ImageView clear, settingsButton, notificationButton;
    private final TextView date;
    private final HashMap<String, JbNotificationRow> rows = new HashMap<String, JbNotificationRow>();
    private View settings;
    private boolean added, open, clearable;

    Jt41Panel(AccessibilityService s, Jt41Status st, Host h) {
        super(s);
        svc = s;
        holo = new ContextThemeWrapper(s, android.R.style.Theme_Holo);
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        status = st;
        host = h;
        setFocusableInTouchMode(true);

        frame = new LinearLayout(s);
        frame.setOrientation(LinearLayout.VERTICAL);
        frame.setBackground(Jt41R.d(s, "notification_panel_bg"));
        frame.setPadding(frame.getPaddingLeft(), frame.getPaddingTop(), frame.getPaddingRight(),
                Math.max(frame.getPaddingBottom(), dp(8)));
        frame.setClickable(true);

        // ------------------------------------------------ title area (system_bar_notification_panel_title)
        LinearLayout title = new LinearLayout(s);
        title.setOrientation(LinearLayout.VERTICAL);
        title.setPadding(dp(26), dp(14), dp(26), 0);
        title.setBackground(pressable());
        title.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                swapPanels();
            }
        });

        LinearLayout top = new LinearLayout(s);
        top.setGravity(Gravity.CENTER_VERTICAL);
        Jt41R.Clock clock = new Jt41R.Clock(s);
        clock.setTextSize(1, 48);
        clock.setTextColor(0xffffffff);
        clock.setTypeface(android.graphics.Typeface.create("sans-serif-light", 0));
        top.addView(clock);
        date = new TextView(s);
        date.setTextSize(1, 14);
        date.setTextColor(0xff666666);
        date.setAllCaps(true);
        LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(-2, -2);
        dl.leftMargin = dl.rightMargin = dp(8);
        top.addView(date, dl);
        top.addView(new View(s), new LinearLayout.LayoutParams(0, dp(48), 1f));
        clear = new ImageView(s);
        clear.setScaleType(ImageView.ScaleType.CENTER);
        clear.setImageDrawable(Jt41R.d(s, "ic_notify_clear"));
        clear.setClickable(true);
        clear.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    UiNotificationListener.cancelAll();
                } catch (Throwable t) {
                    // ignore
                }
                collapse();
            }
        });
        top.addView(clear, new LinearLayout.LayoutParams(-2, -2));
        title.addView(top, new LinearLayout.LayoutParams(-1, -2));

        title.addView(new View(s), new LinearLayout.LayoutParams(-1, 0, 1f));
        LinearLayout row = new LinearLayout(s);
        row.setGravity(Gravity.CENTER_VERTICAL);
        sv.bluetooth = new ImageView(s);
        sv.bluetooth.setPadding(0, 0, dp(16), 0);
        row.addView(sv.bluetooth);
        FrameLayout mobile = new FrameLayout(s);
        sv.mobile = new ImageView(s);
        sv.type = new ImageView(s);
        mobile.addView(sv.mobile, new FrameLayout.LayoutParams(-2, -2));
        mobile.addView(sv.type, new FrameLayout.LayoutParams(-2, -2));
        mobile.setPadding(0, 0, dp(6), 0);
        sv.mobileGroup = mobile;
        row.addView(mobile);
        sv.mobileText = shrink(row);
        sv.wifi = new ImageView(s);
        sv.wifi.setPadding(0, 0, dp(6), 0);
        sv.wifiGroup = sv.wifi;
        row.addView(sv.wifi);
        sv.wifiText = shrink(row);
        sv.battery = new ImageView(s);
        sv.battery.setPadding(0, 0, dp(6), 0);
        row.addView(sv.battery);
        sv.batText = Jt41R.text(s, 16, 0xff999999);
        sv.batText.setPadding(0, 0, dp(2), 0);
        row.addView(sv.batText);
        row.addView(new View(s), new LinearLayout.LayoutParams(0, 1, 1f));
        FrameLayout buttons = new FrameLayout(s);
        settingsButton = new ImageView(s);
        settingsButton.setImageDrawable(Jt41R.d(s, "ic_sysbar_quicksettings"));
        notificationButton = new ImageView(s);
        notificationButton.setImageDrawable(Jt41R.d(s, "ic_notification_open"));
        notificationButton.setVisibility(INVISIBLE);
        buttons.addView(settingsButton, new FrameLayout.LayoutParams(-2, -2));
        buttons.addView(notificationButton, new FrameLayout.LayoutParams(-2, -2));
        row.addView(buttons);
        LinearLayout.LayoutParams rl = new LinearLayout.LayoutParams(-1, -2);
        rl.topMargin = rl.bottomMargin = dp(16);
        title.addView(row, rl);
        frame.addView(title, new LinearLayout.LayoutParams(-1, dp(130)));

        // ------------------------------------------------ notification_scroller
        scroller = new JbScroll(s);
        scroller.setVerticalScrollBarEnabled(false);
        pile = new JbNotificationRowLayout(s, dp(70));
        pile.setListener(this);
        scroller.addView(pile, new ViewGroup.LayoutParams(-1, -2));
        frame.addView(scroller, new LinearLayout.LayoutParams(-1, -2, 1f));

        FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams(
                Math.min(dp(478), s.getResources().getDisplayMetrics().widthPixels), -2,
                Gravity.RIGHT | Gravity.BOTTOM);
        fp.bottomMargin = dp(8); // panel_float 56dp, of which the window already sits 48dp up
        fp.topMargin = dp(80);
        addView(frame, fp);
        status.bind(sv);
    }

    private int dp(float v) {
        return Jt41R.dp(svc, v);
    }

    private TextView shrink(LinearLayout row) {
        TextView t = Jt41R.text(svc, 16, 0xff999999);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        t.setMaxWidth(dp(110));
        t.setPadding(0, 0, dp(12), 0);
        row.addView(t);
        return t;
    }

    private static Drawable pressable() {
        StateListDrawable d = new StateListDrawable();
        d.addState(new int[] {android.R.attr.state_pressed}, new ColorDrawable(0x6633b5e5));
        d.addState(new int[0], new ColorDrawable(0));
        return d;
    }

    // ---------------------------------------------------------------- show / hide
    void expand() {
        if (open) {
            return;
        }
        removeSettings();
        date.setText(DateFormat.format("EEEE", System.currentTimeMillis()) + "\n"
                + DateFormat.getLongDateFormat(svc).format(new java.util.Date()));
        if (!added) {
            WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, -1, 2032,
                    0x1000128, -3); // not focusable: a focused window takes over the system bars
            p.gravity = Gravity.BOTTOM | Gravity.RIGHT;
            p.y = Jt41Bar.height(svc); // the bar stays touchable under the open panel
            p.setTitle("NotificationPanel");
            try {
                wm.addView(this, p);
            } catch (Throwable t) {
                return;
            }
            added = true;
            frame.setTranslationY(200);
            frame.setAlpha(0f);
        }
        open = true;
        updateClear();
        requestFocus();
        frame.animate().cancel();
        frame.animate().translationY(0).alpha(1f).setDuration(250)
                .setInterpolator(new DecelerateInterpolator()).withEndAction(null);
        scroller.post(new Runnable() {
            @Override
            public void run() {
                scroller.scrollTo(0, Math.max(0, pile.getHeight() - scroller.getHeight()));
            }
        });
        host.onPanelShown(true);
    }

    void collapse() {
        if (!open) {
            return;
        }
        open = false;
        clear.setVisibility(INVISIBLE);
        frame.animate().cancel();
        frame.animate().translationY(200).alpha(0f).setDuration(250)
                .setInterpolator(new AccelerateInterpolator()).withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        if (!open) {
                            remove();
                        }
                    }
                });
        host.onPanelShown(false);
    }

    private void remove() {
        if (added) {
            added = false;
            try {
                wm.removeView(this);
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    boolean isOpen() {
        return open;
    }

    void destroy() {
        status.unbind(sv);
        open = false;
        frame.animate().cancel();
        remove();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            collapse(); // TouchOutsideListener: the content frame consumes its own touches
        }
        return true;
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent e) {
        if (e.getKeyCode() == KeyEvent.KEYCODE_BACK) {
            if (e.getAction() == KeyEvent.ACTION_UP) {
                collapse();
            }
            return true;
        }
        return super.dispatchKeyEvent(e);
    }

    private void updateClear() {
        clear.setVisibility(open && clearable && settings == null ? VISIBLE : INVISIBLE);
    }

    // ---------------------------------------------------------------- notifications
    void setNotifications(StatusBarNotification[] list) {
        ArrayList<StatusBarNotification> l = new ArrayList<StatusBarNotification>();
        if (list != null) {
            l.addAll(Arrays.asList(list));
        }
        // NotificationData order: least important first, so the newest important row ends at the bottom
        Collections.sort(l, new Comparator<StatusBarNotification>() {
            @Override
            public int compare(StatusBarNotification a, StatusBarNotification b) {
                int p = a.getNotification().priority - b.getNotification().priority;
                return p != 0 ? p : Long.valueOf(a.getPostTime()).compareTo(b.getPostTime());
            }
        });
        HashSet<String> keep = new HashSet<String>();
        for (StatusBarNotification n : l) {
            keep.add(n.getKey());
        }
        for (Iterator<Map.Entry<String, JbNotificationRow>> it = rows.entrySet().iterator(); it.hasNext(); ) {
            Map.Entry<String, JbNotificationRow> e = it.next();
            if (!keep.contains(e.getKey())) {
                pile.removeView(e.getValue());
                it.remove();
            }
        }
        clearable = false;
        View previous = null;
        for (StatusBarNotification n : l) {
            clearable |= n.isClearable();
            JbNotificationRow r = rows.get(n.getKey());
            if (r == null) {
                r = new JbNotificationRow(svc, this);
                r.bind(n);
                rows.put(n.getKey(), r);
                pile.addView(r, previous == null ? 0 : pile.indexOfChild(previous) + 1);
            } else if (r.getNotification() == null || r.getNotification().getPostTime() != n.getPostTime()) {
                r.bind(n);
            }
            previous = r;
        }
        updateClear();
    }

    @Override
    public void onRowClicked(StatusBarNotification sbn) {
        Notification n = sbn.getNotification();
        send(n.contentIntent);
        if ((n.flags & Notification.FLAG_AUTO_CANCEL) != 0) {
            cancel(sbn);
        }
        collapse();
    }

    @Override
    public void onActionClicked(StatusBarNotification sbn, PendingIntent intent) {
        send(intent);
        collapse();
    }

    @Override
    public void onRowDismissed(JbNotificationRow row) {
        if (row.getNotification() != null) {
            cancel(row.getNotification());
        }
    }

    static void send(PendingIntent p) {
        try {
            if (p != null) {
                p.send();
            }
        } catch (Throwable t) {
            // cancelled
        }
    }

    private static void cancel(StatusBarNotification sbn) {
        try {
            UiNotificationListener.cancel(sbn.getKey());
        } catch (Throwable t) {
            // ignore
        }
    }

    // ---------------------------------------------------------------- SettingsView
    private void removeSettings() {
        if (settings != null) {
            frame.removeView(settings);
            settings = null;
        }
        scroller.setVisibility(VISIBLE);
        scroller.setAlpha(1f);
        settingsButton.setVisibility(VISIBLE);
        notificationButton.setVisibility(INVISIBLE);
    }

    /** NotificationPanel.swapPanels: 150 ms fade of the list, then of the settings (and back). */
    private void swapPanels() {
        if (settings == null) {
            settings = buildSettings();
            settings.setVisibility(GONE);
            frame.addView(settings, new LinearLayout.LayoutParams(-1, -2, 1f));
            fade(scroller, settings);
        } else {
            fade(settings, scroller);
        }
    }

    private void fade(final View out, final View in) {
        ObjectAnimator a = ObjectAnimator.ofFloat(out, "alpha", 1f, 0f).setDuration(150);
        a.addListener(new android.animation.AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(android.animation.Animator anim) {
                out.setVisibility(GONE);
                in.setVisibility(VISIBLE);
                ObjectAnimator.ofFloat(in, "alpha", 0f, 1f).setDuration(150).start();
                if (in == scroller) {
                    removeSettings();
                } else {
                    settingsButton.setVisibility(INVISIBLE);
                    notificationButton.setVisibility(VISIBLE);
                }
                updateClear();
            }
        });
        a.start();
    }

    private int system(String key, int def) {
        try {
            return Settings.System.getInt(svc.getContentResolver(), key, def);
        } catch (Throwable t) {
            return def;
        }
    }

    private boolean putSystem(String key, int value) {
        try {
            return Settings.System.putInt(svc.getContentResolver(), key, value);
        } catch (Throwable t) {
            return false;
        }
    }

    private void launch(String action) {
        try {
            svc.startActivity(Settings.ACTION_SETTINGS.equals(action) ? com.techno.technoui.themes.common.util.SettingsButtonApp.intent(svc)
                    : new Intent(action).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (Throwable t) {
            // ignore
        }
        collapse();
    }

    private View buildSettings() {
        final LinearLayout list = new LinearLayout(holo);
        list.setOrientation(LinearLayout.VERTICAL);

        // Airplane mode: only root may toggle it, otherwise open its settings page
        final Switch air = toggle(list, "ic_sysbar_airplane_on", "Airplane mode", status.isAirplane());
        air.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton b, final boolean on) {
                if (Rc.root(svc)) {
                    new Thread(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                Runtime.getRuntime().exec(new String[] {"su", "-c",
                                        "cmd connectivity airplane-mode " + (on ? "enable" : "disable")}).waitFor();
                            } catch (Throwable t) {
                                // no root
                            }
                        }
                    }).start();
                } else {
                    launch(Settings.ACTION_AIRPLANE_MODE_SETTINGS);
                }
            }
        });

        link(list, "ic_sysbar_wifi_on", "Wi-Fi", Settings.ACTION_WIFI_SETTINGS);

        Switch rot = toggle(list, "ic_sysbar_rotate_on", "Auto-rotate screen", system("accelerometer_rotation", 1) != 0);
        rot.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton b, boolean on) {
                if (!putSystem("accelerometer_rotation", on ? 1 : 0)) {
                    launch(Settings.ACTION_DISPLAY_SETTINGS);
                }
            }
        });

        // Brightness: ToggleSlider ("AUTO" box and slider)
        LinearLayout br = row(list);
        br.addView(icon("ic_sysbar_brightness"));
        final CheckBox auto = new CheckBox(holo);
        auto.setText("AUTO");
        auto.setTextSize(1, 12);
        auto.setChecked(system("screen_brightness_mode", 0) == 1);
        br.addView(auto);
        final SeekBar bar = new SeekBar(holo);
        bar.setMax(255);
        bar.setProgress(system("screen_brightness", 128));
        bar.setEnabled(!auto.isChecked());
        br.addView(bar, new LinearLayout.LayoutParams(0, -2, 1f));
        auto.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton b, boolean on) {
                if (!putSystem("screen_brightness_mode", on ? 1 : 0)) {
                    launch(Settings.ACTION_DISPLAY_SETTINGS);
                }
                bar.setEnabled(!on);
            }
        });
        bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar b, int p, boolean user) {
                if (user) {
                    putSystem("screen_brightness", Math.max(10, p));
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar b) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar b) {
            }
        });

        // "Notifications" switch = Do Not Disturb off
        Switch notif = toggle(list, "ic_notification_open", "Notifications",
                !Rc.sp(svc).getBoolean("jt41_dnd", false));
        notif.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton b, boolean on) {
                Rc.sp(svc).edit().putBoolean("jt41_dnd", !on).apply();
                host.onDoNotDisturbChanged();
            }
        });

        link(list, "ic_sysbar_quicksettings", "Settings", Settings.ACTION_SETTINGS);

        ScrollView sc = new ScrollView(holo);
        sc.addView(list);
        return sc;
    }

    private LinearLayout row(LinearLayout list) {
        LinearLayout r = new LinearLayout(holo);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(0, 0, dp(16), 0);
        list.addView(r, new LinearLayout.LayoutParams(-1, dp(64)));
        View sep = new View(holo);
        sep.setBackgroundColor(0x26ffffff);
        list.addView(sep, new LinearLayout.LayoutParams(-1, Math.max(1, dp(1))));
        return r;
    }

    private ImageView icon(String name) {
        ImageView i = new ImageView(holo);
        i.setScaleType(ImageView.ScaleType.CENTER);
        i.setImageDrawable(Jt41R.d(svc, name));
        i.setLayoutParams(new LinearLayout.LayoutParams(dp(64), -1));
        return i;
    }

    private TextView label(LinearLayout r, String text) {
        TextView t = Jt41R.text(holo, 18, 0xffffffff);
        t.setText(text);
        r.addView(t, new LinearLayout.LayoutParams(0, -2, 1f));
        return t;
    }

    private Switch toggle(LinearLayout list, String ic, String text, boolean checked) {
        LinearLayout r = row(list);
        r.addView(icon(ic));
        label(r, text);
        Switch s = new Switch(holo);
        s.setChecked(checked);
        r.addView(s);
        return s;
    }

    private void link(LinearLayout list, String ic, String text, final String action) {
        LinearLayout r = row(list);
        r.addView(icon(ic));
        label(r, text);
        r.setBackground(pressable());
        r.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                launch(action);
            }
        });
    }
}
