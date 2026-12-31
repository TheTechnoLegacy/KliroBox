package com.techno.technoui.themes.jellybean.lockscreen;
import com.techno.technoui.themes.common.glowpad.GlowPadView;
import com.techno.technoui.themes.common.lockscreen.K;
import com.techno.technoui.themes.common.lockscreen.LockScreen;
import com.techno.technoui.themes.common.lockscreen.PatternStore;

import android.app.Activity;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;

/**
 * Android 4.2 - 4.3 lock screen. Like KeyguardViewManager.maybeCreateKeyguardLocked() this inflates keyguard_host_view
 * (android-4.2.2_r1) into a frame and drives it: the real KeyguardHostView / SlidingChallengeLayout /
 * KeyguardWidgetPager / KeyguardStatusView / KeyguardSelectorView / GlowPadView classes do all the work.
 */
public final class Lock42 extends FrameLayout implements KeyguardViewMediator.ViewMediatorCallback, KeyguardHostView.PickerHost {
    final LockScreen ls;
    final KeyguardHostView host;
    WidgetPicker42 picker42;
    private boolean done;

    public Lock42(Context c, LockScreen l) {
        super(c);
        ls = l;
        K.init(c);
        KeyguardUpdateMonitor.getInstance(c); // starts listening to time/battery/sim broadcasts
        LayoutInflater inf = LayoutInflater.from(c);
        host = (KeyguardHostView) inf.inflate(K.layout("keyguard_host_view"), this, false);
        host.setViewMediatorCallback(this);
        host.mPickerHost = this;
        addView(host, new FrameLayout.LayoutParams(-1, -1));
        host.show();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            host.onScreenTurnedOn();
        } catch (Throwable t) {
            dump("onScreenTurnedOn threw:\n" + android.util.Log.getStackTraceString(t));
            return;
        }
        postDelayed(new Runnable() {
            public void run() {
                View clock = findViewById(K.id("clock_view"));
                View pad = findViewById(K.id("glow_pad_view"));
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
        super.onDetachedFromWindow();
        host.onScreenTurnedOff();
        host.cleanUp();
    }

    /** the widget the picker added is shown first (KeyguardHostView.goToWidget) */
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
            picker42 = new WidgetPicker42(getContext(), ls, this, host.appWidgetHost());
        }
        picker42.showPicker();
    }

    // ---- KeyguardViewMediator.ViewMediatorCallback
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
        // KeyguardViewMediator.handleKeyguardDone -> the lock_screen_exit animation, then the lock window goes away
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
