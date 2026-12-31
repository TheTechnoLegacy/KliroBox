package com.techno.technoui.themes.honeycomb.systembar;
import com.techno.technoui.themes.honeycomb.H32R;
import com.techno.technoui.themes.honeycomb.notification.H32Status;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.techno.technoui.themes.common.recents.Rc;

/**
 * TabletStatusBar after layout-sw600dp/status_bar.xml: back / home / recent keys on the left,
 * notification icons + HoloClock + signal/battery cluster on the right (the "notification trigger").
 */
public final class H32Bar extends FrameLayout {
    public interface Host {
        boolean onKey(int action);   // true = consumed
        void openPanel();
        void openRecents();
        void closePanels();
    }

    final AccessibilityService svc;
    final Host host;
    final H32Status status;
    final Key back, home, recent;
    final LinearLayout notificationArea, iconLayout, cluster;
    final H32R.Clock clock;
    final H32Status.Views sv = new H32Status.Views();
    final int iconSize, pad;
    final int maxIcons;
    float downX, downY;
    long downT;

    public class Key extends ImageView {
        final int action;
        final String normal, ime;
        boolean imeOn;

        Key(Context c, int action, String normal, String ime) {
            super(c);
            this.action = action;
            this.normal = normal;
            this.ime = ime;
            setScaleType(ScaleType.CENTER);
            setImageDrawable(H32R.d(c, normal));
        }

        void setIme(boolean v) {
            if (ime != null && v != imeOn) {
                imeOn = v;
                setImageDrawable(H32R.d(getContext(), v ? ime : normal));
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            switch (e.getAction()) {
                case MotionEvent.ACTION_DOWN:
                    setPressed(true); // KeyButtonView: no haptic feedback
                    return true;
                case MotionEvent.ACTION_MOVE:
                    int sl = android.view.ViewConfiguration.get(getContext()).getScaledTouchSlop();
                    setPressed(e.getX() >= -sl && e.getX() < getWidth() + sl && e.getY() >= -sl && e.getY() < getHeight() + sl);
                    return true;
                case MotionEvent.ACTION_UP:
                    boolean was = isPressed();
                    setPressed(false);
                    if (was) {
                        playSoundEffect(android.view.SoundEffectConstants.CLICK);
                        if (host.onKey(action)) {
                            return true;
                        }
                        Rc.perform(svc, action);
                    }
                    return true;
                case MotionEvent.ACTION_CANCEL:
                    setPressed(false);
                    return true;
                default:
                    return super.onTouchEvent(e);
            }
        }
    }

    final boolean navOnly;

    public H32Bar(AccessibilityService s, Host h, H32Status st, boolean navOnly) {
        super(s);
        this.navOnly = navOnly;
        svc = s;
        host = h;
        status = st;
        float k = H32R.k(s);
        int keyW = navOnly ? H32R.dp(s, 80) : H32R.kdp(s, 80); // phone UI keeps the real 80dp keys
        iconSize = H32R.kdp(s, 32);
        pad = H32R.kdp(s, 8) / 2 * 0; // portrait sw600: status_bar_icon_padding = 0dp
        maxIcons = Math.max(1, Math.min(5, Math.round(5 * k + 0.4f)));
        setBackground(H32R.d(s, "status_bar_background"));
        setClipChildren(false);

        LinearLayout nav = new LinearLayout(s);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        back = new Key(s, 1, "ic_sysbar_back", "ic_sysbar_back_ime");
        home = new Key(s, 2, "ic_sysbar_home", null);
        recent = new Key(s, 3, "ic_sysbar_recent", null);
        nav.addView(back, new LinearLayout.LayoutParams(keyW, -1));
        nav.addView(home, new LinearLayout.LayoutParams(keyW, -1));
        nav.addView(recent, new LinearLayout.LayoutParams(keyW, -1));
        addView(nav, new FrameLayout.LayoutParams(-2, -1, Gravity.LEFT));

        // notificationArea (marginTop 1dp): feedbackIconArea + notificationTrigger
        notificationArea = new LinearLayout(s);
        notificationArea.setOrientation(LinearLayout.HORIZONTAL);
        notificationArea.setGravity(Gravity.CENTER_VERTICAL);
        iconLayout = new LinearLayout(s);
        iconLayout.setOrientation(LinearLayout.HORIZONTAL);
        iconLayout.setGravity(Gravity.CENTER_VERTICAL);
        FrameLayout iconArea = new FrameLayout(s);
        iconArea.addView(iconLayout, new FrameLayout.LayoutParams(-2, -1));
        View smoke = new View(s);
        smoke.setBackgroundColor(0xaa000000); // notification_icon_area_smoke
        notificationArea.addView(iconArea, new LinearLayout.LayoutParams(-2, -1));

        LinearLayout trigger = new LinearLayout(s);
        trigger.setOrientation(LinearLayout.HORIZONTAL);
        trigger.setGravity(Gravity.CENTER_VERTICAL);
        clock = new H32R.Clock(s, false, 40 * k, 0xff525e79);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
        clp.leftMargin = H32R.kdp(s, 4);
        clp.rightMargin = H32R.kdp(s, 4);
        clp.bottomMargin = H32R.kdp(s, 3);
        trigger.addView(clock, clp);

        cluster = new LinearLayout(s);
        cluster.setOrientation(LinearLayout.HORIZONTAL);
        cluster.setGravity(Gravity.CENTER_VERTICAL);
        sv.netText = styled(null);
        sv.netText.setVisibility(GONE);
        sv.bluetooth = new ImageView(s);
        sv.bluetooth.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        sv.bluetooth.setVisibility(GONE);
        FrameLayout net = new FrameLayout(s);
        sv.signal = new ImageView(s);
        sv.type = new ImageView(s);
        net.addView(sv.signal, new FrameLayout.LayoutParams(-1, -1));
        net.addView(sv.type, new FrameLayout.LayoutParams(-1, -1));
        sv.battery = new ImageView(s);
        sv.battery.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        cluster.addView(sv.bluetooth, new LinearLayout.LayoutParams(iconSize, iconSize));
        cluster.addView(net, new LinearLayout.LayoutParams(iconSize, iconSize));
        cluster.addView(sv.battery, new LinearLayout.LayoutParams(iconSize, iconSize));
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-2, -2);
        cp.rightMargin = H32R.kdp(s, 16);
        trigger.addView(cluster, cp);
        notificationArea.addView(trigger, new LinearLayout.LayoutParams(-2, -1));

        FrameLayout.LayoutParams np = new FrameLayout.LayoutParams(-2, -1, Gravity.RIGHT);
        np.topMargin = H32R.dp(s, 1);
        if (!navOnly) {
            addView(notificationArea, np);
        }
        status.bind(sv);
    }

    TextView styled(String t) {
        TextView v = new TextView(svc);
        v.setTextColor(0xffffffff);
        v.setTextSize(14);
        v.setSingleLine(true);
        v.setText(t);
        return v;
    }

    public void setImeVisible(boolean v) {
        back.setIme(v);
    }

    /** NotificationIconArea / StatusBarIconView: newest first, at most config_maxNotificationIcons. */
    public void setNotifications(StatusBarNotification[] list) {
        iconLayout.removeAllViews();
        if (list == null) {
            return;
        }
        int n = 0;
        for (int i = list.length - 1; i >= 0 && n < maxIcons; i--) {
            StatusBarNotification sbn = list[i];
            if (sbn == null) {
                continue;
            }
            Notification nt = sbn.getNotification();
            if ((nt.flags & Notification.FLAG_ONGOING_EVENT) != 0 && false) {
                continue;
            }
            try {
                Context pc = svc.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
                Drawable dr = pc.getResources().getDrawable(nt.icon).mutate();
                dr.setLevel(nt.iconLevel);
                ImageView v = new ImageView(svc);
                v.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                int p = H32R.kdp(svc, 5);
                v.setPadding(p, p, p, p);
                v.setImageDrawable(dr);
                v.setColorFilter(0xffffffff, PorterDuff.Mode.SRC_IN);
                if (nt.number > 0 && false) {
                    v.setContentDescription(String.valueOf(nt.number));
                }
                iconLayout.addView(v, new LinearLayout.LayoutParams(iconSize + 2 * pad, iconSize));
                n++;
            } catch (Throwable t) {
                // skip
            }
        }
    }

    /** Opening the panel hides the notification area; closing shows it again. */
    public void setTriggerVisible(boolean v) {
        notificationArea.setVisibility(v ? VISIBLE : INVISIBLE);
    }

    /** NotificationTriggerTouchListener: upward fling or a sloppy tap opens the panel. */
    android.view.VelocityTracker vt;

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            host.closePanels();
            int x = (int) e.getX();
            if (!navOnly && x >= notificationArea.getLeft()) {
                return true;
            }
        }
        return false;
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (navOnly || e.getX() < notificationArea.getLeft() && e.getActionMasked() != MotionEvent.ACTION_DOWN) {
            return true;
        }
        if (vt == null) {
            vt = android.view.VelocityTracker.obtain();
        }
        vt.addMovement(e);
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                downX = e.getRawX();
                downY = e.getRawY();
                downT = e.getEventTime();
                return true;
            case MotionEvent.ACTION_UP:
                vt.computeCurrentVelocity(1000);
                float vy = vt.getYVelocity();
                vt.recycle();
                vt = null;
                int slop = android.view.ViewConfiguration.get(svc).getScaledTouchSlop() * 2;
                boolean tap = Math.hypot(e.getRawX() - downX, e.getRawY() - downY) <= slop;
                if (vy < -300 || tap) {
                    host.openPanel();
                }
                return true;
            case MotionEvent.ACTION_CANCEL:
                if (vt != null) {
                    vt.recycle();
                    vt = null;
                }
                return true;
            default:
                return true;
        }
    }

    public void destroy() {
        status.unbind(sv);
    }
}
