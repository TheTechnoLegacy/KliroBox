package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.cupcake.lockscreen.Lock1x;
import com.techno.technoui.themes.eclair.lockscreen.Lock20;
import com.techno.technoui.themes.eclair.lockscreen.Lock22;
import com.techno.technoui.themes.honeycomb.lockscreen.Lock32;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.Lock40;
import com.techno.technoui.themes.icsmr.lockscreen.Lock41;
import com.techno.technoui.themes.jellybean.lockscreen.CameraWidgetFrame;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardUpdateMonitor;
import com.techno.technoui.themes.jellybean.lockscreen.Lock42;
import com.techno.technoui.themes.keylimepie.lockscreen.KeyguardUpdateMonitor44;
import com.techno.technoui.themes.keylimepie.lockscreen.Lock44;
import com.techno.technoui.themes.lollipop.lockscreen.Lock51;

import android.app.Activity;
import android.os.Bundle;
import android.view.WindowManager;

/** Hosts the lock screen view in an activity with Theme.Holo.Wallpaper.NoTitleBar (same method as the Recents screen). */
public class LockActivity extends Activity {
    LockScreen ls;
    boolean closing;
    boolean recreating;
    /** the lock screen view this activity shows, and whether it is one of the 1.x - 4.1 slide views */
    private android.view.View content;
    private boolean slideStyle;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        ls = LockScreen.inst;
        if (ls == null) {
            // the process was restarted (e.g. after "Close app"): still show a saved hang/crash trace if there is one
            String saved = takeCrash();
            if (saved != null) {
                showTrace("The lock screen froze or crashed last time. Tap this screen to close it.\n\n" + saved);
                return;
            }
            finish();
            return;
        }
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED);
        installCrashLog();
        String old = takeCrash();
        if (old != null) {
            showTrace("The lock screen crashed last time. Tap this screen to close it.\n\n" + old);
            return;
        }
        startHangWatch();
        build();
    }

    /**
     * singleInstance: LockScreen.show() can reach an instance that is still alive (stopped by screen off or Home), which
     * gets no onCreate. It is rebuilt like a new one; otherwise LockScreen has no activity to close and unlocking does nothing.
     */
    @Override
    protected void onNewIntent(android.content.Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        ls = LockScreen.inst;
        closing = false;
        if (ls == null) {
            finish();
            return;
        }
        build();
    }

    /** gives LockScreen this activity and its view back (onStop takes them away) */
    private void adopt() {
        if (ls == null || ls != LockScreen.inst || content == null || closing || isFinishing()) {
            return;
        }
        ls.act = this;
        ls.root = slideStyle ? null : content;
        ls.slide = slideStyle ? content : null;
        ls.attached = true;
        // an earlier unlock that did not close the screen must not swallow the next one
        if (content instanceof Lock42) {
            ((Lock42) content).rearm();
        } else if (content instanceof Lock44) {
            ((Lock44) content).rearm();
        } else if (content instanceof Lock51) {
            ((Lock51) content).rearm();
        }
    }

    @Override
    public boolean dispatchTouchEvent(android.view.MotionEvent ev) {
        if (ev.getActionMasked() == android.view.MotionEvent.ACTION_DOWN) {
            adopt();
        }
        return super.dispatchTouchEvent(ev);
    }

    @Override
    protected void onResume() {
        super.onResume();
        adopt();
    }

    private void build() {
        content = null;
        String style = LockStyle.of(ls.prefs());
        if ("android_1x".equals(style) || "android_20".equals(style) || "android_22".equals(style) || "android_23".equals(style) || "android_32".equals(style) || "android_40".equals(style) || "android_41".equals(style)) {
            try {
                android.view.View v = "android_41".equals(style) ? new Lock41(this, ls) : "android_40".equals(style) ? new Lock40(this, ls) : "android_32".equals(style) ? new Lock32(this, ls) : "android_22".equals(style) || "android_23".equals(style) ? new Lock22(this, ls, "android_23".equals(style)) : "android_20".equals(style) ? new Lock20(this, ls) : new Lock1x(this, ls);
                setContentView(v);
                content = v;
                slideStyle = true;
                ls.root = null;
                ls.slide = v;
                ls.act = this;
                ls.attached = true;
                ls.gate = null;
                ls.gateDirect = false;
                if (("android_40".equals(style) || "android_41".equals(style)) && ls.patternPending()) {
                    // LockPatternKeyguardView.getInitialMode(): a secure device starts on the unlock screen
                    ls.gateDirect = true;
                    ls.showGate(null);
                }
                return;
            } catch (Throwable t) {
                showTrace("The lock screen failed to start. Tap this screen to close it.\n\n" + android.util.Log.getStackTraceString(t));
                return;
            }
        }
        android.widget.FrameLayout r;
        if ("android_44".equals(style)) {
            // KeyguardViewManager.show(): config_enableLockScreenTranslucentDecor -> translucent status and navigation bars
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS | WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION);
        }
        try {
            if ("android_51".equals(style)) {
                getWindow().addFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS | WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION);
                r = new Lock51(this, ls);
            } else {
                r = "android_44".equals(style) ? new Lock44(this, ls) : new Lock42(this, ls);
            }
        } catch (Throwable t) {
            showTrace("The lock screen failed to start. Tap this screen to close it.\n\n" + android.util.Log.getStackTraceString(t));
            return;
        }
        setContentView(r);
        content = r;
        slideStyle = false;
        ls.slide = null;
        ls.root = r;
        ls.act = this;
        ls.attached = true;
        if (r instanceof Lock51) {
            // no widgets on the 5.1 lock screen
        } else if (r instanceof Lock44) {
            ((Lock44) r).focusWidgetFromPrefs();
        } else {
            ((Lock42) r).focusWidgetFromPrefs();
        }
        if (ls.testMode) {
            r.setAlpha(0f);
            r.animate().alpha(1f).setDuration(220).setInterpolator(new android.view.animation.AccelerateInterpolator(1.5f));
        }
    }

    /** keep the stack trace of a crash so it can be shown (and reported) on the next start */
    void installCrashLog() {
        final java.lang.Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        final java.io.File f = new java.io.File(getFilesDir(), "lock_crash.txt");
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override
            public void uncaughtException(Thread th, Throwable t) {
                try {
                    java.io.FileWriter w = new java.io.FileWriter(f);
                    w.write(android.util.Log.getStackTraceString(t));
                    w.close();
                } catch (Throwable e) {
                    // ignore
                }
                if (prev != null) {
                    prev.uncaughtException(th, t);
                }
            }
        });
    }

    /** if the UI thread does not run a posted message within 2.5 s, its stack is saved like a crash (shown on the next start) */
    void startHangWatch() {
        final java.io.File f = new java.io.File(getFilesDir(), "lock_crash.txt");
        final long[] last = new long[] { android.os.SystemClock.uptimeMillis() };
        final boolean[] wrote = new boolean[1];
        final android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
        final Runnable beat = new Runnable() {
            @Override
            public void run() {
                last[0] = android.os.SystemClock.uptimeMillis();
                if (wrote[0]) { // it recovered
                    wrote[0] = false;
                    f.delete();
                }
            }
        };
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    for (int n = 0; n < 60; n++) { // watch the first 30 s of the lock screen
                        h.post(beat);
                        Thread.sleep(500);
                        long stuck = android.os.SystemClock.uptimeMillis() - last[0];
                        if (stuck > 2500) {
                            StringBuilder sb = new StringBuilder("UI thread busy for " + stuck + " ms. Main thread stack:\n");
                            for (StackTraceElement e : android.os.Looper.getMainLooper().getThread().getStackTrace()) {
                                sb.append("  at ").append(e).append('\n');
                            }
                            java.io.FileWriter w = new java.io.FileWriter(f);
                            w.write(sb.toString());
                            w.close();
                            wrote[0] = true;
                        }
                    }
                } catch (Throwable e) {
                    // ignore
                }
            }
        });
        t.setDaemon(true);
        t.start();
    }

    String takeCrash() {
        java.io.File f = new java.io.File(getFilesDir(), "lock_crash.txt");
        if (!f.exists()) {
            return null;
        }
        try {
            java.io.BufferedReader r = new java.io.BufferedReader(new java.io.FileReader(f));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            r.close();
            f.delete();
            return sb.toString();
        } catch (Throwable t) {
            f.delete();
            return null;
        }
    }

    void showTrace(String text) {
        android.widget.ScrollView sv = new android.widget.ScrollView(this);
        android.widget.TextView tv = new android.widget.TextView(this);
        tv.setText(text.length() > 3500 ? text.substring(0, 3500) + "\n...(truncated)" : text);
        tv.setTextSize(10);
        tv.setTextColor(0xffffffff);
        tv.setPadding(16, 48, 16, 16);
        sv.setBackgroundColor(0xff000000);
        sv.addView(tv);
        sv.setOnClickListener(new android.view.View.OnClickListener() {
            @Override
            public void onClick(android.view.View v) {
                if (ls != null) {
                    ls.attached = false;
                    ls.testMode = false;
                    ls.held = false;
                }
                finish();
            }
        });
        setContentView(sv);
    }

    @Override
    public void recreate() {
        recreating = true;
        super.recreate();
    }

    void close() {
        closing = true;
        if (!isFinishing()) {
            finish();
            overridePendingTransition(0, 0);
        }
    }

    @Override
    public boolean onKeyDown(int keyCode, android.view.KeyEvent ev) {
        if (keyCode == android.view.KeyEvent.KEYCODE_MENU && ls != null && ls.root == null && ls.attached) {
            ls.hide(); // Android 1.x lock screen: Press Menu to unlock
            return true;
        }
        return super.onKeyDown(keyCode, ev);
    }

    @Override
    public void onBackPressed() {
        if (ls != null && ((ls.root instanceof Lock42 && ((Lock42) ls.root).closePicker()) || (ls.root instanceof Lock44 && ((Lock44) ls.root).closePicker()))) {
            return;
        }
        if (ls != null && ls.testMode) {
            ls.hide();
        }
        if (ls != null && ls.gate != null) {
            ls.cancelGate();
            return;
        }
        // the real keyguard ignores Back
    }

    @Override
    protected void onStop() {
        super.onStop();
        final LockScreen l = ls;
        if (recreating) {
            return;
        }
        if (l != null && !closing && !isFinishing() && l.root instanceof Lock42) {
            // the camera/other activity is in front: KeyguardUpdateMonitor reports the keyguard as hidden
            // (CameraWidgetFrame.onKeyguardVisibilityChanged -> onCameraLaunched)
            KeyguardUpdateMonitor.getInstance(this).sendKeyguardVisibilityChanged(false);
        }
        if (l != null && !closing && !isFinishing() && l.root instanceof Lock44) {
            KeyguardUpdateMonitor44.getInstance(this).sendKeyguardVisibilityChanged(false);
        }
        if (l != null && !closing && !isFinishing() && !l.testMode && l.attached && l.act == this) {
            // left with Home / Recents while locked: bring it back
            l.act = null;
            l.root = null;
            l.attached = false;
            l.h.postDelayed(new Runnable() {
                @Override
                public void run() {
                    boolean home = android.os.SystemClock.uptimeMillis() - l.leftAt < 1000;
                    if (l.enabled() && (l.shouldLock() || (home && l.held))) {
                        l.comeBack();
                    }
                }
            }, 150);
        }
    }

    @Override
    protected void onStart() {
        super.onStart();
        adopt();
        if (ls != null && ls.root instanceof Lock42) {
            KeyguardUpdateMonitor.getInstance(this).sendKeyguardVisibilityChanged(true);
        }
        if (ls != null && ls.root instanceof Lock44) {
            KeyguardUpdateMonitor44.getInstance(this).sendKeyguardVisibilityChanged(true);
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (recreating) {
            return;
        }
        if (ls != null && ls.act == this) {
            ls.act = null;
            ls.root = null;
            ls.attached = false;
        }
    }
}
