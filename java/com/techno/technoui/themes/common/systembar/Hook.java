package com.techno.technoui.themes.common.systembar;

import android.content.Context;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;

import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import de.robv.android.xposed.callbacks.XC_LoadPackage;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;

/** Hides the real System UI status bar / nav bar contents while the setting is on. */
public class Hook implements IXposedHookLoadPackage {
    static final String KEY = "technoui_hide";
    static volatile boolean on;
    static boolean observing;
    static final HashMap<Class<?>, Boolean> cache = new HashMap<Class<?>, Boolean>();
    static final ArrayList<WeakReference<View>> views = new ArrayList<WeakReference<View>>();

    static boolean target(Object o) {
        Class<?> c = o.getClass();
        synchronized (cache) {
            Boolean b = cache.get(c);
            if (b != null) {
                return b;
            }
            boolean r = false;
            for (Class<?> k = c; k != null && k != View.class; k = k.getSuperclass()) {
                String n = k.getName();
                if (n.endsWith("PhoneStatusBarView") || n.endsWith("NavigationBarView")
                        || n.endsWith("NavigationBarFrame") || n.endsWith("KeyguardStatusBarView")) {
                    r = true;
                    break;
                }
            }
            cache.put(c, r);
            return r;
        }
    }

    static void refresh(Context c) {
        try {
            on = Settings.Global.getInt(c.getContentResolver(), KEY, 0) == 1;
        } catch (Throwable t) {
            // keep
        }
    }

    static void observe(final Context c) {
        if (observing) {
            return;
        }
        observing = true;
        refresh(c);
        try {
            c.getContentResolver().registerContentObserver(Settings.Global.getUriFor(KEY), false,
                    new ContentObserver(new Handler(Looper.getMainLooper())) {
                        @Override
                        public void onChange(boolean self, Uri u) {
                            refresh(c);
                            synchronized (views) {
                                for (WeakReference<View> w : views) {
                                    View v = w.get();
                                    if (v != null) {
                                        v.setAlpha(on ? 0f : 1f);
                                        v.setVisibility(on ? v.getVisibility()
                                                : (v.getVisibility() == View.INVISIBLE ? View.VISIBLE : v.getVisibility()));
                                    }
                                }
                            }
                        }
                    });
        } catch (Throwable t) {
            observing = false;
        }
    }

    @Override
    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam p) throws Throwable {
        if (!"com.android.systemui".equals(p.packageName)) {
            return;
        }
        XposedHelpers.findAndHookMethod(View.class, "setAlpha", float.class, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
                if (on && target(param.thisObject)) {
                    param.args[0] = 0f;
                }
            }
        });
        XposedHelpers.findAndHookMethod(View.class, "setVisibility", int.class, new XC_MethodHook() {
            @Override
            protected void beforeHookedMethod(MethodHookParam param) throws Throwable {
                if (on && ((Integer) param.args[0]) == View.VISIBLE && target(param.thisObject)) {
                    param.args[0] = View.INVISIBLE;
                }
            }
        });
        XposedHelpers.findAndHookMethod(View.class, "onAttachedToWindow", new XC_MethodHook() {
            @Override
            protected void afterHookedMethod(MethodHookParam param) throws Throwable {
                if (!target(param.thisObject)) {
                    return;
                }
                View v = (View) param.thisObject;
                synchronized (views) {
                    views.add(new WeakReference<View>(v));
                }
                observe(v.getContext().getApplicationContext() != null
                        ? v.getContext().getApplicationContext() : v.getContext());
                if (on) {
                    v.setAlpha(0f);
                    v.setVisibility(v.getVisibility());
                }
            }
        });
        XposedBridge.log("TechnoUI: System UI hook installed");
    }
}
