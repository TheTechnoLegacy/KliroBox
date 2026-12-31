package com.techno.technoui.themes.common.lockscreen;

/** KeyguardScreen (2.3 - 4.1): a screen the keyguard view shows (PatternUnlockScreen, ...). */
public interface KeyguardScreenP {
    boolean needsInput();
    void onPause();
    void onResume();
    void cleanUp();
}
