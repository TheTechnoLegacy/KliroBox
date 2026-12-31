package com.techno.technoui.p51;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.os.Bundle;
import android.os.SystemClock;
import android.service.notification.StatusBarNotification;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.Button;
import android.widget.Chronometer;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import java.text.NumberFormat;
import java.util.Date;

/** The Material templates of 5.1's Notification.Builder, filled from a posted notification. */
public final class P51Rows {
    final Context themed;
    final Runnable collapse;

    public P51Rows(Context themed, Runnable collapse) {
        this.themed = themed;
        this.collapse = collapse;
    }

    static CharSequence cs(Bundle e, String k) {
        CharSequence c = e == null ? null : e.getCharSequence(k);
        return c == null || c.length() == 0 ? null : c;
    }

    public View contracted(StatusBarNotification sbn, ViewGroup parent) {
        Notification n = sbn.getNotification();
        if (n.contentView != null) {
            try {
                return n.contentView.apply(themed, parent);
            } catch (Throwable t) {
                // fall back to the standard template
            }
        }
        View v = LayoutInflater.from(themed).inflate(R.layout.notification_template_material_base, parent, false);
        fill(v, sbn);
        return v;
    }

    public View expanded(StatusBarNotification sbn, ViewGroup parent) {
        Notification n = sbn.getNotification();
        if (n.bigContentView != null) {
            try {
                return n.bigContentView.apply(themed, parent);
            } catch (Throwable t) {
                // fall back to the standard templates
            }
        } else if (n.contentView != null) {
            return null;
        }
        Bundle e = n.extras;
        Object pic = e == null ? null : e.get(Notification.EXTRA_PICTURE);
        CharSequence[] lines = e == null ? null : e.getCharSequenceArray(Notification.EXTRA_TEXT_LINES);
        CharSequence big = cs(e, Notification.EXTRA_BIG_TEXT);
        boolean actions = n.actions != null && n.actions.length > 0;
        int layout = pic instanceof Bitmap ? R.layout.notification_template_material_big_picture
                : lines != null && lines.length > 0 ? R.layout.notification_template_material_inbox
                : big != null ? R.layout.notification_template_material_big_text
                : actions ? R.layout.notification_template_material_big_base : 0;
        if (layout == 0) {
            return null;
        }
        View v = LayoutInflater.from(themed).inflate(layout, parent, false);
        fill(v, sbn);
        if (pic instanceof Bitmap) {
            image(v, R.id.big_picture, (Bitmap) pic);
        }
        CharSequence title = cs(e, Notification.EXTRA_TITLE_BIG);
        if (title != null) {
            text(v, R.id.title, title);
        }
        if (layout == R.layout.notification_template_material_big_text) {
            text(v, R.id.big_text, big);
            gone(v, R.id.text);
        } else if (layout == R.layout.notification_template_material_inbox) {
            int[] rows = {R.id.inbox_text0, R.id.inbox_text1, R.id.inbox_text2, R.id.inbox_text3,
                    R.id.inbox_text4, R.id.inbox_text5, R.id.inbox_text6};
            for (int i = 0; i < rows.length && i < lines.length; i++) {
                text(v, rows[i], lines[i]);
            }
            gone(v, R.id.text);
        }
        CharSequence summary = cs(e, Notification.EXTRA_SUMMARY_TEXT);
        if (summary != null) {
            text(v, R.id.text, summary);
            show(v, R.id.line3);
            show(v, R.id.overflow_divider);
        }
        if (actions) {
            actions(v, sbn);
        }
        return v;
    }

    private void fill(View v, StatusBarNotification sbn) {
        Notification n = sbn.getNotification();
        Bundle e = n.extras;
        Context pkg = themed;
        try {
            pkg = themed.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
        } catch (Throwable t) {
            // ignore
        }
        Drawable small = load(n.getSmallIcon(), pkg);
        Drawable large = load(n.getLargeIcon(), pkg);
        int color = n.color != Notification.COLOR_DEFAULT ? n.color
                : themed.getResources().getColor(R.color.notification_icon_bg_color);
        ImageView icon = (ImageView) v.findViewById(R.id.icon);
        ImageView right = (ImageView) v.findViewById(R.id.right_icon);
        if (icon != null) {
            icon.setVisibility(View.VISIBLE);
            if (large != null) {
                icon.setImageDrawable(large);
                if (right != null && small != null) {
                    right.setVisibility(View.VISIBLE);
                    right.setImageDrawable(small.mutate());
                    legacyBackground(right, color, Math.round(3 * themed.getResources().getDisplayMetrics().density));
                }
            } else {
                icon.setImageDrawable(small);
                legacyBackground(icon, color, themed.getResources().getDimensionPixelSize(R.dimen.notification_large_icon_circle_padding));
            }
        }
        CharSequence title = cs(e, Notification.EXTRA_TITLE);
        CharSequence body = cs(e, Notification.EXTRA_TEXT);
        CharSequence sub = cs(e, Notification.EXTRA_SUB_TEXT);
        CharSequence info = cs(e, Notification.EXTRA_INFO_TEXT);
        if (title == null) {
            try {
                title = themed.getPackageManager().getApplicationLabel(
                        themed.getPackageManager().getApplicationInfo(sbn.getPackageName(), 0));
            } catch (Throwable t) {
                title = sbn.getPackageName();
            }
        }
        text(v, R.id.title, title);
        boolean line3 = false, line2 = false;
        if (body != null) {
            text(v, R.id.text, body);
            line3 = true;
        }
        if (info == null && n.number > 0) {
            info = NumberFormat.getIntegerInstance().format(n.number);
        }
        if (info != null) {
            text(v, R.id.info, info);
            line3 = true;
        }
        int max = e == null ? 0 : e.getInt(Notification.EXTRA_PROGRESS_MAX, 0);
        boolean indeterminate = e != null && e.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE);
        if (sub != null) {
            text(v, R.id.text, sub);
            line3 = true;
            if (body != null) {
                text(v, R.id.text2, body);
                line2 = true;
            }
        } else if (max != 0 || indeterminate) {
            View p = stubbed(v, android.R.id.progress);
            if (p instanceof ProgressBar) {
                p.setVisibility(View.VISIBLE);
                ((ProgressBar) p).setIndeterminate(indeterminate);
                ((ProgressBar) p).setMax(max);
                ((ProgressBar) p).setProgress(e.getInt(Notification.EXTRA_PROGRESS, 0));
                line2 = true;
            }
        }
        if (e == null || e.getBoolean(Notification.EXTRA_SHOW_WHEN, true)) {
            if (e != null && e.getBoolean(Notification.EXTRA_SHOW_CHRONOMETER)) {
                View c = stubbed(v, R.id.chronometer);
                if (c instanceof Chronometer) {
                    c.setVisibility(View.VISIBLE);
                    ((Chronometer) c).setBase(n.when + (SystemClock.elapsedRealtime() - System.currentTimeMillis()));
                    ((Chronometer) c).start();
                }
            } else if (n.when != 0) {
                View t = stubbed(v, R.id.time);
                if (t instanceof TextView) {
                    t.setVisibility(View.VISIBLE);
                    boolean today = android.text.format.DateUtils.isToday(n.when);
                    ((TextView) t).setText(today ? android.text.format.DateFormat.getTimeFormat(themed).format(new Date(n.when))
                            : android.text.format.DateFormat.getDateFormat(themed).format(new Date(n.when)));
                }
            }
        }
        View line1 = v.findViewById(R.id.line1);
        if (line1 != null) {
            int pad = themed.getResources().getDimensionPixelSize(line2 && line3
                    ? R.dimen.notification_top_pad_narrow : R.dimen.notification_top_pad);
            line1.setPadding(0, pad, 0, 0);
        }
        View l3 = v.findViewById(R.id.line3);
        if (l3 != null) {
            l3.setVisibility(line3 ? View.VISIBLE : View.GONE);
        }
        View od = v.findViewById(R.id.overflow_divider);
        if (od != null) {
            od.setVisibility(line3 ? View.VISIBLE : View.GONE);
        }
    }

    private void actions(View v, StatusBarNotification sbn) {
        ViewGroup box = (ViewGroup) v.findViewById(R.id.actions);
        if (box == null) {
            return;
        }
        box.setVisibility(View.VISIBLE);
        box.removeAllViews();
        show(v, R.id.action_divider);
        Context pkg = themed;
        try {
            pkg = themed.createPackageContext(sbn.getPackageName(), Context.CONTEXT_IGNORE_SECURITY);
        } catch (Throwable t) {
            // ignore
        }
        Notification.Action[] a = sbn.getNotification().actions;
        for (int i = 0; i < a.length && i < 3; i++) {
            Button b = (Button) LayoutInflater.from(themed).inflate(R.layout.notification_material_action, box, false);
            b.setText(a[i].title);
            Drawable d = load(a[i].getIcon(), pkg);
            if (d != null) {
                int s = Math.round(24 * themed.getResources().getDisplayMetrics().density);
                d = d.mutate();
                d.setBounds(0, 0, s, s);
                d.setColorFilter(b.getCurrentTextColor(), PorterDuff.Mode.SRC_ATOP);
                b.setCompoundDrawablesRelative(d, null, null, null);
            }
            final PendingIntent pi = a[i].actionIntent;
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View x) {
                    try {
                        pi.send();
                    } catch (Throwable t) {
                        // ignore
                    }
                    collapse.run();
                }
            });
            box.addView(b, new LinearLayout.LayoutParams(0, b.getLayoutParams().height, 1f));
        }
    }

    private void legacyBackground(ImageView v, int color, int padding) {
        Drawable bg = themed.getDrawable(R.drawable.notification_icon_legacy_bg).mutate();
        bg.setColorFilter(color, PorterDuff.Mode.SRC_ATOP);
        v.setBackground(bg);
        v.setPadding(padding, padding, padding, padding);
    }

    private Drawable load(Icon i, Context pkg) {
        try {
            return i == null ? null : i.loadDrawable(pkg);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Inflates the ViewStub holding {@code id}, if it is still a stub. */
    private View stubbed(View root, int id) {
        View v = root.findViewById(id);
        if (v instanceof ViewStub) {
            ((ViewStub) v).setInflatedId(id);
            return ((ViewStub) v).inflate();
        }
        return v;
    }

    private static void text(View root, int id, CharSequence s) {
        View v = root.findViewById(id);
        if (v instanceof TextView) {
            ((TextView) v).setText(s);
            v.setVisibility(View.VISIBLE);
        }
    }

    private static void image(View root, int id, Bitmap b) {
        View v = root.findViewById(id);
        if (v instanceof ImageView) {
            ((ImageView) v).setImageBitmap(b);
        }
    }

    private static void gone(View root, int id) {
        View v = root.findViewById(id);
        if (v != null) {
            v.setVisibility(View.GONE);
        }
    }

    private static void show(View root, int id) {
        View v = root.findViewById(id);
        if (v != null) {
            v.setVisibility(View.VISIBLE);
        }
    }
}
