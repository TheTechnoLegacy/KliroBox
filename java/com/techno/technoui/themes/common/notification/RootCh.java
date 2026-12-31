package com.techno.technoui.themes.common.notification;

import android.os.IBinder;

import java.lang.reflect.Method;

/** Runs as root (app_process): reads / changes a notification channel through the system service. */
public final class RootCh {
    static Object nm;

    static Object call(String name, Object... args) throws Throwable {
        for (Method m : nm.getClass().getMethods()) {
            if (!m.getName().equals(name) || m.getParameterTypes().length != args.length) {
                continue;
            }
            return m.invoke(nm, args);
        }
        throw new NoSuchMethodException(name);
    }

    static Object channel(String pkg, int uid, String id) throws Throwable {
        for (Method m : nm.getClass().getMethods()) {
            if (!m.getName().equals("getNotificationChannelForPackage")) {
                continue;
            }
            Class<?>[] t = m.getParameterTypes();
            Object[] a = new Object[t.length];
            a[0] = pkg;
            a[1] = uid;
            a[2] = id;
            for (int i = 3; i < t.length; i++) {
                a[i] = t[i] == boolean.class ? (Object) Boolean.FALSE : null;
            }
            return m.invoke(nm, a);
        }
        throw new NoSuchMethodException("getNotificationChannelForPackage");
    }

    public static void main(String[] a) {
        try {
            Class<?> sm = Class.forName("android.os.ServiceManager");
            IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "notification");
            Class<?> stub = Class.forName("android.app.INotificationManager$Stub");
            nm = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
            String op = a[0];
            String pkg = a[1];
            int uid = Integer.parseInt(a[2]);
            String id = a[3];
            Object ch = channel(pkg, uid, id);
            if (ch == null) {
                System.out.println("ERR no channel " + id);
                return;
            }
            Class<?> cc = ch.getClass();
            if ("get".equals(op)) {
                Object name = cc.getMethod("getName").invoke(ch);
                Object group = cc.getMethod("getGroup").invoke(ch);
                Object imp = cc.getMethod("getImportance").invoke(ch);
                String gname = "";
                if (group != null) {
                    try {
                        Object g = call("getNotificationChannelGroupForPackage", group, pkg, uid);
                        if (g != null) {
                            gname = String.valueOf(g.getClass().getMethod("getName").invoke(g));
                        }
                    } catch (Throwable t) {
                        // no group name
                    }
                }
                System.out.println("OK\u0001" + name + "\u0001" + (group == null ? "" : group) + "\u0001" + imp
                        + "\u0001" + gname);
            } else {
                cc.getMethod("setImportance", int.class).invoke(ch, Integer.parseInt(a[4]));
                call("updateNotificationChannelForPackage", pkg, uid, ch);
                System.out.println("OK");
            }
        } catch (Throwable t) {
            Throwable c = t.getCause() != null ? t.getCause() : t;
            System.out.println("ERR " + c);
        }
    }
}
