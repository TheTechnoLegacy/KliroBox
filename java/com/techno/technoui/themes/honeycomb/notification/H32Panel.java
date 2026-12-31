package com.techno.technoui.themes.honeycomb.notification;
import com.techno.technoui.themes.honeycomb.H32R;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RemoteViews;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;

import com.techno.technoui.UiNotificationListener;

/** NotificationPanel (tablet): clock/date/status title area, notification list, and the quick-settings view. */
public final class H32Panel extends FrameLayout {
    static final int DESIGN_W = 471, FRAME_W = 447, TITLE_H = 465, MIN_H = 770, FRAME_OVERLAP = 113;
    final AccessibilityService svc;
    final WindowManager wm;
    final H32Status status;
    final H32Status.Views sv = new H32Status.Views();
    final FrameLayout container, titleArea, frame;
    final LinearLayout list, settings;
    final H32R.Clock clock;
    final TextView date;
    final ImageView settingsButton, notificationButton;
    final CapScroll scroller;
    final float scale;
    boolean added, open, settingsShown;
    public Runnable onClosed, onOpened;
    StatusBarNotification[] last;
    int barH;

    public static final class CapScroll extends ScrollView {
        int cap;

        CapScroll(Context c) {
            super(c);
        }

        @Override
        protected void onMeasure(int w, int h) {
            super.onMeasure(w, MeasureSpec.makeMeasureSpec(cap, MeasureSpec.AT_MOST));
        }
    }

    public H32Panel(AccessibilityService s, H32Status st) {
        super(s);
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        status = st;
        setBackground(H32R.d(s, "notify_panel_bg_protect_tiled"));
        float density = s.getResources().getDisplayMetrics().density;
        float wdp = s.getResources().getDisplayMetrics().widthPixels / density;
        float hdp = s.getResources().getDisplayMetrics().heightPixels / density;
        scale = Math.min(1f, Math.min(wdp / 512f, hdp / (MIN_H + 48f)));
        barH = H32R.dp(s, 48);

        container = new FrameLayout(s);
        container.setClipChildren(false);

        frame = new FrameLayout(s);
        frame.setBackground(H32R.d(s, "notify_panel_notify_bg"));
        scroller = new CapScroll(s);
        scroller.cap = H32R.dp(s, MIN_H - TITLE_H + FRAME_OVERLAP);
        scroller.setVerticalScrollBarEnabled(false);
        list = new LinearLayout(s);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.BOTTOM);
        scroller.addView(list, new ViewGroup.LayoutParams(-1, -2));
        settings = buildSettings();
        settings.setVisibility(GONE);
        frame.addView(scroller, new FrameLayout.LayoutParams(-1, -2));
        frame.addView(settings, new FrameLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams(H32R.dp(s, FRAME_W), -2, Gravity.RIGHT | Gravity.BOTTOM);
        fp.bottomMargin = H32R.dp(s, TITLE_H - FRAME_OVERLAP);
        container.addView(frame, fp);

        titleArea = new FrameLayout(s);
        titleArea.setBackground(H32R.d(s, "notify_panel_clock_bg"));
        // icons row
        LinearLayout icons = new LinearLayout(s);
        icons.setOrientation(LinearLayout.HORIZONTAL);
        icons.setGravity(Gravity.CENTER_VERTICAL);
        sv.bluetooth = new ImageView(s);
        sv.bluetooth.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        sv.bluetooth.setVisibility(GONE);
        FrameLayout net = new FrameLayout(s);
        sv.signal = new ImageView(s);
        sv.type = new ImageView(s);
        net.addView(sv.signal, new FrameLayout.LayoutParams(-1, -1));
        net.addView(sv.type, new FrameLayout.LayoutParams(-1, -1));
        sv.netText = text(16, 0xff999999);
        sv.battery = new ImageView(s);
        sv.battery.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        sv.batText = text(16, 0xff999999);
        icons.addView(sv.bluetooth, new LinearLayout.LayoutParams(H32R.dp(s, 32), H32R.dp(s, 32)));
        LinearLayout.LayoutParams nl = new LinearLayout.LayoutParams(H32R.dp(s, 32), H32R.dp(s, 32));
        nl.rightMargin = H32R.dp(s, 4);
        icons.addView(net, nl);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(-2, -2);
        tl.rightMargin = H32R.dp(s, 8);
        icons.addView(sv.netText, tl);
        icons.addView(sv.battery, new LinearLayout.LayoutParams(H32R.dp(s, 32), H32R.dp(s, 32)));
        LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(H32R.dp(s, 56), -2);
        bl.rightMargin = H32R.dp(s, 8);
        icons.addView(sv.batText, bl);
        FrameLayout.LayoutParams ip = new FrameLayout.LayoutParams(-2, -2, Gravity.LEFT | Gravity.BOTTOM);
        ip.leftMargin = H32R.dp(s, 32);
        ip.bottomMargin = H32R.dp(s, 16);
        titleArea.addView(icons, ip);

        settingsButton = new ImageView(s);
        settingsButton.setImageDrawable(H32R.d(s, "ic_sysbar_quicksettings"));
        settingsButton.setPadding(0, 0, H32R.dp(s, 16), 0);
        notificationButton = new ImageView(s);
        notificationButton.setImageDrawable(H32R.d(s, "ic_notification_open"));
        notificationButton.setPadding(0, 0, H32R.dp(s, 16), 0);
        notificationButton.setVisibility(INVISIBLE);
        FrameLayout.LayoutParams sbp = new FrameLayout.LayoutParams(-2, -2, Gravity.RIGHT | Gravity.BOTTOM);
        sbp.bottomMargin = H32R.dp(s, 16);
        titleArea.addView(settingsButton, sbp);
        titleArea.addView(notificationButton, new FrameLayout.LayoutParams(sbp));

        View div = new View(s);
        div.setBackground(H32R.d(s, "divider_horizontal_dark"));
        FrameLayout.LayoutParams dp = new FrameLayout.LayoutParams(-1, H32R.dp(s, 1), Gravity.BOTTOM);
        dp.leftMargin = H32R.dp(s, 32);
        dp.bottomMargin = H32R.dp(s, 64);
        titleArea.addView(div, dp);

        clock = new H32R.Clock(s, true, 78, 0);
        FrameLayout.LayoutParams cp = new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM);
        cp.rightMargin = H32R.dp(s, 6);
        cp.bottomMargin = H32R.dp(s, 64 + 8);
        titleArea.addView(clock, cp);
        date = text(16, 0xff999999);
        FrameLayout.LayoutParams dtp = new FrameLayout.LayoutParams(H32R.dp(s, 120), -2, Gravity.LEFT | Gravity.BOTTOM);
        dtp.leftMargin = H32R.dp(s, 32);
        dtp.bottomMargin = H32R.dp(s, 64 + 8);
        titleArea.addView(date, dtp);
        // ModeToggle: the whole title area flips between notifications and quick settings
        View toggle = new View(s);
        toggle.setClickable(true);
        toggle.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                swapPanels();
            }
        });
        titleArea.addView(toggle, new FrameLayout.LayoutParams(-1, -1));
        container.addView(titleArea, new FrameLayout.LayoutParams(H32R.dp(s, DESIGN_W), H32R.dp(s, TITLE_H), Gravity.RIGHT | Gravity.BOTTOM));

        FrameLayout.LayoutParams cpar = new FrameLayout.LayoutParams(H32R.dp(s, DESIGN_W), H32R.dp(s, MIN_H), Gravity.RIGHT | Gravity.BOTTOM);
        cpar.bottomMargin = barH - Math.round(H32R.dp(s, 27) * scale);
        addView(container, cpar);
        container.setPivotX(H32R.dp(s, DESIGN_W));
        container.setPivotY(H32R.dp(s, MIN_H));
        container.setScaleX(scale);
        container.setScaleY(scale);
        status.bind(sv);
    }

    TextView text(float sp, int color) {
        TextView t = new TextView(svc);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setSingleLine(true);
        return t;
    }

    // ------------------------------------------------------------------ settings view
    LinearLayout buildSettings() {
        LinearLayout l = new LinearLayout(svc);
        l.setOrientation(LinearLayout.VERTICAL);
        addRow(l, "ic_sysbar_airplane_on", "Airplane mode", true, new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    boolean on = !status.isAirplane();
                    android.provider.Settings.Global.putInt(svc.getContentResolver(), "airplane_mode_on", on ? 1 : 0);
                    Intent i = new Intent(Intent.ACTION_AIRPLANE_MODE_CHANGED);
                    i.putExtra("state", on);
                    svc.sendBroadcast(i);
                    ((Switch) ((ViewGroup) v).getChildAt(2)).setChecked(on);
                } catch (Throwable t) {
                    launch(new Intent(android.provider.Settings.ACTION_AIRPLANE_MODE_SETTINGS));
                }
            }
        }, status.isAirplane());
        addRow(l, "ic_sysbar_wifi_on", "Wi-Fi", false, new OnClickListener() {
            @Override
            public void onClick(View v) {
                launch(new Intent(android.provider.Settings.ACTION_WIFI_SETTINGS));
            }
        }, false);
        boolean rot = false;
        try {
            rot = android.provider.Settings.System.getInt(svc.getContentResolver(), "accelerometer_rotation", 1) != 0;
        } catch (Throwable t) {
            // ignore
        }
        addRow(l, "ic_sysbar_rotate_on", "Auto-rotate screen", true, new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    boolean on = android.provider.Settings.System.getInt(svc.getContentResolver(), "accelerometer_rotation", 1) == 0;
                    android.provider.Settings.System.putInt(svc.getContentResolver(), "accelerometer_rotation", on ? 1 : 0);
                    ((Switch) ((ViewGroup) v).getChildAt(2)).setChecked(on);
                } catch (Throwable t) {
                    launch(new Intent(android.provider.Settings.ACTION_DISPLAY_SETTINGS));
                }
            }
        }, rot);
        // brightness row (ToggleSlider)
        LinearLayout br = row();
        br.addView(icon("ic_sysbar_brightness"));
        SeekBar sb = new SeekBar(svc);
        sb.setMax(255);
        try {
            sb.setProgress(android.provider.Settings.System.getInt(svc.getContentResolver(), "screen_brightness", 128));
        } catch (Throwable t) {
            // ignore
        }
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar b, int p, boolean user) {
                if (user) {
                    try {
                        android.provider.Settings.System.putInt(svc.getContentResolver(), "screen_brightness_mode", 0);
                        android.provider.Settings.System.putInt(svc.getContentResolver(), "screen_brightness", Math.max(10, p));
                    } catch (Throwable t) {
                        // needs WRITE_SETTINGS
                    }
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar b) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar b) {
            }
        });
        br.addView(sb, new LinearLayout.LayoutParams(0, -2, 1f));
        l.addView(br);
        l.addView(sep());
        addRow(l, "ic_notification_open", "Clear all notifications", false, new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    UiNotificationListener.cancelAll();
                } catch (Throwable t) {
                    // ignore
                }
                swapPanels();
            }
        }, false);
        addRow(l, "ic_sysbar_quicksettings", "Settings", false, new OnClickListener() {
            @Override
            public void onClick(View v) {
                launch(new Intent(android.provider.Settings.ACTION_SETTINGS));
            }
        }, false);
        return l;
    }

    LinearLayout row() {
        LinearLayout r = new LinearLayout(svc);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(0, 0, H32R.dp(svc, 48), 0);
        r.setLayoutParams(new LinearLayout.LayoutParams(-1, H32R.dp(svc, 64)));
        return r;
    }

    ImageView icon(String n) {
        ImageView i = new ImageView(svc);
        i.setImageDrawable(H32R.d(svc, n));
        i.setScaleType(ImageView.ScaleType.CENTER);
        i.setLayoutParams(new LinearLayout.LayoutParams(H32R.dp(svc, 64), -1));
        return i;
    }

    View sep() {
        View v = new View(svc);
        v.setBackground(H32R.d(svc, "divider_horizontal_dark"));
        v.setLayoutParams(new LinearLayout.LayoutParams(-1, H32R.dp(svc, 1)));
        return v;
    }

    void addRow(LinearLayout l, String ic, String label, boolean sw, OnClickListener c, boolean checked) {
        LinearLayout r = row();
        r.addView(icon(ic));
        TextView t = text(18, 0xffffffff);
        r.addView(t, new LinearLayout.LayoutParams(0, -2, 1f));
        t.setText(label);
        if (sw) {
            Switch s = new Switch(svc);
            s.setChecked(checked);
            s.setClickable(false);
            r.addView(s);
        } else {
            r.addView(new View(svc), new LinearLayout.LayoutParams(1, 1));
        }
        r.setClickable(true);
        r.setOnClickListener(c);
        l.addView(r);
        l.addView(sep());
    }

    void launch(Intent i) {
        try {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            svc.startActivity(i);
        } catch (Throwable t) {
            // ignore
        }
        collapse(true);
    }

    /** NotificationPanel.swapPanels: 150 ms cross-fade between the notification list and the settings view. */
    void swapPanels() {
        settingsShown = !settingsShown;
        final View in = settingsShown ? settings : scroller;
        final View out = settingsShown ? scroller : settings;
        in.setAlpha(0f);
        in.setVisibility(VISIBLE);
        in.animate().alpha(1f).setDuration(150);
        out.animate().alpha(0f).setDuration(150).withEndAction(new Runnable() {
            @Override
            public void run() {
                out.setVisibility(GONE);
            }
        });
        settingsButton.setVisibility(settingsShown ? INVISIBLE : VISIBLE);
        notificationButton.setVisibility(settingsShown ? VISIBLE : INVISIBLE);
        updateFrame();
    }

    void updateFrame() {
        frame.setVisibility(settingsShown || (last != null && list.getChildCount() > 0) ? VISIBLE : INVISIBLE);
    }

    // ------------------------------------------------------------------ notifications
    public void setNotifications(StatusBarNotification[] l) {
        last = l;
        list.removeAllViews();
        if (l != null) {
            for (int i = l.length - 1; i >= 0; i--) {
                if (l[i] != null) {
                    list.addView(rowFor(l[i]), new LinearLayout.LayoutParams(-1, H32R.dp(svc, 65)));
                }
            }
        }
        updateFrame();
        scroller.post(new Runnable() {
            @Override
            public void run() {
                scroller.fullScroll(View.FOCUS_DOWN);
            }
        });
    }

    /** status_bar_notification_row.xml */
    View rowFor(final StatusBarNotification sbn) {
        final Notification n = sbn.getNotification();
        FrameLayout row = new FrameLayout(svc);
        ImageView large = new ImageView(svc);
        large.setScaleType(ImageView.ScaleType.CENTER);
        try {
            android.graphics.drawable.Icon li = n.getLargeIcon();
            Drawable ld = li != null ? li.loadDrawable(svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY)) : null;
            if (ld == null) {
                Drawable sd = svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY).getResources().getDrawable(n.icon).mutate();
                sd.setColorFilter(0xffffffff, android.graphics.PorterDuff.Mode.SRC_IN);
                ld = sd;
            }
            large.setImageDrawable(ld);
        } catch (Throwable t) {
            // no icon
        }
        row.addView(large, new FrameLayout.LayoutParams(H32R.dp(svc, 64), H32R.dp(svc, 64), Gravity.LEFT | Gravity.TOP));

        FrameLayout content = new FrameLayout(svc);
        content.setClickable(true);
        View inner = null;
        try {
            RemoteViews rv = n.contentView;
            if (rv != null) {
                inner = rv.apply(svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY), content);
            }
        } catch (Throwable t) {
            inner = null;
        }
        if (inner == null) {
            inner = defaultContent(n);
        }
        content.addView(inner);
        FrameLayout.LayoutParams cp = new FrameLayout.LayoutParams(-1, H32R.dp(svc, 64));
        cp.leftMargin = H32R.dp(svc, 64);
        cp.rightMargin = H32R.dp(svc, 48);
        row.addView(content, cp);
        final PendingIntent ci = n.contentIntent;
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
                if ((n.flags & Notification.FLAG_AUTO_CANCEL) != 0) {
                    try {
                        UiNotificationListener.cancel(sbn.getKey());
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                collapse(true);
            }
        });
        ImageButton veto = new ImageButton(svc);
        veto.setImageDrawable(H32R.d(svc, "status_bar_veto"));
        veto.setBackground(null);
        veto.setScaleType(ImageView.ScaleType.CENTER);
        veto.setPadding(H32R.dp(svc, 8), 0, H32R.dp(svc, 8), 0);
        boolean clearable = (n.flags & (Notification.FLAG_ONGOING_EVENT | Notification.FLAG_NO_CLEAR)) == 0;
        veto.setVisibility(clearable ? VISIBLE : GONE);
        veto.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    UiNotificationListener.cancel(sbn.getKey());
                } catch (Throwable t) {
                    // ignore
                }
            }
        });
        row.addView(veto, new FrameLayout.LayoutParams(H32R.dp(svc, 48), -1, Gravity.RIGHT));
        View d = new View(svc);
        d.setBackground(H32R.d(svc, "divider_horizontal_dark"));
        row.addView(d, new FrameLayout.LayoutParams(-1, H32R.dp(svc, 1), Gravity.BOTTOM));
        return row;
    }

    View defaultContent(Notification n) {
        LinearLayout l = new LinearLayout(svc);
        l.setOrientation(LinearLayout.VERTICAL);
        l.setGravity(Gravity.CENTER_VERTICAL);
        l.setPadding(H32R.dp(svc, 8), 0, H32R.dp(svc, 8), 0);
        CharSequence title = n.extras.getCharSequence(Notification.EXTRA_TITLE);
        CharSequence body = n.extras.getCharSequence(Notification.EXTRA_TEXT);
        TextView t = text(16, 0xffffffff);
        t.setText(title);
        TextView b = text(14, 0xffbebebe);
        b.setText(body);
        l.addView(t);
        l.addView(b);
        l.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        return l;
    }

    // ------------------------------------------------------------------ show / hide
    public void expand() {
        if (added) {
            return;
        }
        added = true;
        open = true;
        settingsShown = false;
        settings.setVisibility(GONE);
        scroller.setVisibility(VISIBLE);
        scroller.setAlpha(1f);
        settingsButton.setVisibility(VISIBLE);
        notificationButton.setVisibility(INVISIBLE);
        date.setText(android.text.format.DateFormat.getLongDateFormat(svc).format(new java.util.Date()));
        updateFrame();
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, -1, 2032, 0x1000328, -3);
        p.gravity = Gravity.TOP | Gravity.LEFT;
        p.setTitle("H32NotificationPanel");
        try {
            wm.addView(this, p);
        } catch (Throwable t) {
            added = false;
            return;
        }
        float off = 100f; // HYPERSPACE_OFFRAMP
        container.setTranslationY(off);
        container.setAlpha(0f);
        setBackgroundAlpha(0);
        container.animate().translationY(0).alpha(1f).setDuration(136).setInterpolator(new DecelerateInterpolator(2f));
        android.animation.ValueAnimator va = android.animation.ValueAnimator.ofInt(0, 255);
        va.setDuration(136);
        va.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator a) {
                setBackgroundAlpha((Integer) a.getAnimatedValue());
            }
        });
        va.start();
        if (onOpened != null) {
            onOpened.run();
        }
    }

    void setBackgroundAlpha(int a) {
        Drawable d = getBackground();
        if (d != null) {
            d.setAlpha(a);
        }
    }

    public void collapse(boolean animate) {
        if (!added || !open) {
            return;
        }
        open = false;
        if (!animate) {
            finish();
            return;
        }
        container.animate().translationY(100f).alpha(0f).setDuration(250).setInterpolator(new AccelerateInterpolator(2f))
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        finish();
                    }
                });
        android.animation.ValueAnimator va = android.animation.ValueAnimator.ofInt(255, 0);
        va.setDuration(250);
        va.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator a) {
                setBackgroundAlpha((Integer) a.getAnimatedValue());
            }
        });
        va.start();
        if (onClosed != null) {
            onClosed.run();
        }
    }

    void finish() {
        if (added) {
            added = false;
            try {
                wm.removeView(this);
            } catch (Throwable t) {
                // ignore
            }
        }
        if (onClosed != null && open) {
            onClosed.run();
        }
    }

    public boolean isOpen() {
        return added && open;
    }

    /** TouchOutsideListener: a DOWN outside the content area closes the panel. */
    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            collapse(true);
        }
        return true;
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            float x = e.getX(), y = e.getY();
            int[] loc = new int[2];
            getLocationOnScreen(loc);
            float cx = container.getX(), cy = container.getY();
            boolean inside = x >= getWidth() - H32R.dp(svc, DESIGN_W) * scale && y >= getHeight() - barH + H32R.dp(svc, 27) * scale - H32R.dp(svc, MIN_H) * scale;
            if (!inside) {
                collapse(true);
                return true;
            }
        }
        return false;
    }

    public void destroy() {
        status.unbind(sv);
        collapse(false);
    }
}
