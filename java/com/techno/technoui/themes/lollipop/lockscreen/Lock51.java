package com.techno.technoui.themes.lollipop.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;

/**
 * Android 5.1 lock screen. In 5.1 the lock screen is SystemUI's NotificationPanelView in its keyguard
 * state, so this inflates (a trimmed copy of) status_bar_expanded and drives the real
 * NotificationPanelView51 / PanelView51 / KeyguardAffordanceHelper51 / KeyguardClockPositionAlgorithm51
 * classes. ScrimController's "scrim behind" rule is reproduced with one black view.
 */
public final class Lock51 extends FrameLayout implements Bar51.Host,
        KeyguardBottomAreaView51.ActivityStarter51 {
    private static final float SCRIM_BEHIND_ALPHA_KEYGUARD = 0.55f;
    private static final float SCRIM_BEHIND_ALPHA_UNLOCKING = 0.2f;

    final LockScreen ls;
    private final View scrim;
    private final NotificationPanelView51 panel;
    private final KeyguardIndicationController51 indication;
    private boolean done;
    private boolean expanded;

    public Lock51(Context c, LockScreen l) {
        super(c);
        ls = l;
        K51.init(c);
        scrim = new View(c);
        scrim.setBackgroundColor(0xff000000);
        scrim.setAlpha(SCRIM_BEHIND_ALPHA_KEYGUARD);
        addView(scrim, new FrameLayout.LayoutParams(-1, -1));
        panel = (NotificationPanelView51) LayoutInflater.from(c).inflate(
                K51.layout("notification_panel"), this, false);
        addView(panel, new FrameLayout.LayoutParams(-1, -1));
        panel.setStatusBar(new Bar51(this, this, c.getResources().getDisplayMetrics().density));
        panel.setBar(bar);
        KeyguardBottomAreaView51 bottom =
                (KeyguardBottomAreaView51) panel.findViewById(K51.id("keyguard_bottom_area"));
        bottom.setActivityStarter(this);
        indication = new KeyguardIndicationController51(c,
                (KeyguardIndicationTextView51) bottom.getIndicationView());
        bottom.setKeyguardIndicationController(indication);
        indication.setVisible(true);
        getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
            public void onGlobalLayout() {
                if (!expanded && panel.getHeight() > 0) {
                    expanded = true;
                    // the keyguard starts fully expanded (PhoneStatusBar.showKeyguard -> instantExpand)
                    panel.setExpandedFraction(1f);
                }
            }
        });
    }

    private final PanelBar51 bar = new PanelBar51() {
        public void onExpandingFinished() {
            if (panel.isFullyCollapsed()) {
                unlock();
            }
        }
        public void onTrackingStarted(PanelView51 p) { }
        public void onTrackingStopped(PanelView51 p, boolean expand) { }
        public void onClosingFinished() { }
        public void startOpeningPanel(PanelView51 p) { }
        public void panelExpansionChanged(PanelView51 p, float frac, boolean isExpanded) {
            // ScrimController.updateScrimKeyguard for an insecure keyguard
            float a = frac * (SCRIM_BEHIND_ALPHA_KEYGUARD - SCRIM_BEHIND_ALPHA_UNLOCKING)
                    + SCRIM_BEHIND_ALPHA_UNLOCKING;
            scrim.setAlpha(a);
        }
    };

    private void unlock() {
        if (done) {
            return;
        }
        done = true;
        ls.hideAnimated();
    }

    // ---- Bar51.Host
    public void userActivity() { }
    public void onHintFinished() { }
    public void onUnlockHintStarted() {
        indication.showTransientIndication(K51.str("keyguard_unlock"));
        indication.hideTransientIndicationDelayed(1200);
    }

    // ---- KeyguardBottomAreaView51.ActivityStarter51
    public void startActivity(Intent intent, boolean dismissShade) {
        if (done) {
            return;
        }
        if ("android.media.action.STILL_IMAGE_CAMERA".equals(intent.getAction())) {
            ls.launchCamera();
        } else {
            ls.launch(intent);
        }
        postDelayed(new Runnable() { public void run() { unlock(); } }, 150);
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
    }

    @Override
    protected void onDetachedFromWindow() {
        getViewTreeObserver().removeOnGlobalLayoutListener(insetFix);
        super.onDetachedFromWindow();
        indication.destroy();
    }

    public void rearm() {
        done = false;
        panel.expand();
    }

    /** back / home while locked: put the keyguard back to fully expanded */
    void reset() {
        panel.resetViews();
    }
}
