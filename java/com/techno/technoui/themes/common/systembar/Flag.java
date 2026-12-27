package com.techno.technoui.themes.common.systembar;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;

/**
 * Hides / restores the real System UI bar icons: sets the global flag for the Xposed hook and
 * (module-free) fabricates System UI resource overlays that shrink the icons to nothing.
 */
public final class Flag {
    static final java.util.regex.Pattern PAT = java.util.regex.Pattern.compile(
            "^(?!.*(keyguard|lockscreen|shade|qs_|volume|media|dialog|screenshot|biometric|udfps|wallpaper|"
            + "notification_row|notification_shade|ongoing_activity|call_chip)).*(light_mode_icon|dark_mode_icon|"
            + "^status_bar|notification_icon|batterymeter|battery|clock|percent|status_icon|statusbar|"
            + "system_icon|signal).*$");
    static final String SLOTS = "rotate,headset,bluetooth,alarm_clock,volume,zen,hotspot,cast,managed_profile,"
            + "nfc,sync_failing,vpn,wifi,mobile,airplane,ethernet,call_strength,data_saver,location,"
            + "speakerphone,tty,battery,clock,no_sim,mute,volte,ims_volte,wifi_calling,phone_evdo_signal,"
            + "phone_signal,secure,screen_record,privacy,satellite,hearing_aid,nfc,alarm,stopwatch";

    static ArrayList<String> colors(Context sc) {
        ArrayList<String> out = new ArrayList<String>();
        android.content.res.Resources r = sc.getResources();
        for (int t = 1; t <= 0x30; t++) {
            int miss = 0;
            for (int e = 0; e < 0x4000 && miss < 400; e++) {
                int id = 0x7f000000 | (t << 16) | e;
                try {
                    if (!"color".equals(r.getResourceTypeName(id))) {
                        break;
                    }
                    miss = 0;
                    String n = r.getResourceEntryName(id);
                    if (PAT.matcher(n).matches()) {
                        out.add(n);
                    }
                } catch (Throwable x) {
                    miss++;
                }
            }
        }
        return out;
    }

    static Context app() {
        try {
            return (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication")
                    .invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }

    static String su(String cmd) {
        try {
            Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", cmd});
            InputStream is = p.getInputStream();
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] b = new byte[4096];
            int n;
            while ((n = is.read(b)) > 0) {
                bo.write(b, 0, n);
            }
            p.waitFor();
            return bo.toString("UTF-8");
        } catch (Throwable t) {
            return "su failed: " + t;
        }
    }

    static volatile int want = -1;
    static boolean watching;
    static final android.content.SharedPreferences.OnSharedPreferenceChangeListener WATCH =
            new android.content.SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override
                public void onSharedPreferenceChanged(android.content.SharedPreferences sp, String k) {
                    if ("use_notification_panel".equals(k) || "system_bar_method".equals(k)) {
                        synchronized (Flag.class) {
                            applied = -2;
                        }
                        set(want == 1);
                    }
                }
            };

    public static void refresh() {
        boolean first;
        synchronized (Flag.class) {
            first = applied == -1 && !running;
        }
        if (first) {
            set(false);
        }
    }

    public static void watch() {
        if (watching) {
            return;
        }
        Context c = app();
        if (c == null) {
            return;
        }
        try {
            com.techno.technoui.themes.common.recents.Rc.sp(c).registerOnSharedPreferenceChangeListener(WATCH);
            watching = true;
        } catch (Throwable t) {
            // ignore
        }
    }

    static int applied = -1;
    static boolean running;

    /** Last call wins; applied by one worker so quick off/on bar rebuilds can't race each other. */
    public static synchronized void set(boolean hide) {
        watch();
        want = hide ? 1 : 0;
        if (running) {
            return;
        }
        running = true;
        final boolean quick = !hide;
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (!quick) {
                        Thread.sleep(400);
                    }
                } catch (Throwable t) {
                    // ignore
                }
                while (true) {
                    int w;
                    synchronized (Flag.class) {
                        w = want;
                        if (w == applied) {
                            running = false;
                            return;
                        }
                        applied = w;
                    }
                    apply(w == 1);
                    try {
                        Thread.sleep(200);
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            }
        }).start();
    }

    static String firstColor;
    static long lastTick;
    static boolean alt;

    /** A notification changed: nudge System UI so the icon tint overlay is applied again. */
    public static void tick() {
        final String res;
        synchronized (Flag.class) {
            res = firstColor;
            long n = System.currentTimeMillis();
            if (applied != 1 || res == null || n - lastTick < 2500) {
                return;
            }
            lastTick = n;
            alt = !alt;
        }
        final String val = alt ? "0x01000000" : "0x00000000";
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(600);
                } catch (Throwable t) {
                    // ignore
                }
                su("cmd overlay fabricate --name technoui_0 --target com.android.systemui"
                        + " com.android.systemui:color/" + res + " 0x1c " + val + " 2>&1;"
                        + "cmd overlay enable --user 0 com.android.shell:technoui_0");
            }
        }).start();
    }

    static void apply(final boolean hide) {
        boolean panel = false;
        try {
            Context pc = app();
            panel = com.techno.technoui.themes.common.recents.Rc.root(pc)
                    && com.techno.technoui.themes.common.recents.Rc.sp(pc).getBoolean("use_notification_panel", true);
        } catch (Throwable t) {
            // keep false
        }
        String base = hide ? "notification-icons system-icons clock home back recents search" : "";
        String ext = panel ? " statusbar-expansion quick-settings" : "";
        if ((base + ext).trim().length() == 0) {
            su("cmd statusbar send-disable-flag none 2>&1");
        } else {
            String o = su("cmd statusbar send-disable-flag " + (base + ext).trim() + " 2>&1").trim();
            if (o.length() > 0 && base.contains("back")) {
                su("cmd statusbar send-disable-flag " + (base.replace(" back", "") + ext).trim() + " 2>&1");
            }
        }
        new Object() {
            void go() {
                su("settings put global technoui_hide " + (hide ? 1 : 0));
                final Context c = app();
                ArrayList<String> found = new ArrayList<String>();
                try {
                    if (hide) {
                        found = colors(c.createPackageContext("com.android.systemui", 0));
                    }
                } catch (Throwable t) {
                    // ignore
                }
                StringBuilder sb = new StringBuilder();
                firstColor = found.isEmpty() ? null : found.get(0);
                if (hide) {
                    for (int i = 0; i < found.size(); i++) {
                        String n = "technoui_" + i;
                        sb.append("cmd overlay fabricate --name ").append(n)
                                .append(" --target com.android.systemui com.android.systemui:color/")
                                .append(found.get(i)).append(" 0x1c 0x00000000 2>&1;");
                        sb.append("cmd overlay enable --user 0 com.android.shell:").append(n).append(" 2>&1;");
                    }
                    sb.append("settings put global technoui_ovl_n ").append(found.size()).append(";");
                    sb.append("cur=$(settings get secure icon_blacklist);"
                            + "[ \"$(settings get global technoui_bl_prev)\" = null ] && { [ \"$cur\" = null ] && cur=-;"
                            + " settings put global technoui_bl_prev \"$cur\"; };"
                            + "settings put secure icon_blacklist " + SLOTS + ";");
                } else {
                    sb.append("n=$(settings get global technoui_ovl_n); [ \"$n\" = null ] && n=0; i=0;"
                            + "while [ $i -lt $n ]; do cmd overlay disable --user 0 com.android.shell:technoui_$i;"
                            + " i=$((i+1)); done;"
                            + "settings delete global technoui_ovl_n;"
                            + "p=$(settings get global technoui_bl_prev);"
                            + "if [ \"$p\" != null ]; then if [ \"$p\" = - ]; then settings delete secure icon_blacklist;"
                            + " else settings put secure icon_blacklist \"$p\"; fi;"
                            + " settings delete global technoui_bl_prev; fi;");
                }
                final String out = su(sb.toString()).trim();
                final String names = found.toString();
                if (hide && c != null) {
                    final String msg = "Overlay: " + found.size() + " colours"
                            + (out.length() > 0 ? " | " + (out.length() > 160 ? out.substring(0, 160) : out) : " | ok")
                            + "\n" + names;
                    new Handler(Looper.getMainLooper()).post(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(c, msg, Toast.LENGTH_LONG).show();
                        }
                    });
                }
            }
        }.go();
    }
}
