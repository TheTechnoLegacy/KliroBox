package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.KeyguardScreenCallback40;

/** KeyguardScreenCallback (2.3 - 4.1) as far as PatternUnlockScreen uses it. */
public interface PatternScreenCallback extends KeyguardScreenCallback40 {
    boolean doesFallbackUnlockScreenExist();
    void forgotPattern(boolean isForgotten);
    boolean isVerifyUnlockOnly();
    void keyguardDone(boolean authenticated);
    void reportFailedUnlockAttempt();
    void reportSuccessfulUnlockAttempt();
}
