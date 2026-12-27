package com.techno.technoui.themes.jellybean.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

/** Only the callback interface of android-4.2.2_r1 KeyguardViewMediator: LockScreen implements it for the host view. */
public final class KeyguardViewMediator {
    static final boolean DEBUG = false;

    private KeyguardViewMediator() {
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
