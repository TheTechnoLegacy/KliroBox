package com.techno.technoui.themes.keylimepie.lockscreen;
import com.techno.technoui.themes.common.glowpad.GlowPadView;
import com.techno.technoui.themes.common.lockscreen.K;
import com.techno.technoui.themes.common.lockscreen.LockScreen;
import com.techno.technoui.themes.common.lockscreen.PatternStore;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardPatternView;

import android.app.Activity;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;

/**
 * Android 4.2 - 4.3 lock screen. Like KeyguardViewManager.maybeCreateKeyguardLocked() this inflates keyguard_host_view
 * (android-4.2.2_r1) into a frame and drives it: the real KeyguardHostView44 / SlidingChallengeLayout44 /
 * KeyguardWidgetPager44 / KeyguardStatusView44 / KeyguardSelectorView44 / GlowPadView classes do all the work.
 */
public final class Lock44 extends FrameLayout implements KeyguardViewMediator44.ViewMediatorCallback, KeyguardHostView44.PickerHost {
    final LockScreen ls;
    final KeyguardHostView44 host;
    WidgetPicker44 picker42;
    private boolean done;

    public Lock44(Context c, LockScreen l) {
        super(c);
        ls = l;
        K44.init(c);
        K.init(c);
        KeyguardUpdateMonitor44.getInstance(c); // starts listening to time/battery/sim broadcasts
        LayoutInflater inf = LayoutInflater.from(c);
        host = (KeyguardHostView44) inf.inflate(K44.layout("keyguard_host_view"), this, false);
        host.setViewMediatorCallback(this);
        host.mPickerHost = this;
        addView(host, new FrameLayout.LayoutParams(-1, -1));
        host.show();
    }

    /** TechnoUI draws its own opaque nav bar over the bottom of the screen; keep the keyguard (and the glow pad sitting at its bottom) above it. */
    private final android.view.ViewTreeObserver.OnGlobalLayoutListener insetFix = new android.view.ViewTreeObserver.OnGlobalLayoutListener() {
        public void onGlobalLayout() {
            try {
                android.content.res.Resources r = getResources();
                if (r.getConfiguration().orientation != android.content.res.Configuration.ORIENTATION_PORTRAIT) {
                    return;
                }
                int id = r.getIdentifier("navigation_bar_height", "dimen", "android");
                int nav = id != 0 ? r.getDimensionPixelSize(id) : 0;
                int[] loc = new int[2];
                getLocationOnScreen(loc);
                android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
                ((android.view.WindowManager) getContext().getSystemService(Context.WINDOW_SERVICE)).getDefaultDisplay().getRealMetrics(dm);
                int bottomGap = dm.heightPixels - (loc[1] + getHeight() + getPaddingBottom());
                int need = Math.max(0, nav - Math.max(0, bottomGap));
                if (need != getPaddingBottom()) {
                    setPadding(0, 0, 0, need);
                }
            } catch (Throwable t) {
                // ignore
            }
        }
    };

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        getViewTreeObserver().addOnGlobalLayoutListener(insetFix);
        try {
            host.onScreenTurnedOn();
        } catch (Throwable t) {
            dump("onScreenTurnedOn threw:\n" + android.util.Log.getStackTraceString(t));
            return;
        }
        postDelayed(new Runnable() {
            public void run() {
                View clock = findViewById(K44.id("clock_view"));
                View pad = findViewById(K44.id("glow_pad_view"));
                boolean bad = host.getWidth() == 0 || host.getHeight() == 0 || clock == null || clock.getHeight() == 0
                        || clock.getVisibility() != View.VISIBLE || (pad == null ? !PatternStore.active(getContext()) : pad.getHeight() == 0);
                if (bad) {
                    StringBuilder sb = new StringBuilder("Lock layout check failed (tap to close)\n");
                    tree(host, 0, sb);
                    dump(sb.toString());
                }
            }
        }, 900);
    }

    private static void tree(View v, int d, StringBuilder sb) {
        if (d > 9) {
            return;
        }
        for (int i = 0; i < d; i++) {
            sb.append(' ');
        }
        sb.append(v.getClass().getSimpleName()).append(' ').append(v.getWidth()).append('x').append(v.getHeight())
                .append(" vis=").append(v.getVisibility()).append(" a=").append(v.getAlpha())
                .append(" tx=").append((int) v.getTranslationX()).append(" ty=").append((int) v.getTranslationY()).append('\n');
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup g = (android.view.ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                tree(g.getChildAt(i), d + 1, sb);
            }
        }
    }

    private void dump(String text) {
        android.widget.TextView tv = new android.widget.TextView(getContext());
        tv.setText(text);
        tv.setTextSize(9);
        tv.setTextColor(0xffffffff);
        tv.setBackgroundColor(0xe0000000);
        tv.setPadding(16, 48, 16, 16);
        tv.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                ls.hideAnimated();
            }
        });
        addView(tv, new FrameLayout.LayoutParams(-1, -1));
    }

    @Override
    protected void onDetachedFromWindow() {
        getViewTreeObserver().removeOnGlobalLayoutListener(insetFix);
        super.onDetachedFromWindow();
        host.onScreenTurnedOff();
        host.cleanUp();
    }

    /** the widget the picker added is shown first (KeyguardHostView44.goToWidget) */
    public void focusWidgetFromPrefs() {
        if (ls.focusWidget > 0) {
            host.goToWidget(ls.focusWidget);
            ls.focusWidget = -1;
        }
    }

    public void rearm() {
        done = false;
    }

    public boolean closePicker() {
        if (picker42 != null && picker42.picker != null) {
            picker42.closePicker();
            return true;
        }
        return false;
    }

    @Override
    public void showWidgetPicker(int appWidgetId) {
        if (picker42 == null) {
            picker42 = new WidgetPicker44(getContext(), ls, this, host.appWidgetHost());
        }
        picker42.showPicker();
    }

    // ---- KeyguardViewMediator44.ViewMediatorCallback
    public void wakeUp() {
    }

    public void userActivity() {
    }

    public void userActivity(long millis) {
    }

    public void keyguardDone(boolean authenticated) {
        ls.unlocked = true; // the pattern (KeyguardPatternView) was drawn inside this host, or none is set
        if (done) {
            return;
        }
        done = true;
        // KeyguardViewMediator44.handleKeyguardDone -> the lock_screen_exit animation, then the lock window goes away
        ls.hideAnimated();
    }

    public void keyguardDonePending() {
        keyguardDone(true);
    }

    public void keyguardDoneDrawing() {
    }

    public void setNeedsInput(boolean needsInput) {
    }

    public void onUserActivityTimeoutChanged() {
    }
}
