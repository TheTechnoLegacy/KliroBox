/*
 * Copyright (C) 2007 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package com.techno.technoui.themes.icsmr.lockscreen;
import com.techno.technoui.themes.icsmr.glowpad.Gp41;
import com.techno.technoui.themes.common.glowpad.GlowPadView;
import com.techno.technoui.themes.common.lockscreen.LockScreen;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.IccCard40;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.KeyguardScreenCallback40;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.KeyguardUpdateMonitor40;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.LockPatternUtils40;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.media.AudioManager;
import android.provider.MediaStore;
import android.os.Vibrator;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

import java.io.File;

/**
 * Port of com.android.internal.policy.impl.LockScreen from android-4.1.2_r1 (the "slide to unlock"
 * lock screen with the GlowPadView), driven by the original keyguard_screen_tab_unlock layouts.
 * The SlidingTab and WaveView branches are not ported: those widgets are not used by the 4.1 phone layouts.
 */
public final class Lock41 extends LinearLayout {

    private static final int ON_RESUME_PING_DELAY = 500; // delay first ping until the screen is on
    private static final boolean DBG = false;
    private static final String TAG = "LockScreen";
    private static final String ENABLE_MENU_KEY_FILE = "/data/local/enable_menu_key";

    private final LockScreen ls;
    private LockPatternUtils40 mLockPatternUtils;
    private KeyguardUpdateMonitor40 mUpdateMonitor;
    private KeyguardScreenCallback40 mCallback;

    // current configuration state of keyboard and display
    private int mCreationOrientation;

    private boolean mSilentMode;
    private AudioManager mAudioManager;
    private boolean mEnableMenuKeyInLockScreen;

    private KeyguardStatusViewManager41 mStatusViewManager;
    private UnlockWidgetCommonMethods mUnlockWidgetMethods;
    private View mUnlockWidget;

    private interface UnlockWidgetCommonMethods {
        // Update resources based on whether the user can unlock with the camera or not
        public void updateResources();

        /** Returns the view associated with this {@link UnlockWidgetCommonMethods} */
        public View getView();

        /** Reset the view and prepare to take input. */
        public void reset(boolean animate);

        /** Animate the widget if it supports ping() */
        public void ping();

        public void setEnabled(int resourceId, boolean enabled);

        public int getTargetPosition(int resourceId);

        public void cleanUp();
    }

    private boolean mCameraDisabled;
    private boolean mSearchDisabled;
    private boolean mHasVibrator;
    private static final String ASSIST_ICON_METADATA_NAME = "com.android.systemui.action_assist_icon";

    public class GlowPadViewMethods implements Gp41.OnTriggerListener,
            UnlockWidgetCommonMethods {
        private final Gp41 mGlowPadView;

        GlowPadViewMethods(Gp41 glowPadView) {
            mGlowPadView = glowPadView;
        }

        public boolean isTargetPresent(int resId) {
            return mGlowPadView.getTargetPosition(resId) != -1;
        }

        public void updateResources() {
            int resId;
            if (mCameraDisabled && mEnableRingSilenceFallback) {
                // Fall back to showing ring/silence target
                resId = mSilentMode ? array("kg41_lockscreen_targets_when_silent")
                    : array("kg41_lockscreen_targets_when_soundon");
            } else {
                resId = array("kg41_lockscreen_targets_with_camera");
            }
            if (mGlowPadView.getTargetResourceId() != resId) {
                mGlowPadView.setTargetResources(resId);
            }

            if (!mSearchDisabled) {
                Intent intent = assistIntent();
                if (intent != null) {
                    ComponentName component = intent.getComponent();
                    boolean replaced = mGlowPadView.replaceTargetDrawablesIfPresent(component,
                            ASSIST_ICON_METADATA_NAME + "_google",
                            res("i41_ic_action_assist_generic", "drawable"));

                    if (!replaced && !mGlowPadView.replaceTargetDrawablesIfPresent(component,
                                ASSIST_ICON_METADATA_NAME,
                                res("i41_ic_action_assist_generic", "drawable"))) {
                            Log.w(TAG, "Couldn't grab icon from package " + component);
                    }
                }
            }

            setEnabled(res("i41_ic_lockscreen_camera", "drawable"), !mCameraDisabled);
            setEnabled(res("i41_ic_action_assist_generic", "drawable"), !mSearchDisabled);
        }

        public void onGrabbed(View v, int handle) {

        }

        public void onReleased(View v, int handle) {

        }

        public void onTrigger(View v, int target) {
            final int resId = mGlowPadView.getResourceIdForTarget(target);
            if (resId == res("i41_ic_action_assist_generic", "drawable")) {
                Intent assistIntent = assistIntent();
                if (assistIntent != null) {
                    launchActivity(assistIntent);
                } else {
                    Log.w(TAG, "Failed to get intent for assist activity");
                }
                mCallback.pokeWakelock();
            } else if (resId == res("i41_ic_lockscreen_camera", "drawable")) {
                launchActivity(new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA));
                mCallback.pokeWakelock();
            } else if (resId == res("i41_ic_lockscreen_silent", "drawable")) {
                toggleRingMode();
                mCallback.pokeWakelock();
            } else if (resId == res("i41_ic_lockscreen_unlock", "drawable")
                    || resId == res("i41_ic_lockscreen_unlock_phantom", "drawable")) {
                mCallback.goToUnlockScreen();
            }
        }

        private void launchActivity(Intent intent) {
            intent.setFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK
                    | Intent.FLAG_ACTIVITY_SINGLE_TOP
                    | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            // the original calls ActivityManagerNative.dismissKeyguardOnNextActivity(); here the lock screen
            // itself is the keyguard, so it is simply closed after the activity is started
            ls.launch(intent);
            ls.unlockHide();
        }

        public void onGrabbedStateChange(View v, int handle) {
            // Don't poke the wake lock when returning to a state where the handle is
            // not grabbed since that can happen when the screen is turned off
            if (handle != Gp41.OnTriggerListener.NO_HANDLE) {
                mCallback.pokeWakelock();
            }
        }

        public View getView() {
            return mGlowPadView;
        }

        public void reset(boolean animate) {
            mGlowPadView.reset(animate);
        }

        public void ping() {
            mGlowPadView.ping();
        }

        public void setEnabled(int resourceId, boolean enabled) {
            mGlowPadView.setEnableTarget(resourceId, enabled);
        }

        public int getTargetPosition(int resourceId) {
            return mGlowPadView.getTargetPosition(resourceId);
        }

        public void cleanUp() {
            mGlowPadView.setOnTriggerListener(null);
        }

        public void onFinishFinalAnimation() {

        }
    }

    /** SearchManager.getAssistIntent(): the assist activity (ACTION_ASSIST) with its component filled in */
    private Intent assistIntent() {
        try {
            Intent i = new Intent(Intent.ACTION_ASSIST);
            android.content.pm.ResolveInfo ri = getContext().getPackageManager().resolveActivity(i, 0);
            if (ri != null && ri.activityInfo != null) {
                i.setComponent(new ComponentName(ri.activityInfo.packageName, ri.activityInfo.name));
                return i;
            }
        } catch (Throwable t) {
            // ignore
        }
        return null;
    }

    private final boolean mEnableRingSilenceFallback = false;

    private final KeyguardUpdateMonitor40.InfoCallback mInfoCallback = new KeyguardUpdateMonitor40.InfoCallback() {
        public void onRefreshBatteryInfo(boolean showBatteryInfo, boolean pluggedIn, int batteryLevel) { }
        public void onTimeChanged() { }
        public void onRefreshCarrierInfo(CharSequence plmn, CharSequence spn) { }
        public void onRingerModeChanged(int state) {
            boolean silent = AudioManager.RINGER_MODE_NORMAL != state;
            if (silent != mSilentMode) {
                mSilentMode = silent;
                mUnlockWidgetMethods.updateResources();
            }
        }
        public void onPhoneStateChanged(int phoneState) { }
        public void onClockVisibilityChanged() { }
        public void onDeviceProvisioned() { }
        public void onDevicePolicyManagerStateChanged() {
            updateTargets();
        }
    };

    private final KeyguardUpdateMonitor40.SimStateCallback mSimStateCallback = new KeyguardUpdateMonitor40.SimStateCallback() {
        public void onSimStateChanged(IccCard40.State simState) {
            updateTargets();
        }
    };

    private int array(String name) {
        return getResources().getIdentifier(name, "array", getContext().getPackageName());
    }

    private int res(String name, String type) {
        return getResources().getIdentifier(name, type, getContext().getPackageName());
    }

    private void toggleRingMode() {
        // toggle silent mode
        mSilentMode = !mSilentMode;
        if (mSilentMode) {
            mAudioManager.setRingerMode(mHasVibrator
                ? AudioManager.RINGER_MODE_VIBRATE
                : AudioManager.RINGER_MODE_SILENT);
        } else {
            mAudioManager.setRingerMode(AudioManager.RINGER_MODE_NORMAL);
        }
    }

    /**
     * In general, we enable unlocking the insecure key guard with the menu key. However, there are
     * some cases where we wish to disable it, notably when the menu button placement or technology
     * is prone to false positives.
     *
     * @return true if the menu key should be enabled
     */
    private boolean shouldEnableMenuKey() {
        final Resources res = getResources();
        final int id = res.getIdentifier("config_disableMenuKeyInLockScreen", "bool", "android");
        final boolean configDisabled = id != 0 && res.getBoolean(id);
        final boolean isTestHarness = android.app.ActivityManager.isRunningInTestHarness();
        final boolean fileOverride = (new File(ENABLE_MENU_KEY_FILE)).exists();
        return !configDisabled || isTestHarness || fileOverride;
    }

    /**
     * @param context Used to setup the view.
     * @param configuration The current configuration. Used to use when selecting layout, etc.
     * @param lockPatternUtils Used to know the state of the lock pattern settings.
     * @param updateMonitor Used to register for updates on various keyguard related
     *    state, and query the initial state at setup.
     * @param callback Used to communicate back to the host keyguard view.
     */
    public Lock41(Context context, LockScreen host) {
        super(new ContextThemeWrapper(context, android.R.style.Theme_Holo));
        ls = host;
        Configuration configuration = context.getResources().getConfiguration();
        mLockPatternUtils = new LockPatternUtils40(getContext());
        mUpdateMonitor = new KeyguardUpdateMonitor40(getContext());
        mCallback = new KeyguardScreenCallback40() {
            public void goToUnlockScreen() {
                ls.unlockHide();
            }

            public void pokeWakelock() {
            }

            public void pokeWakelock(int millis) {
            }

            public void takeEmergencyCallAction() {
            }

            public void recreateMe(Configuration config) {
            }
        };
        setBackgroundColor(0x66000000); // wallpaper dim, as the other lock screens
        mEnableMenuKeyInLockScreen = shouldEnableMenuKey();

        mCreationOrientation = configuration.orientation;

        final LayoutInflater inflater = LayoutInflater.from(getContext());
        if (DBG) Log.v(TAG, "Creation orientation = " + mCreationOrientation);
        if (mCreationOrientation != Configuration.ORIENTATION_LANDSCAPE) {
            inflater.inflate(res("l41_keyguard_screen_tab_unlock", "layout"), this, true);
        } else {
            inflater.inflate(res("l41_keyguard_screen_tab_unlock_land", "layout"), this, true);
        }

        mStatusViewManager = new KeyguardStatusViewManager41(this, mUpdateMonitor, mLockPatternUtils,
                mCallback, false);

        setFocusable(true);
        setFocusableInTouchMode(true);
        setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
        try {
            View.class.getMethod("setDefaultFocusHighlightEnabled", boolean.class).invoke(this, false);
        } catch (Throwable t) {
            // API 26+ only: no focus highlight after pressing Menu
        }

        mAudioManager = (AudioManager) getContext().getSystemService(Context.AUDIO_SERVICE);
        mSilentMode = isSilentMode();

        Vibrator vibrator = (Vibrator) getContext().getSystemService(Context.VIBRATOR_SERVICE);
        mHasVibrator = vibrator == null ? false : vibrator.hasVibrator();

        mUnlockWidget = findViewById(res("unlock_widget", "id"));
        mUnlockWidgetMethods = createUnlockMethods(mUnlockWidget);

        if (DBG) Log.v(TAG, "*** LockScreen accel is "
                + (mUnlockWidget.isHardwareAccelerated() ? "on":"off"));
    }

    private UnlockWidgetCommonMethods createUnlockMethods(View unlockWidget) {
        if (unlockWidget instanceof Gp41) {
            Gp41 glowPadView = (Gp41) unlockWidget;
            GlowPadViewMethods glowPadViewMethods = new GlowPadViewMethods(glowPadView);
            glowPadView.setOnTriggerListener(glowPadViewMethods);
            return glowPadViewMethods;
        } else {
            throw new IllegalStateException("Unrecognized unlock widget: " + unlockWidget);
        }
    }

    private void updateTargets() {
        boolean disabledByAdmin = mLockPatternUtils.getDevicePolicyManager()
                .getCameraDisabled(null);
        IccCard40.State sim = mUpdateMonitor.getSimState();
        boolean disabledBySimState = sim == IccCard40.State.PIN_REQUIRED || sim == IccCard40.State.PUK_REQUIRED
                || sim == IccCard40.State.PERM_DISABLED;
        boolean cameraTargetPresent = (mUnlockWidgetMethods instanceof GlowPadViewMethods)
                ? ((GlowPadViewMethods) mUnlockWidgetMethods)
                        .isTargetPresent(res("i41_ic_lockscreen_camera", "drawable"))
                        : false;
        boolean searchTargetPresent = (mUnlockWidgetMethods instanceof GlowPadViewMethods)
                ? ((GlowPadViewMethods) mUnlockWidgetMethods)
                        .isTargetPresent(res("i41_ic_action_assist_generic", "drawable"))
                        : false;

        if (disabledByAdmin) {
            Log.v(TAG, "Camera disabled by Device Policy");
        } else if (disabledBySimState) {
            Log.v(TAG, "Camera disabled by Sim State");
        }
        boolean searchActionAvailable = assistIntent() != null;
        mCameraDisabled = disabledByAdmin || disabledBySimState || !cameraTargetPresent;
        mSearchDisabled = disabledBySimState || !searchActionAvailable || !searchTargetPresent;
        mUnlockWidgetMethods.updateResources();
    }

    private boolean isSilentMode() {
        return mAudioManager.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == KeyEvent.KEYCODE_MENU && mEnableMenuKeyInLockScreen) {
            mCallback.goToUnlockScreen();
        }
        return false;
    }

    void updateConfiguration() {
        Configuration newConfig = getResources().getConfiguration();
        if (newConfig.orientation != mCreationOrientation) {
            mCallback.recreateMe(newConfig);
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        updateConfiguration();
        requestFocus();
        onResume();
    }

    /**
     * The overlay activity is created a bit after SCREEN_ON, so a ping 500ms after attach can run before the
     * window is even on screen. The real keyguard is already visible when onResume() is called, so restart
     * the hint animation once the window really has focus (first frame drawn).
     */
    @Override
    public void onWindowFocusChanged(boolean hasWindowFocus) {
        super.onWindowFocusChanged(hasWindowFocus);
        if (hasWindowFocus) {
            removeCallbacks(mOnResumePing);
            postDelayed(mOnResumePing, ON_RESUME_PING_DELAY);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        onPause();
        cleanUp();
    }

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        updateConfiguration();
    }

    /** {@inheritDoc} */
    public boolean needsInput() {
        return false;
    }

    /** {@inheritDoc} */
    public void onPause() {
        mUpdateMonitor.removeCallback(mInfoCallback);
        mUpdateMonitor.removeCallback(mSimStateCallback);
        mStatusViewManager.onPause();
        mUnlockWidgetMethods.reset(false);
    }

    private final Runnable mOnResumePing = new Runnable() {
        public void run() {
            mUnlockWidgetMethods.ping();
        }
    };

    /** {@inheritDoc} */
    public void onResume() {
        // We don't want to show the camera target if SIM state prevents us from
        // launching the camera. So watch for SIM changes...
        mUpdateMonitor.registerSimStateCallback(mSimStateCallback);
        mUpdateMonitor.registerInfoCallback(mInfoCallback);

        mStatusViewManager.onResume();
        postDelayed(mOnResumePing, ON_RESUME_PING_DELAY);
    }

    /** {@inheritDoc} */
    public void cleanUp() {
        removeCallbacks(mOnResumePing);
        mUpdateMonitor.removeCallback(mInfoCallback); // this must be first
        mUpdateMonitor.removeCallback(mSimStateCallback);
        mUnlockWidgetMethods.cleanUp();
        mUpdateMonitor.release();
    }

    public void onPhoneStateChanged(String newState) {
    }
}
