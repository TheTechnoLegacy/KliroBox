package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardActivityLauncher;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardHostView;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardPatternView;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardSelectorView;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardStatusView;
import com.techno.technoui.themes.jellybean.lockscreen.Lock42;
import com.techno.technoui.themes.keylimepie.lockscreen.Lock44;
import com.techno.technoui.themes.lollipop.lockscreen.Lock51;

import android.accessibilityservice.AccessibilityService;
import android.app.Activity;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.format.DateFormat;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/**
 * Android 4.2 - 4.3 lock screen (KeyguardHostView / KeyguardStatusView / KeyguardSelectorView),
 * shown as an accessibility overlay over the system lock screen.
 */
public final class LockScreen {
    static LockScreen inst;

    final AccessibilityService svc;
    final WindowManager wm;
    final Handler h = new Handler(Looper.getMainLooper());
    View root;
    boolean attached;
    boolean testMode;
    /** locked: Home and Recents must not get past the lock screen */
    boolean held;
    /** when the system's Home or Recents button was last pressed while locked */
    long leftAt;

    public static void start(AccessibilityService s) {
        stop();
        inst = new LockScreen(s);
        inst.register();
    }

    public static void stop() {
        if (inst != null) {
            inst.unregister();
            inst.hide();
            inst = null;
        }
    }

    /** "Test the lock screen" in settings. Returns false when the accessibility service is not running. */
    public static boolean test() {
        if (inst == null) {
            return false;
        }
        inst.testMode = true;
        inst.show();
        return true;
    }

    /** true while the lock screen (not its preview) is up: the nav bar's Home / Recents and the assist gesture do nothing */
    public static boolean holding() {
        LockScreen l = inst;
        return l != null && l.held && !l.testMode && l.enabled();
    }

    /** Home / Recents was pressed while locked: bring the lock screen back if something got in front of it */
    public static void stay() {
        if (holding()) {
            inst.left();
        }
    }

    private void left() {
        if (!held || testMode || !enabled()) {
            return;
        }
        LockActivity a = act;
        if (a != null) {
            if (a.hasWindowFocus()) {
                return; // still in front
            }
            attached = false;
        }
        comeBack();
    }

    /**
     * Android holds back an app's activity starts for 5 s after Home / Recents, unless it may draw over other apps.
     * Without that permission, a rooted phone ("Use root") starts the lock screen from the shell, which is not delayed.
     */
    void comeBack() {
        if (attached) {
            return;
        }
        if (!prefs().getBoolean("lock_screen_root", true) || (Build.VERSION.SDK_INT >= 23 && android.provider.Settings.canDrawOverlays(svc))) {
            show();
            return;
        }
        attached = true;
        held = true;
        unlocked = false;
        bypassGate = false;
        pendingLaunch = null;
        gate = null;
        new Thread(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                try {
                    // NEW_TASK | CLEAR_TOP | NO_HISTORY | EXCLUDE_FROM_RECENTS | NO_ANIMATION
                    ok = Runtime.getRuntime().exec(new String[] { "su", "-c", "am start -n " + svc.getPackageName() + "/"
                            + LockActivity.class.getName() + " -f 0x54810000" }).waitFor() == 0;
                } catch (Throwable t) {
                    // no root
                }
                if (!ok) {
                    h.post(new Runnable() {
                        @Override
                        public void run() {
                            if (held) {
                                attached = false;
                                show();
                            }
                        }
                    });
                }
            }
        }).start();
    }

    LockScreen(AccessibilityService s) {
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
    }

    final BroadcastReceiver rcv = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            String a = i.getAction();
            if (Intent.ACTION_SCREEN_ON.equals(a)) {
                if (enabled() && shouldLock()) {
                    testMode = false;
                    show();
                }
            } else if (Intent.ACTION_SCREEN_OFF.equals(a)) {
                if (!testMode) {
                    hide();
                }
            } else if (Intent.ACTION_USER_PRESENT.equals(a)) {
                if (patternPending() && !bypassGate) {
                    return; // the pattern has not been drawn yet
                }
                hideAnimated();
            } else if (Intent.ACTION_CLOSE_SYSTEM_DIALOGS.equals(a)) {
                // the system's own Home / Recents buttons and gestures report themselves here
                String why = i.getStringExtra("reason");
                if (held && !testMode && ("homekey".equals(why) || "recentapps".equals(why))) {
                    leftAt = android.os.SystemClock.uptimeMillis();
                    Runnable back = new Runnable() {
                        @Override
                        public void run() {
                            left();
                        }
                    };
                    h.postDelayed(back, 250);
                    h.postDelayed(back, 900);
                }
            }
        }
    };

    void register() {
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_SCREEN_OFF);
        f.addAction(Intent.ACTION_USER_PRESENT);
        f.addAction(Intent.ACTION_CLOSE_SYSTEM_DIALOGS);
        svc.registerReceiver(rcv, f);
    }

    void unregister() {
        try {
            svc.unregisterReceiver(rcv);
        } catch (Throwable t) {
            // ignore
        }
    }

    public SharedPreferences prefs() {
        return IcsSettings.prefs(svc);
    }

    /** real keyguard: window has FLAG_SHOW_WALLPAPER, the system draws the (live) wallpaper behind it */
    boolean sysWall() {
        return prefs().getBoolean("lock_screen_wallpaper", true); // wallpaper is shown by the activity theme (Theme.Holo.Wallpaper)
    }

    boolean enabled() {
        return prefs().getBoolean("use_lock_screen", false);
    }

    /** system keyguard is showing, or there is no secure lock at all ("None"/swipe: the system shows no keyguard we could follow) */
    boolean shouldLock() {
        if (locked()) {
            return true;
        }
        try {
            return !((KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE)).isKeyguardSecure();
        } catch (Throwable t) {
            return true;
        }
    }

    boolean locked() {
        try {
            KeyguardManager k = (KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE);
            return Build.VERSION.SDK_INT >= 22 ? k.isKeyguardLocked() : k.inKeyguardRestrictedInputMode();
        } catch (Throwable t) {
            return true;
        }
    }

    int sbHeight() {
        int id = svc.getResources().getIdentifier("status_bar_height", "dimen", "android");
        return id > 0 ? svc.getResources().getDimensionPixelSize(id) : (int) (25 * svc.getResources().getDisplayMetrics().density);
    }

    LockActivity act;
    public int focusWidget = -1;

    // ---- pattern unlock (all styles): the theme's own unlock gesture leads to the pattern screen first
    public boolean unlocked;
    boolean bypassGate;
    View gate;
    View slide; // the 1.x-4.1 slide screen (root stays null for these)
    Intent pendingLaunch;
    boolean gateDirect; // 4.0 / 4.1 with a pattern: it is the lock screen itself, Back does not leave it

    boolean gateNeeded() {
        return !unlocked && !bypassGate && PatternStore.active(svc) && !hasRealPattern();
    }

    /** 4.2 / 4.4 run the real KeyguardPatternView inside their keyguard host (the security mode of the host) */
    boolean hasRealPattern() {
        return root instanceof Lock42 || root instanceof Lock44;
    }

    /** a pattern is set and has not been solved in this lock session */
    boolean patternPending() {
        return !unlocked && PatternStore.active(svc);
    }

    /** older styles: the unlock gesture calls this instead of hide() */
    public void unlockHide() {
        if (gateNeeded()) {
            showGate(null);
        } else {
            hide();
        }
    }

    void showGate(Intent pending) {
        if (pending != null) {
            pendingLaunch = pending;
        }
        final LockActivity a = act;
        if (gate != null || a == null) {
            return;
        }
        final String gstyle = LockStyle.of(prefs());
        PatternGate.Result gres = new PatternGate.Result() {
            public void onUnlocked() {
                unlocked = true;
                removeGate();
                Intent p = pendingLaunch;
                pendingLaunch = null;
                if (p != null) {
                    launch(p);
                }
                hideAnimated();
            }
            public void onCancelled() {
                cancelGate();
            }
        };
        gate = PatternHost.supports(gstyle) ? new PatternHost(a, gstyle, gres) : new PatternGate(a, gstyle, gres);
        if (root != null) {
            root.setVisibility(View.INVISIBLE);
        }
        if (slide != null) {
            slide.setVisibility(View.INVISIBLE); // only the pattern screen shows
        }
        a.addContentView(gate, new FrameLayout.LayoutParams(-1, -1));
    }

    private void removeGate() {
        if (gate != null) {
            ViewGroup p = (ViewGroup) gate.getParent();
            if (p != null) {
                p.removeView(gate);
            }
            gate = null;
        }
        if (root != null) {
            root.setVisibility(View.VISIBLE);
        }
    }

    /** Back on the pattern screen: return to the lock screen (it is re-armed so the next unlock asks again) */
    void cancelGate() {
        if (gate == null || gateDirect) {
            return;
        }
        removeGate();
        pendingLaunch = null;
        if (slide != null) {
            slide.setVisibility(View.VISIBLE);
            // put the unlock ring back to rest
            if (slide instanceof com.techno.technoui.themes.icecreamsandwich.lockscreen.Lock40) {
                ((com.techno.technoui.themes.icecreamsandwich.lockscreen.Lock40) slide).onPause();
                ((com.techno.technoui.themes.icecreamsandwich.lockscreen.Lock40) slide).onResume();
            } else if (slide instanceof com.techno.technoui.themes.icsmr.lockscreen.Lock41) {
                ((com.techno.technoui.themes.icsmr.lockscreen.Lock41) slide).onPause();
                ((com.techno.technoui.themes.icsmr.lockscreen.Lock41) slide).onResume();
            }
        }
        if (root instanceof Lock42) {
            ((Lock42) root).rearm();
        } else if (root instanceof Lock44) {
            ((Lock44) root).rearm();
        } else if (root instanceof Lock51) {
            ((Lock51) root).rearm();
        }
    }

    /** Like Recents: an activity with Theme.Holo.Wallpaper (windowShowWallpaper) so the real (live) wallpaper shows behind it. */
    void show() {
        if (attached) {
            return;
        }
        try {
            Intent i = new Intent(svc, LockActivity.class);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_NO_ANIMATION | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS
                    | Intent.FLAG_ACTIVITY_NO_HISTORY | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            attached = true;
            held = true;
            unlocked = false;
            bypassGate = false;
            pendingLaunch = null;
            gate = null;
            svc.startActivity(i);
        } catch (Throwable t) {
            attached = false;
        }
    }

    /** lock_screen_exit (4.2.2): scale 1 -> 1.10 (accelerate_quint) + alpha 1 -> 0 (accelerate_quad), config_shortAnimTime 200ms */
    public void hideAnimated() {
        if (gateNeeded()) {
            showGate(null);
            return;
        }
        held = false;
        final LockActivity a = act;
        final View r = root;
        if (!attached || a == null || r == null) {
            hide();
            return;
        }
        attached = false;
        testMode = false;
        a.closing = true; // from here a touch or onResume must not take the screen back
        try {
            r.setPivotX(r.getWidth() / 2f);
            r.setPivotY(r.getHeight() / 2f);
            android.animation.ObjectAnimator sx = android.animation.ObjectAnimator.ofFloat(r, View.SCALE_X, 1f, 1.10f);
            android.animation.ObjectAnimator sy = android.animation.ObjectAnimator.ofFloat(r, View.SCALE_Y, 1f, 1.10f);
            android.animation.ObjectAnimator al = android.animation.ObjectAnimator.ofFloat(r, View.ALPHA, 1f, 0f);
            sx.setInterpolator(new android.view.animation.AccelerateInterpolator(2.5f));
            sy.setInterpolator(new android.view.animation.AccelerateInterpolator(2.5f));
            al.setInterpolator(new android.view.animation.AccelerateInterpolator(1.0f));
            android.animation.AnimatorSet as = new android.animation.AnimatorSet();
            as.playTogether(sx, sy, al);
            as.setDuration(200);
            as.addListener(new android.animation.AnimatorListenerAdapter() {
                boolean done;
                @Override
                public void onAnimationEnd(android.animation.Animator an) {
                    if (done) {
                        return;
                    }
                    done = true;
                    if (a.closing) { // not rebuilt by onNewIntent in the meantime
                        a.close();
                    }
                }
            });
            as.start();
            // animations do not run while the screen is off: close anyway
            h.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (a.closing) {
                        a.close();
                    }
                }
            }, 600);
        } catch (Throwable t) {
            a.close();
        }
    }

    void hide() {
        held = false;
        attached = false;
        testMode = false;
        LockActivity a = act;
        if (a != null) {
            a.close();
        }
    }

    /** KeyguardActivityLauncher.launchCamera: secure camera when the device is secure, otherwise the normal camera */
    public void launchCamera() {
        Intent i = new Intent("android.media.action.STILL_IMAGE_CAMERA");
        try {
            KeyguardManager k = (KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE);
            if (k.isKeyguardSecure()) {
                Intent sec = new Intent("android.media.action.STILL_IMAGE_CAMERA_SECURE");
                if (svc.getPackageManager().resolveActivity(sec, 0) != null) {
                    i = sec;
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        i.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        try {
            KeyguardManager k2 = (KeyguardManager) svc.getSystemService(Context.KEYGUARD_SERVICE);
            if (!k2.isKeyguardSecure() && IcsRoot.enabled(svc)) {
                RootShell.dismissKeyguard();
            }
        } catch (Throwable t) {
            // ignore
        }
        bypassGate = true; // the camera is the (secure) camera: it needs no pattern
        launch(i);
    }

    public void launch(Intent i) {
        if (gateNeeded()) {
            showGate(i);
            return;
        }
        try {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            // KeyguardActivityLauncher: ActivityOptions.makeCustomAnimation(context, 0, 0) (no default transition)
            android.os.Bundle anim = null;
            try {
                anim = android.app.ActivityOptions.makeCustomAnimation(svc, 0, 0).toBundle();
            } catch (Throwable t) {
                // ignore
            }
            svc.startActivity(i, anim);
        } catch (Throwable t) {
            // ignore
        }
    }

}
