package com.techno.technoui.themes.icsmr.systembar;

import android.accessibilityservice.AccessibilityService;
import android.app.Notification;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.service.notification.StatusBarNotification;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.ArrayList;

/** tablet/TabletTicker: a 360dp ticker window bottom-right, 3 queued entries, 5 s each. */
final class Jt41Ticker {
    interface Host {
        void onTicking(boolean ticking);
    }

    private static final int QUEUE = 3, ADVANCE_MS = 5000;

    private static final class Entry {
        StatusBarNotification n;
        CharSequence text;
    }

    private final AccessibilityService svc;
    private final WindowManager wm;
    private final Host host;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final ArrayList<Entry> queue = new ArrayList<Entry>();
    private Entry current;
    private FrameLayout window;

    private final Runnable advance = new Runnable() {
        @Override
        public void run() {
            advance();
        }
    };

    Jt41Ticker(AccessibilityService s, Host h) {
        svc = s;
        host = h;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
    }

    void add(StatusBarNotification n, CharSequence text) {
        remove(n.getKey(), false);
        Entry e = new Entry();
        e.n = n;
        e.text = text;
        if (queue.size() >= QUEUE) {
            queue.remove(queue.size() - 1);
        }
        queue.add(e);
        if (current == null) {
            advance();
        }
    }

    void remove(String key, boolean advanceIfShowing) {
        for (int i = queue.size() - 1; i >= 0; i--) {
            if (queue.get(i).n.getKey().equals(key)) {
                queue.remove(i);
            }
        }
        if (advanceIfShowing && current != null && current.n.getKey().equals(key)) {
            advance();
        }
    }

    void halt() {
        handler.removeCallbacks(advance);
        queue.clear();
        current = null;
        close();
    }

    private void advance() {
        handler.removeCallbacks(advance);
        if (queue.isEmpty()) {
            current = null;
            close();
            return;
        }
        current = queue.remove(0);
        if (window == null) {
            window = new FrameLayout(svc);
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(Jt41R.dp(svc, 360), Jt41R.dp(svc, 64),
                    2032, 0x1000328, -3);
            lp.gravity = Gravity.BOTTOM | Gravity.RIGHT;
            lp.setTitle("NotificationTicker");
            try {
                wm.addView(window, lp);
            } catch (Throwable t) {
                window = null;
                current = null;
                return;
            }
            host.onTicking(true);
        }
        window.removeAllViews();
        View v = makeView(current);
        v.setAlpha(0f);
        window.addView(v, new FrameLayout.LayoutParams(-1, -1));
        v.animate().alpha(1f).setDuration(300);
        handler.postDelayed(advance, ADVANCE_MS);
    }

    private void close() {
        if (window != null) {
            try {
                wm.removeView(window);
            } catch (Throwable t) {
                // ignore
            }
            window = null;
            host.onTicking(false);
        }
    }

    /** system_bar_ticker_compat.xml */
    private View makeView(final Entry e) {
        final Notification n = e.n.getNotification();
        LinearLayout group = new LinearLayout(svc);
        group.setGravity(Gravity.BOTTOM);
        Drawable large = null;
        try {
            if (n.getLargeIcon() != null) {
                large = n.getLargeIcon().loadDrawable(svc.createPackageContext(e.n.getPackageName(),
                        Context.CONTEXT_IGNORE_SECURITY));
            }
        } catch (Throwable t) {
            large = null;
        }
        if (large != null) {
            ImageView l = new ImageView(svc);
            l.setScaleType(ImageView.ScaleType.FIT_CENTER);
            l.setImageDrawable(large);
            group.addView(l, new LinearLayout.LayoutParams(Jt41R.dp(svc, 64), Jt41R.dp(svc, 64)));
        }
        LinearLayout bar = new LinearLayout(svc);
        bar.setBackgroundColor(0xff000000);
        ImageView icon = new ImageView(svc);
        icon.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        icon.setImageDrawable(Jt41Bar.smallIcon(svc, e.n));
        icon.setPadding(Jt41R.dp(svc, 20), Jt41R.dp(svc, 12), Jt41R.dp(svc, 20), Jt41R.dp(svc, 12));
        TextView text = Jt41R.text(svc, 14, 0xffffffff);
        text.setSingleLine(false);
        text.setMaxLines(2);
        text.setGravity(Gravity.CENTER_VERTICAL);
        text.setText(e.text);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, -1, 1f);
        tl.leftMargin = Jt41R.dp(svc, 12);
        if (large == null) {
            bar.addView(icon, new LinearLayout.LayoutParams(Jt41R.dp(svc, 64), -1));
            bar.addView(text, tl);
        } else {
            bar.addView(text, tl);
            bar.addView(icon, new LinearLayout.LayoutParams(Jt41R.dp(svc, 64), -1));
        }
        group.addView(bar, new LinearLayout.LayoutParams(0, Jt41R.dp(svc, 48), 1f));
        group.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                halt();
                Jt41Panel.send(n.contentIntent);
            }
        });
        return group;
    }
}
