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
package com.techno.technoui.themes.icecreamsandwich.lockscreen;
import com.techno.technoui.themes.common.lockscreen.LockScreen;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.media.AudioManager;
import android.provider.MediaStore;
import android.provider.Settings;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

import java.io.File;

/**
 * Port of com.android.internal.policy.impl.LockScreen from android-4.0.4_r1.2 (the "slide to unlock"
 * lock screen with the MultiWaveView), driven by the original keyguard_screen_tab_unlock layouts.
 * The SlidingTab and WaveView branches are not ported: those widgets are not used by the 4.0 phone layouts.
 */
public final class Lock40 extends LinearLayout {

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

    private KeyguardStatusViewManager40 mStatusViewManager;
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
    }

    public class MultiWaveViewMethods implements Mw40.OnTriggerListener,
            UnlockWidgetCommonMethods {

        private final Mw40 mMultiWaveView;
        private boolean mCameraDisabled;

        MultiWaveViewMethods(Mw40 multiWaveView) {
            mMultiWaveView = multiWaveView;
            final boolean cameraDisabled = mLockPatternUtils.getDevicePolicyManager()
                    .getCameraDisabled(null);
            if (cameraDisabled) {
                Log.v(TAG, "Camera disabled by Device Policy");
                mCameraDisabled = true;
            } else {
                // Camera is enabled if resource is initially defined for MultiWaveView
                // in the lockscreen layout file
                mCameraDisabled = mMultiWaveView.getTargetResourceId()
                        != array("kg40_lockscreen_targets_with_camera");
            }
        }

        public void updateResources() {
            int resId;
            if (mCameraDisabled) {
                // Fall back to showing ring/silence target
                resId = mSilentMode ? array("kg40_lockscreen_targets_when_silent")
                    : array("kg40_lockscreen_targets_when_soundon");
            } else {
                resId = array("kg40_lockscreen_targets_with_camera");
            }
            mMultiWaveView.setTargetResources(resId);
        }

        public void onGrabbed(View v, int handle) {

        }

        public void onReleased(View v, int handle) {

        }

        public void onTrigger(View v, int target) {
            if (target == 0 || target == 1) { // 0 = unlock/portrait, 1 = unlock/landscape
                mCallback.goToUnlockScreen();
            } else if (target == 2 || target == 3) { // 2 = alt/portrait, 3 = alt/landscape
                if (!mCameraDisabled) {
                    // Start the Camera
                    Intent intent = new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA);
                    intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    getContext().startActivity(intent);
                    mCallback.goToUnlockScreen();
                } else {
                    toggleRingMode();
                    mUnlockWidgetMethods.updateResources();
                    mCallback.pokeWakelock();
                }
            }
        }

        public void onGrabbedStateChange(View v, int handle) {
            // Don't poke the wake lock when returning to a state where the handle is
            // not grabbed since that can happen when the screen is turned off
            if (handle != Mw40.OnTriggerListener.NO_HANDLE) {
                mCallback.pokeWakelock();
            }
        }

        public View getView() {
            return mMultiWaveView;
        }

        public void reset(boolean animate) {
            mMultiWaveView.reset(animate);
        }

        public void ping() {
            mMultiWaveView.ping();
        }
    }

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
            final boolean vibe = (Settings.System.getInt(
                getContext().getContentResolver(),
                "vibrate_in_silent", 1) == 1);

            mAudioManager.setRingerMode(vibe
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
    public Lock40(Context context, LockScreen host) {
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
            inflater.inflate(res("l40_keyguard_screen_tab_unlock", "layout"), this, true);
        } else {
            inflater.inflate(res("l40_keyguard_screen_tab_unlock_land", "layout"), this, true);
        }

        mStatusViewManager = new KeyguardStatusViewManager40(this, mUpdateMonitor, mLockPatternUtils,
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

        mUnlockWidget = findViewById(res("unlock_widget", "id"));
        if (mUnlockWidget instanceof Mw40) {
            Mw40 multiWaveView = (Mw40) mUnlockWidget;
            MultiWaveViewMethods multiWaveViewMethods = new MultiWaveViewMethods(multiWaveView);
            multiWaveView.setOnTriggerListener(multiWaveViewMethods);
            mUnlockWidgetMethods = multiWaveViewMethods;
        } else {
            throw new IllegalStateException("Unrecognized unlock widget: " + mUnlockWidget);
        }

        // Update widget with initial ring state
        mUnlockWidgetMethods.updateResources();

        if (DBG) Log.v(TAG, "*** LockScreen accel is "
                + (mUnlockWidget.isHardwareAccelerated() ? "on":"off"));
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
        mStatusViewManager.onResume();
        postDelayed(mOnResumePing, ON_RESUME_PING_DELAY);
    }

    /** {@inheritDoc} */
    public void cleanUp() {
        removeCallbacks(mOnResumePing);
        mUpdateMonitor.removeCallback(this); // this must be first
        mUpdateMonitor.release();
    }

    public void onRingerModeChanged(int state) {
        boolean silent = AudioManager.RINGER_MODE_NORMAL != state;
        if (silent != mSilentMode) {
            mSilentMode = silent;
            mUnlockWidgetMethods.updateResources();
        }
    }

    public void onPhoneStateChanged(String newState) {
    }
}
