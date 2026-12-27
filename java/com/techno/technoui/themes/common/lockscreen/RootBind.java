package com.techno.technoui.themes.common.lockscreen;

import android.content.ComponentName;
import android.os.Bundle;
import android.os.IBinder;
import java.lang.reflect.Method;

/**
 * Started with root as uid 1000 (system): app_process /system/bin com.techno.technoui.themes.common.lockscreen.RootBind id component
 * Binds an app widget id (allocated by our own AppWidgetHost) to a provider without the user-consent dialog, because uid 1000
 * holds BIND_APPWIDGET. Prints OK on success.
 */
public final class RootBind {
    public static void main(String[] a) {
        try {
            int id = Integer.parseInt(a[0]);
            ComponentName cn = ComponentName.unflattenFromString(a[1]);
            Class<?> sm = Class.forName("android.os.ServiceManager");
            IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "appwidget");
            Class<?> stub = Class.forName("com.android.internal.appwidget.IAppWidgetService$Stub");
            Object svc = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
            for (Method m : svc.getClass().getMethods()) {
                if (!m.getName().equals("bindAppWidgetId")) {
                    continue;
                }
                Class<?>[] pt = m.getParameterTypes();
                Object[] args = new Object[pt.length];
                int ints = 0;
                for (int i = 0; i < pt.length; i++) {
                    if (pt[i] == String.class) {
                        args[i] = "android";
                    } else if (pt[i] == int.class) {
                        args[i] = ints == 0 ? Integer.valueOf(id) : Integer.valueOf(0); // appWidgetId, then providerProfileId / userId
                        ints++;
                    } else if (pt[i] == ComponentName.class) {
                        args[i] = cn;
                    } else if (pt[i] == Bundle.class) {
                        args[i] = null;
                    } else {
                        args[i] = null;
                    }
                }
                Object r = m.invoke(svc, args);
                if (r == null || Boolean.TRUE.equals(r)) {
                    System.out.println("OK");
                    return;
                }
                System.out.println("DENIED");
                return;
            }
            System.out.println("NOAPI");
        } catch (Throwable t) {
            System.out.println("ERR " + t);
        }
    }
}
