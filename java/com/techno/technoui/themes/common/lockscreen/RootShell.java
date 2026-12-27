package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardActivityLauncher;

import android.content.ComponentName;
import android.content.Context;
import java.io.BufferedReader;
import java.io.InputStreamReader;

/** Root helpers (su): widget binding without the consent dialog, and dismissing the keyguard. */
public final class RootShell {
    static String run(String[] cmd) {
        try {
            final Process p = Runtime.getRuntime().exec(cmd);
            Thread killer = new Thread() {
                @Override
                public void run() {
                    try {
                        Thread.sleep(8000);
                        p.destroy();
                    } catch (InterruptedException e) {
                        // finished
                    }
                }
            };
            killer.start();
            BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream()));
            StringBuilder sb = new StringBuilder();
            String l;
            while ((l = r.readLine()) != null) {
                sb.append(l).append('\n');
            }
            p.waitFor();
            killer.interrupt();
            return sb.toString();
        } catch (Throwable t) {
            return "ERR " + t;
        }
    }

    /** blocking: call from a worker thread */
    public static boolean bindWidget(Context c, int id, ComponentName provider) {
        String inner = "CLASSPATH=" + c.getPackageCodePath() + " app_process /system/bin com.techno.technoui.themes.common.lockscreen.RootBind "
                + id + " " + provider.flattenToString();
        String o = run(new String[] {"su", "1000", "-c", inner});
        if (o.contains("OK")) {
            return true;
        }
        o = run(new String[] {"su", "-c", "su 1000 -c '" + inner + "'"});
        return o.contains("OK");
    }

    /** KeyguardActivityLauncher.dismissKeyguardOnNextActivity() equivalent (Android 8+: wm dismiss-keyguard) */
    static void dismissKeyguard() {
        new Thread() {
            @Override
            public void run() {
                RootShell.run(new String[] {"su", "-c", "wm dismiss-keyguard"});
            }
        }.start();
    }
}
