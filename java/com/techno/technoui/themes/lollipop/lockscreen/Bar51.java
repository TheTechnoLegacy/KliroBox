package com.techno.technoui.themes.lollipop.lockscreen;

import android.view.View;

/** Stand-in for the bits of PhoneStatusBar that PanelView/NotificationPanelView call. */
public class Bar51 {
    public interface Host {
        void userActivity();
        void onHintFinished();
        void onUnlockHintStarted();
    }
    private final Host mHost;
    private final float mDensity;
    private final View mWindow;
    public Bar51(Host h, View window, float density) { mHost = h; mWindow = window; mDensity = density; }
    public void userActivity() { mHost.userActivity(); }
    /** No secure method on this lock screen: isCurrentlyInsecure() is true, so the swipe is always checked for falsing. */
    public boolean isFalsingThresholdNeeded() { return true; }
    public boolean isScreenOnComingFromTouch() { return false; }
    public int getBarState() { return StatusBarState51.KEYGUARD; }
    public float getDisplayDensity() { return mDensity; }
    public void onHintFinished() { mHost.onHintFinished(); }
    public void onUnlockHintStarted() { mHost.onUnlockHintStarted(); }
    public void goToKeyguard() { }
    public int getMaxKeyguardNotifications() { return 0; }
    public View getStatusBarWindow() { return mWindow; }
    public int getStatusBarHeight() { return 0; }
}
