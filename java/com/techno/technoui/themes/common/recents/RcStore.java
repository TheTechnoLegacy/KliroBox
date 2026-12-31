package com.techno.technoui.themes.common.recents;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.accessibility.AccessibilityEvent;
import android.view.inputmethod.InputMethodInfo;
import android.view.inputmethod.InputMethodManager;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class RcStore {
    static final int MAX = 20;
    static final HashSet<String> dismissed = new HashSet<String>();
    static final HashMap<String, Bitmap> thumbs = new HashMap<String, Bitmap>();

    static HashSet<String> skip(Context c) {
        HashSet<String> s = new HashSet<String>();
        s.add("com.android.systemui");
        s.add("android");
        s.add(c.getPackageName());
        try {
            PackageManager pm = c.getPackageManager();
            Intent home = new Intent(Intent.ACTION_MAIN);
            home.addCategory(Intent.CATEGORY_HOME);
            for (ResolveInfo ri : pm.queryIntentActivities(home, 0)) {
                s.add(ri.activityInfo.packageName);
            }
            InputMethodManager imm = (InputMethodManager) c.getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) {
                for (InputMethodInfo ii : imm.getEnabledInputMethodList()) {
                    s.add(ii.getPackageName());
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        return s;
    }

    static List<String> mru(Context c) {
        ArrayList<String> out = new ArrayList<String>();
        try {
            String v = c.getSharedPreferences("recents", 0).getString("mru", "");
            for (String p : v.split("\n")) {
                if (p.length() > 0) {
                    out.add(p);
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        return out;
    }

    static void saveMru(Context c, List<String> l) {
        StringBuilder sb = new StringBuilder();
        for (String p : l) {
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(p);
        }
        c.getSharedPreferences("recents", 0).edit().putString("mru", sb.toString()).commit();
    }

    static void onWindow(AccessibilityService s, AccessibilityEvent e) {
        CharSequence pk = e.getPackageName();
        CharSequence cl = e.getClassName();
        if (pk == null || cl == null) {
            return;
        }
        String pkg = pk.toString();
        if (skip(s).contains(pkg)) {
            return;
        }
        if (s.getPackageManager().getLaunchIntentForPackage(pkg) == null) {
            return;
        }
        List<String> l = mru(s);
        l.remove(pkg);
        l.add(0, pkg);
        while (l.size() > MAX) {
            l.remove(l.size() - 1);
        }
        saveMru(s, l);
        synchronized (dismissed) {
            dismissed.remove(pkg);
        }
    }

    static RcItem make(Context c, String pkg, int taskId) {
        try {
            PackageManager pm = c.getPackageManager();
            RcItem it = new RcItem();
            it.pkg = pkg;
            it.taskId = taskId;
            it.label = pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0));
            it.icon = pm.getApplicationIcon(pkg);
            return it;
        } catch (Throwable t) {
            return null;
        }
    }

    static List<RcItem> fromMru(Context c) {
        ArrayList<RcItem> out = new ArrayList<RcItem>();
        HashSet<String> skip = skip(c);
        for (String p : mru(c)) {
            if (skip.contains(p)) {
                continue;
            }
            synchronized (dismissed) {
                if (dismissed.contains(p)) {
                    continue;
                }
            }
            RcItem it = make(c, p, -1);
            if (it != null) {
                out.add(it);
            }
        }
        return out;
    }

    static String su(String cmd) {
        try {
            Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", cmd});
            InputStream is = p.getInputStream();
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) > 0) {
                bo.write(buf, 0, n);
            }
            p.waitFor();
            return bo.toString("UTF-8");
        } catch (Throwable t) {
            return null;
        }
    }

    static byte[] suBytes(String cmd) {
        try {
            Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", cmd});
            InputStream is = p.getInputStream();
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = is.read(buf)) > 0) {
                bo.write(buf, 0, n);
            }
            p.waitFor();
            return bo.toByteArray();
        } catch (Throwable t) {
            return null;
        }
    }

    /** Real recent task list through root (dumpsys). Returns null when root is unavailable. */
    static String lastDump = "";

    static ArrayList<String[]> parseTasks(String out) {
        ArrayList<String[]> r = new ArrayList<String[]>();
        if (out == null) {
            return r;
        }
        Pattern tp = Pattern.compile("Task\\{[^ }]+ #(\\d+)([^}]*)\\}");
        Matcher m = tp.matcher(out);
        Pattern ap = Pattern.compile("A=\\d+:([\\w.]+)");
        Pattern ip = Pattern.compile("[ =]\\{?([a-z][\\w]*(?:\\.[\\w]+)+)/");
        Pattern ty = Pattern.compile("type=(\\w+)");
        while (m.find()) {
            String rest = m.group(2);
            Matcher t = ty.matcher(rest);
            if (t.find() && !"standard".equals(t.group(1))) {
                continue;
            }
            String pkg = null;
            Matcher x = ap.matcher(rest);
            if (x.find()) {
                pkg = x.group(1);
            } else {
                x = ip.matcher(rest);
                if (x.find()) {
                    pkg = x.group(1);
                }
            }
            if (pkg != null) {
                r.add(new String[] {m.group(1), pkg});
            }
        }
        return r;
    }

    static List<RcItem> fromRoot(Context c) {
        String out = su("dumpsys activity recents");
        ArrayList<String[]> tasks = parseTasks(out);
        if (tasks.isEmpty()) {
            String o2 = su("dumpsys activity activities");
            tasks = parseTasks(o2);
            if (tasks.isEmpty()) {
                String o = (out == null || out.length() == 0) ? o2 : out;
                lastDump = o == null ? "null" : o.substring(0, Math.min(o.length(), 400)).replace('\n', '|');
            }
        }
        HashSet<String> skip = skip(c);
        HashSet<String> seen = new HashSet<String>();
        ArrayList<RcItem> res = new ArrayList<RcItem>();
        for (String[] t : tasks) {
            if (res.size() >= MAX) {
                break;
            }
            String pkg = t[1];
            if (skip.contains(pkg) || !seen.add(pkg)) {
                continue;
            }
            synchronized (dismissed) {
                if (dismissed.contains(pkg)) {
                    continue;
                }
            }
            RcItem it = make(c, pkg, Integer.parseInt(t[0]));
            if (it != null) {
                res.add(it);
            }
        }
        return res;
    }

    /** Recently used apps from Usage Access (needs the permission granted). */
    static List<String> usage(Context c) {
        ArrayList<String> out = new ArrayList<String>();
        try {
            android.app.usage.UsageStatsManager um =
                    (android.app.usage.UsageStatsManager) c.getSystemService("usagestats");
            long now = System.currentTimeMillis();
            android.app.usage.UsageEvents ev = um.queryEvents(now - 3L * 24 * 3600 * 1000, now);
            HashMap<String, Long> last = new HashMap<String, Long>();
            android.app.usage.UsageEvents.Event e = new android.app.usage.UsageEvents.Event();
            while (ev.hasNextEvent()) {
                ev.getNextEvent(e);
                if (e.getEventType() == 1 || e.getEventType() == 2) {
                    last.put(e.getPackageName(), e.getTimeStamp());
                }
            }
            ArrayList<String> keys = new ArrayList<String>(last.keySet());
            final HashMap<String, Long> lf = last;
            java.util.Collections.sort(keys, new java.util.Comparator<String>() {
                @Override
                public int compare(String x, String y) {
                    return lf.get(y).compareTo(lf.get(x));
                }
            });
            out.addAll(keys);
        } catch (Throwable t) {
            // no permission
        }
        return out;
    }

    static List<RcItem> merged(Context c) {
        ArrayList<String> names = new ArrayList<String>(mru(c));
        for (String p : usage(c)) {
            if (!names.contains(p)) {
                names.add(p);
            }
        }
        HashSet<String> skip = skip(c);
        ArrayList<RcItem> out = new ArrayList<RcItem>();
        PackageManager pm = c.getPackageManager();
        for (String p : names) {
            if (out.size() >= MAX || skip.contains(p) || pm.getLaunchIntentForPackage(p) == null) {
                continue;
            }
            synchronized (dismissed) {
                if (dismissed.contains(p)) {
                    continue;
                }
            }
            RcItem it = make(c, p, -1);
            if (it != null) {
                out.add(it);
            }
        }
        return out;
    }

    static String snapDir = null;
    static String snapNames = "";

    static void scanSnaps() {
        snapDir = null;
        snapNames = "";
        String[] dirs = {"/data/system_ce/0/snapshots", "/data/system/users/0/snapshots", "/data/system_ce/0/recent_images", "/data/system/recent_images"};
        for (String d : dirs) {
            String o = su("ls " + d + " 2>/dev/null");
            if (o != null && o.trim().length() > 0) {
                snapDir = d;
                snapNames = o;
                return;
            }
        }
    }

    static Bitmap loadThumb(RcItem it) {
        if (it.taskId < 0 || snapDir == null) {
            return null;
        }
        String best = null;
        int bestScore = -1;
        for (String n : snapNames.split("\n")) {
            n = n.trim();
            if (!n.startsWith(it.taskId + "_") && !n.startsWith(it.taskId + ".")) {
                continue;
            }
            String l = n.toLowerCase();
            if (l.endsWith(".proto")) {
                continue;
            }
            int sc = l.contains("reduced") ? 1 : 2;
            if (sc > bestScore) {
                bestScore = sc;
                best = n;
            }
        }
        if (best == null) {
            return null;
        }
        byte[] b = suBytes("cat " + snapDir + "/" + best);
        if (b == null || b.length < 100) {
            return null;
        }
        return BitmapFactory.decodeByteArray(b, 0, b.length);
    }
}
