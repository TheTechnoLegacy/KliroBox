package com.techno.technoui.themes.icecreamsandwich.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

/** KeyguardScreenCallback, reduced to what LockScreen and KeyguardStatusViewManager call. */
public interface KeyguardScreenCallback40 {
    void goToUnlockScreen();

    void pokeWakelock();

    void pokeWakelock(int millis);

    void takeEmergencyCallAction();

    void recreateMe(android.content.res.Configuration config);
}
