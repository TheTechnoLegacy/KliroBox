package com.techno.technoui.themes.common.notification;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.service.notification.StatusBarNotification;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.techno.technoui.UiNotificationListener;

import java.util.List;

/** Holo-style "change how this notification behaves" card. */
public final class NotifStyle {
    static Dialog open;
    static float d;

    static int dp(float v) {
        return Math.round(v * d);
    }

    static String root(Context base, String op, String pkg, int uid, String id, int imp) {
        try {
            String cmd = "CLASSPATH='" + base.getPackageCodePath() + "' app_process /system/bin "
                    + "com.techno.technoui.themes.common.notification.RootCh " + op + " " + pkg + " " + uid + " " + id + " " + imp + " 2>&1";
            Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", cmd});
            java.io.InputStream is = p.getInputStream();
            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[2048];
            int n;
            while ((n = is.read(buf)) > 0) {
                bo.write(buf, 0, n);
            }
            p.waitFor();
            return bo.toString("UTF-8").trim();
        } catch (Throwable t) {
            return "ERR " + t;
        }
    }

    public static void show(final Context base, final StatusBarNotification sbn) {
        final android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
        new Thread(new Runnable() {
            @Override
            public void run() {
                String id = sbn.getNotification().getChannelId();
                final String out = root(base, "get", sbn.getPackageName(), sbn.getUid(), id == null ? "" : id, 0);
                h.post(new Runnable() {
                    @Override
                    public void run() {
                        String[] f = out.split("\u0001");
                        if (f.length < 4 || !"OK".equals(f[0])) {
                            Toast.makeText(base, "No adjustable style (needs Root): "
                                    + (out.length() > 160 ? out.substring(0, 160) : out), Toast.LENGTH_LONG).show();
                            return;
                        }
                        build(base, sbn, f[1], f[2], Integer.parseInt(f[3]), f.length > 4 ? f[4] : "");
                    }
                });
            }
        }).start();
    }

    static void setImportance(final Context base, final StatusBarNotification sbn, final int imp) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                String id = sbn.getNotification().getChannelId();
                final String out = root(base, "set", sbn.getPackageName(), sbn.getUid(), id == null ? "" : id, imp);
                if (!out.startsWith("OK")) {
                    new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(base, "Couldn't change: " + out, Toast.LENGTH_LONG).show();
                        }
                    });
                }
            }
        }).start();
    }

    static void build(final Context base, final StatusBarNotification sbn, String channelName, String group,
            int importance, String groupNameIn) {
        if (open != null) {
            try {
                open.dismiss();
            } catch (Throwable t) {
                // ignore
            }
        }
        final Context c = new ContextThemeWrapper(base, android.R.style.Theme_Holo_Dialog_NoActionBar);
        d = base.getResources().getDisplayMetrics().density;
        final String pkg = sbn.getPackageName();
        final UiNotificationListener nl = UiNotificationListener.instance;
        PackageManager pm = base.getPackageManager();
        CharSequence appName = pkg;
        Drawable appIcon = null;
        try {
            appName = pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0));
            appIcon = pm.getApplicationIcon(pkg);
        } catch (Throwable t) {
            // keep defaults
        }
        String groupName = groupNameIn.length() > 0 ? groupNameIn : null;
        final String channelNameF = channelName;
        final int imp0 = importance;

        final Dialog dlg = new Dialog(c, android.R.style.Theme_Holo_Dialog_NoActionBar);
        open = dlg;
        LinearLayout root = new LinearLayout(c);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(16), dp(16), dp(16), dp(8));

        // header
        LinearLayout head = new LinearLayout(c);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        ImageView ic = new ImageView(c);
        ic.setImageDrawable(appIcon);
        head.addView(ic, new LinearLayout.LayoutParams(dp(48), dp(48)));
        LinearLayout names = new LinearLayout(c);
        names.setOrientation(LinearLayout.VERTICAL);
        names.setPadding(dp(12), 0, dp(8), 0);
        TextView t1 = text(c, channelNameF, 18, 0xffffffff);
        names.addView(t1);
        if (groupName != null) {
            names.addView(text(c, groupName, 14, 0xff999999));
        }
        names.addView(text(c, String.valueOf(appName), 14, 0xff999999));
        head.addView(names, new LinearLayout.LayoutParams(0, -2, 1f));
        ImageView gear = new ImageView(c);
        gear.setImageResource(android.R.drawable.ic_menu_preferences);
        gear.setPadding(dp(8), dp(8), dp(8), dp(8));
        gear.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent i = new Intent("android.settings.CHANNEL_NOTIFICATION_SETTINGS");
                    i.putExtra("android.provider.extra.APP_PACKAGE", pkg);
                    String cid = sbn.getNotification().getChannelId();
                    i.putExtra("android.provider.extra.CHANNEL_ID", cid);
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    dlg.dismiss();
                    base.startActivity(i);
                } catch (Throwable t) {
                    // ignore
                }
            }
        });
        head.addView(gear, new LinearLayout.LayoutParams(dp(40), dp(40)));
        root.addView(head);

        // options
        final boolean silent = imp0 <= 2;
        final OptionView[] opts = new OptionView[2];
        opts[0] = new OptionView(c, android.R.drawable.ic_lock_silent_mode_off, "Default", "Sound or vibration");
        opts[1] = new OptionView(c, android.R.drawable.ic_lock_silent_mode, "Silent", "No sound or vibration");
        LinearLayout.LayoutParams olp = new LinearLayout.LayoutParams(-1, -2);
        olp.topMargin = dp(12);
        root.addView(opts[0].root, olp);
        root.addView(opts[1].root, olp);
        opts[0].select(!silent);
        opts[1].select(silent);
        final Runnable[] apply = new Runnable[1];
        opts[0].root.setOnClickListener(new Pick(base, sbn, 3, opts, 0));
        opts[1].root.setOnClickListener(new Pick(base, sbn, 2, opts, 1));

        // buttons
        LinearLayout bar = new LinearLayout(c);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        Button dismiss = button(c, "Dismiss");
        Button off = button(c, "Turn off");
        Button done = button(c, "Done");
        dismiss.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    nl.cancelNotification(sbn.getKey());
                } catch (Throwable t) {
                    // ignore
                }
                dlg.dismiss();
            }
        });
        off.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    setImportance(base, sbn, 0);
                    nl.cancelNotification(sbn.getKey());
                } catch (Throwable t) {
                    // ignore
                }
                dlg.dismiss();
            }
        });
        done.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });
        bar.addView(dismiss);
        bar.addView(off);
        View sp = new View(c);
        bar.addView(sp, new LinearLayout.LayoutParams(0, 1, 1f));
        bar.addView(done);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(-1, -2);
        blp.topMargin = dp(8);
        root.addView(bar, blp);

        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setContentView(root);
        dlg.setCanceledOnTouchOutside(true);
        Window w = dlg.getWindow();
        w.setType(2032);
        WindowManager.LayoutParams lp = w.getAttributes();
        int sw = base.getResources().getDisplayMetrics().widthPixels;
        lp.width = Math.min(dp(380), (int) (sw * 0.92f));
        lp.dimAmount = 0.6f;
        w.setAttributes(lp);
        w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        try {
            dlg.show();
        } catch (Throwable t) {
            Toast.makeText(base, "Can't show the style card: " + t, Toast.LENGTH_LONG).show();
        }
    }

    static TextView text(Context c, String s, int sp, int color) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setSingleLine(true);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
        return t;
    }

    static Button button(Context c, String s) {
        Button b = new Button(c, null, android.R.attr.borderlessButtonStyle);
        b.setText(s);
        b.setTextColor(0xff33b5e5);
        return b;
    }

    public static final class OptionView {
        final LinearLayout root;
        final TextView desc;
        final TextView label;
        final ImageView icon;

        OptionView(Context c, int iconRes, String l, String dsc) {
            root = new LinearLayout(c);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(dp(12), dp(12), dp(12), dp(12));
            LinearLayout row = new LinearLayout(c);
            row.setGravity(Gravity.CENTER_VERTICAL);
            icon = new ImageView(c);
            icon.setImageResource(iconRes);
            row.addView(icon, new LinearLayout.LayoutParams(dp(28), dp(28)));
            label = text(c, l, 16, 0xffffffff);
            label.setPadding(dp(12), 0, 0, 0);
            row.addView(label);
            root.addView(row);
            desc = text(c, dsc, 14, 0xffbbbbbb);
            desc.setPadding(0, dp(6), 0, 0);
            root.addView(desc);
            root.setClickable(true);
        }

        void select(boolean on) {
            GradientDrawable g = new GradientDrawable();
            g.setCornerRadius(dp(2));
            g.setStroke(dp(on ? 2 : 1), on ? 0xff33b5e5 : 0x55ffffff);
            g.setColor(on ? 0x3333b5e5 : 0x00000000);
            root.setBackgroundDrawable(g);
            desc.setVisibility(on ? View.VISIBLE : View.GONE);
            label.setTextColor(on ? 0xffffffff : 0xff999999);
            icon.setAlpha(on ? 1f : 0.5f);
        }
    }

    public static final class Pick implements View.OnClickListener {
        final Context base;
        final StatusBarNotification sbn;
        final int importance;
        final OptionView[] opts;
        final int index;

        Pick(Context base, StatusBarNotification sbn, int importance, OptionView[] opts, int index) {
            this.base = base;
            this.sbn = sbn;
            this.importance = importance;
            this.opts = opts;
            this.index = index;
        }

        @Override
        public void onClick(View v) {
            setImportance(base, sbn, importance);
            opts[0].select(index == 0);
            opts[1].select(index == 1);
        }
    }
}
