package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.gingerbread.lockscreen.PatternUnlockScreen23;
import com.techno.technoui.themes.honeycomb.lockscreen.PatternUnlockScreen32;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.KeyguardUpdateMonitor40;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.PatternUnlockScreen40;
import com.techno.technoui.themes.icsmr.lockscreen.PatternUnlockScreen41;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;

/** Hosts the real PatternUnlockScreen (2.3 / 3.2 / 4.0 / 4.1) the way the era's keyguard view did. */
public final class PatternHost extends FrameLayout {
    private static int totalFailed;

    private final PatternGate.Result result;
    private KeyguardScreenP screen;
    private KeyguardUpdateMonitor40 monitor;
    private boolean done;

    static boolean supports(String style) {
        return "android_1x".equals(style) || "android_20".equals(style) || "android_22".equals(style)
                || "android_23".equals(style) || "android_32".equals(style) || "android_40".equals(style)
                || "android_41".equals(style);
    }

    PatternHost(Context c, String style, PatternGate.Result r) {
        super(c);
        result = r;
        PatternScreenCallback cb = new PatternScreenCallback() {
            public void goToUnlockScreen() {
            }
            public void pokeWakelock() {
            }
            public void pokeWakelock(int millis) {
            }
            public void takeEmergencyCallAction() {
                try {
                    Intent i = new Intent(Intent.ACTION_DIAL, Uri.parse("tel:"));
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    getContext().startActivity(i);
                } catch (Throwable t) {
                }
            }
            public void recreateMe(Configuration config) {
            }
            public boolean doesFallbackUnlockScreenExist() {
                return false;
            }
            public void forgotPattern(boolean isForgotten) {
            }
            public boolean isVerifyUnlockOnly() {
                return false;
            }
            public void keyguardDone(final boolean authenticated) {
                // posted, as KeyguardViewManager does: closing right away runs cleanUp() (which drops the
                // screen's callback) while the pattern listener is still using it
                new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                    public void run() {
                        finish(authenticated);
                    }
                });
            }
            public void reportFailedUnlockAttempt() {
                totalFailed++;
            }
            public void reportSuccessfulUnlockAttempt() {
                totalFailed = 0;
            }
        };
        monitor = new KeyguardUpdateMonitor40(c);
        LockPatternUtilsOld u = new LockPatternUtilsOld(c);
        Configuration cfg = c.getResources().getConfiguration();
        View v;
        if ("android_32".equals(style)) {
            PatternUnlockScreen32 s = new PatternUnlockScreen32(c, cfg, u, monitor, cb, totalFailed);
            screen = s;
            v = s;
        } else if ("android_41".equals(style)) {
            PatternUnlockScreen41 s = new PatternUnlockScreen41(c, cfg, u, monitor, cb, totalFailed);
            screen = s;
            v = s;
        } else if ("android_40".equals(style)) {
            PatternUnlockScreen40 s = new PatternUnlockScreen40(c, cfg, u, monitor, cb, totalFailed);
            screen = s;
            v = s;
        } else {
            PatternUnlockScreen23 s = new PatternUnlockScreen23(c, cfg, u, monitor, cb, totalFailed);
            screen = s;
            v = s;
        }
        addView(v, new FrameLayout.LayoutParams(-1, -1));
    }

    private void finish(boolean ok) {
        if (done) {
            return;
        }
        done = true;
        if (ok) {
            result.onUnlocked();
        } else {
            result.onCancelled();
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        screen.onResume();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            screen.onPause();
            screen.cleanUp();
        } catch (Throwable t) {
        }
    }
}
