package com.techno.technoui.themes.keylimepie.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

/** Only the callback interface of android-4.2.2_r1 KeyguardViewMediator44: LockScreen implements it for the host view. */
public final class KeyguardViewMediator44 {
    static final boolean DEBUG = false;

    private KeyguardViewMediator44() {
    }

    public interface ViewMediatorCallback {
        void wakeUp();

        void userActivity();

        void userActivity(long millis);

        void keyguardDone(boolean authenticated);

        void keyguardDoneDrawing();

        void setNeedsInput(boolean needsInput);

        void onUserActivityTimeoutChanged();

        void keyguardDonePending();
    }
}
