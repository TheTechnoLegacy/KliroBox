package com.techno.technoui.themes.common.lowbattery;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.techno.technoui.themes.common.prefs.IcsSettings;

/** Android 5.1 low battery warning: SystemUI PowerNotificationWarnings heads-up notification (Material light card). */
public final class LbHeads {
    static final int ACCENT = 0xfff4511e; // battery_saver_mode_color

    static AlertDialog dlg;
    static boolean dummy;

    /** low battery style derived from the selected theme */
    static String style(SharedPreferences p) {
        String t = p.getString("theme", "android_40");
        if ("android_10_22".equals(t) || "android_23".equals(t) || "android_51".equals(t)) {
            return t;
        }
        if ("android_32".equals(t)) {
            return "android_3x";
        }
        return "android_4x";
    }

    static String autoSound(SharedPreferences p) {
        String t = p.getString("theme", "android_40");
        if ("android_32".equals(t)) {
            return "a32";
        }
        if ("android_44".equals(t)) {
            return "a44";
        }
        if ("android_51".equals(t)) {
            return "a51";
        }
        if ("android_10_22".equals(t) || "android_23".equals(t)) {
            return "a22";
        }
        return "a40";
    }

    static boolean is51(Context c) {
        return "android_51".equals(style(IcsSettings.prefs(c)));
    }

    /** window params: 5.1 heads-up card, or an invisible 1px holder while a real Holo dialog is shown */
    static void fix(WindowManager.LayoutParams p, Context c) {
        if (dummy) {
            p.width = 1;
            p.height = 1;
            p.gravity = Gravity.TOP | Gravity.LEFT;
            p.flags = 0x00000008 | 0x00000010 | 0x00000020;
            p.windowAnimations = 0;
            return;
        }
        if (!is51(c)) {
            return;
        }
        p.width = -1;
        p.height = -2;
        p.gravity = Gravity.TOP;
        p.flags = 0x00000008 | 0x00000020 | 0x00000100 | 0x01000000;
        p.windowAnimations = 0x01030004;
    }

    /** called from LowBattery.dismiss() */
    static void closeDialog() {
        AlertDialog d = dlg;
        dlg = null;
        dummy = false;
        if (d != null) {
            try {
                d.dismiss();
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    /** returns true when this style is drawn here (5.1 card, or the real Holo AlertDialog for 3.2 / 4.x) */
    static boolean custom(LowBattery lb) {
        String st = style(IcsSettings.prefs(lb.svc));
        if ("android_51".equals(st)) {
            build(lb);
            return true;
        }
        if ("android_3x".equals(st) || "android_4x".equals(st)) {
            try {
                return holo(lb, "android_3x".equals(st));
            } catch (Throwable t) {
                dummy = false;
                dlg = null;
                return false;
            }
        }
        return false;
    }

    /** PowerUI.showLowBatteryWarning: AlertDialog + battery_low.xml (3.2.4_r1 / 4.0-4.4) */
    static boolean holo(final LowBattery lb, boolean hc) {
        final Context c = lb.svc;
        final float d = c.getResources().getDisplayMetrics().density;
        int idc = c.getResources().getIdentifier("lb_battery_low_battery", "drawable", c.getPackageName());
        LinearLayout v = new LinearLayout(c);
        v.setOrientation(LinearLayout.VERTICAL);
        v.setGravity(Gravity.CENTER);
        int pad = hc ? 0 : Math.round(16 * d);
        v.setPadding(pad, pad, pad, pad);
        TextView sub = new TextView(c);
        sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        if (hc) {
            sub.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 18);
            sub.setPadding(Math.round(19 * d), 0, 0, 0);
        }
        sub.setTextColor(0xffffffff);
        sub.setGravity(Gravity.LEFT);
        sub.setText("The battery is getting low.");
        v.addView(sub, new LinearLayout.LayoutParams(-1, -2));
        TextView lvl = new TextView(c);
        lvl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        if (hc) {
            lvl.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 18);
            lvl.setPadding(Math.round(19 * d), 0, 0, 10);
        } else {
            lvl.setPadding(0, 0, 0, Math.round(16 * d));
        }
        lvl.setTextColor(0xffffffff);
        lvl.setGravity(Gravity.LEFT);
        lvl.setText(lb.levelText());
        v.addView(lvl, new LinearLayout.LayoutParams(-1, -2));
        android.widget.ImageView im = new android.widget.ImageView(c);
        if (idc != 0) {
            im.setImageResource(idc);
        }
        if (hc) {
            im.setPadding(0, 10, 0, 15);
        }
        v.addView(im, new LinearLayout.LayoutParams(-2, -2));

        AlertDialog.Builder b = new AlertDialog.Builder(c, 2); // THEME_HOLO_DARK
        b.setCancelable(true);
        b.setTitle(hc ? "Please connect charger" : "Connect charger");
        b.setView(v);
        b.setIconAttribute(0x01010355); // android.R.attr.alertDialogIcon
        b.setPositiveButton(android.R.string.ok, null);
        b.setNegativeButton("Battery use", new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface di, int which) {
                lb.usage();
            }
        });
        final AlertDialog dg = b.create();
        dg.getWindow().setType(2032);
        dummy = true;
        lb.lvl = lvl;
        lb.root = new FrameLayout(c);
        dg.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface di) {
                if (dlg == dg) {
                    dlg = null;
                    lb.dismiss();
                }
            }
        });
        dlg = dg;
        dg.show();
        if (hc) {
            try {
                android.widget.Button pos = dg.getButton(DialogInterface.BUTTON_POSITIVE);
                android.widget.Button neg = dg.getButton(DialogInterface.BUTTON_NEGATIVE);
                android.view.ViewGroup pr = (android.view.ViewGroup) pos.getParent();
                if (pr == neg.getParent() && pr.indexOfChild(pos) > pr.indexOfChild(neg)) {
                    int ni = pr.indexOfChild(neg);
                    pr.removeView(pos);
                    pr.addView(pos, ni);
                }
            } catch (Throwable t) {
                // ignore
            }
        }
        return true;
    }

    /** ic_power_low (48x48 viewport) */
    public static final class Icon extends Drawable {
        final Path path = new Path();
        final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        Icon(int color) {
            paint.setColor(color);
            path.setFillType(Path.FillType.EVEN_ODD);
            path.moveTo(30, 6); path.lineTo(30, 2); path.lineTo(18, 2); path.lineTo(18, 6); path.lineTo(10, 6);
            path.lineTo(10, 46); path.lineTo(38, 46); path.lineTo(38, 6); path.close();
            path.moveTo(26, 37); path.lineTo(22, 37); path.lineTo(22, 33); path.lineTo(26, 33); path.close();
            path.moveTo(26, 30); path.lineTo(22, 30); path.lineTo(22, 15); path.lineTo(26, 15); path.close();
        }
        @Override public void draw(Canvas c) {
            android.graphics.Rect b = getBounds();
            int s = c.save();
            c.translate(b.left, b.top);
            c.scale(b.width() / 48f, b.height() / 48f);
            c.drawPath(path, paint);
            c.restoreToCount(s);
        }
        @Override public void setAlpha(int a) { paint.setAlpha(a); }
        @Override public void setColorFilter(android.graphics.ColorFilter f) { paint.setColorFilter(f); }
        @Override public int getOpacity() { return -3; }
    }

    static void build(final LowBattery lb) {
        final Context c = lb.svc;
        final float d = c.getResources().getDisplayMetrics().density;
        // HeadsUpNotificationView: scrim + content_holder (side padding 8dp, elevation 8dp)
        FrameLayout root = new FrameLayout(c);
        GradientDrawable scrim = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[] {0x55000000, 0x00000000});
        root.setBackgroundDrawable(scrim);
        FrameLayout holder = new FrameLayout(c);
        int sp = Math.round(8 * d);
        holder.setPadding(sp, 0, sp, 0);
        try {
            holder.setElevation(8 * d);
        } catch (Throwable t) {
            // ignore
        }
        root.addView(holder, new FrameLayout.LayoutParams(-1, -2));

        // notification row background: #fffafafa, 2dp corners
        FrameLayout card = new FrameLayout(c);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xfffafafa);
        bg.setCornerRadius(2 * d);
        card.setBackgroundDrawable(bg);
        card.setMinimumHeight(Math.round(65 * d));
        holder.addView(card, new FrameLayout.LayoutParams(-1, -2));

        // notification_template_icon_group: 64dp, icon 24dp with 12dp margins
        View ic = new View(c);
        ic.setBackgroundDrawable(new Icon(ACCENT));
        FrameLayout.LayoutParams ip = new FrameLayout.LayoutParams(Math.round(40 * d), Math.round(40 * d));
        ip.setMargins(Math.round(12 * d), Math.round(12 * d), 0, 0);
        card.addView(ic, ip);
        ic.setPadding(Math.round(8 * d), Math.round(8 * d), Math.round(8 * d), Math.round(8 * d));

        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setMinimumHeight(Math.round(64 * d));
        FrameLayout.LayoutParams colp = new FrameLayout.LayoutParams(-1, -2);
        colp.leftMargin = Math.round(64 * d);
        card.addView(col, colp);

        TextView title = new TextView(c);
        title.setSingleLine(true);
        title.setText("Battery is low");
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        title.setTextColor(0xde000000);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(-1, -2);
        tp.topMargin = Math.round(12 * d);
        tp.rightMargin = Math.round(8 * d);
        col.addView(title, tp);

        TextView text = new TextView(c);
        text.setSingleLine(true);
        text.setText(lb.levelText());
        text.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        text.setTextColor(0x8a000000);
        LinearLayout.LayoutParams xp = new LinearLayout.LayoutParams(-1, -2);
        xp.rightMargin = Math.round(8 * d);
        col.addView(text, xp);
        lb.lvl = text;

        // action_divider: 1dp, marginTop 10dp
        View div = new View(c);
        div.setBackgroundColor(0x1f000000);
        LinearLayout.LayoutParams dvp = new LinearLayout.LayoutParams(-1, Math.max(1, Math.round(d)));
        dvp.topMargin = Math.round(10 * d);
        col.addView(div, dvp);

        // notification_material_action: 48dp, paddingStart 8dp, 13sp secondary text, caps; list marginStart -8dp, marginBottom 8dp
        TextView act = new TextView(c);
        act.setText("Turn on battery saver".toUpperCase());
        act.setSingleLine(true);
        act.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        act.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        act.setTextColor(0x8a000000);
        act.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        act.setPadding(Math.round(8 * d), 0, 0, 0);
        try {
            act.setBackground(new RippleDrawable(ColorStateList.valueOf(0x1f000000), null, new ColorDrawable(0xffffffff)));
        } catch (Throwable t) {
            // ignore
        }
        LinearLayout.LayoutParams ap = new LinearLayout.LayoutParams(-1, Math.round(48 * d));
        ap.leftMargin = -Math.round(8 * d);
        ap.bottomMargin = Math.round(8 * d);
        col.addView(act, ap);

        act.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent i = new Intent("android.settings.BATTERY_SAVER_SETTINGS");
                    i.setFlags(0x58800000);
                    lb.svc.startActivity(i);
                } catch (Throwable t) {
                    // ignore
                }
                lb.dismiss();
            }
        });
        View.OnClickListener open = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                lb.usage();
            }
        };
        card.setOnClickListener(open);
        final FrameLayout rt = root;
        root.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (lb.root == rt) {
                    lb.dismiss();
                }
            }
        }, 6000);
        lb.root = root;
    }
}
