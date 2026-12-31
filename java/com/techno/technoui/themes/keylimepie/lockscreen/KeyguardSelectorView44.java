/*
 * Copyright (C) 2012 The Android Open Source Project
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
package com.techno.technoui.themes.keylimepie.lockscreen;
import com.techno.technoui.themes.keylimepie.glowpad.GlowPad44;
import com.techno.technoui.themes.common.lockscreen.LockPatternUtils;

import android.animation.ObjectAnimator;
import android.app.SearchManager;
import android.app.admin.DevicePolicyManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;

import android.view.View;
import android.widget.LinearLayout;

import com.techno.technoui.themes.icecreamsandwich.lockscreen.IccCard40.State;
import com.techno.technoui.themes.keylimepie.glowpad.GlowPad44.OnTriggerListener;

public class KeyguardSelectorView44 extends LinearLayout implements KeyguardSecurityView44 {
    private static final boolean DEBUG = KeyguardHostView44.DEBUG;
    private static final String TAG = "SecuritySelectorView";
    private static final String ASSIST_ICON_METADATA_NAME =
        "com.android.systemui.action_assist_icon";

    private KeyguardSecurityCallback44 mCallback;
    private GlowPad44 mGlowPadView;
    private ObjectAnimator mAnim;
    private View mFadeView;
    private boolean mIsBouncing;
    private boolean mCameraDisabled;
    private boolean mSearchDisabled;
    private LockPatternUtils mLockPatternUtils;
    private SecurityMessageDisplay44 mSecurityMessageDisplay;
    private Drawable mBouncerFrame;

    OnTriggerListener mOnTriggerListener = new OnTriggerListener() {

        public void onTrigger(View v, int target) {
            final int resId = mGlowPadView.getResourceIdForTarget(target);
            if (resId == K44.drawable("ic_action_assist_generic")) {
                Intent assistIntent = assistIntent();
                if (assistIntent != null) {
                    mActivityLauncher.launchActivity(assistIntent, false, true, null, null);
                } else {
                    Log.w(TAG, "Failed to get intent for assist activity");
                }
                mCallback.userActivity(0);
            } else if (resId == K44.drawable("ic_lockscreen_camera")) {
                mActivityLauncher.launchCamera(null, null);
                mCallback.userActivity(0);
            } else if (resId == K44.drawable("ic_lockscreen_unlock_phantom")
                    || resId == K44.drawable("ic_lockscreen_unlock")) {
                mCallback.userActivity(0);
                mCallback.dismiss(false);
            }
        }

        public void onReleased(View v, int handle) {
            if (!mIsBouncing) {
                doTransition(mFadeView, 1.0f);
            }
        }

        public void onGrabbed(View v, int handle) {
            mCallback.userActivity(0);
            doTransition(mFadeView, 0.0f);
        }

        public void onGrabbedStateChange(View v, int handle) {

        }

        public void onFinishFinalAnimation() {

        }

    };

    KeyguardUpdateMonitorCallback44 mInfoCallback = new KeyguardUpdateMonitorCallback44() {

        @Override
        public void onDevicePolicyManagerStateChanged() {
            updateTargets();
        }

        @Override
        public void onSimStateChanged(State simState) {
            updateTargets();
        }
    };

    private final KeyguardActivityLauncher44 mActivityLauncher = new KeyguardActivityLauncher44() {

        @Override
        KeyguardSecurityCallback44 getCallback() {
            return mCallback;
        }

        @Override
        LockPatternUtils getLockPatternUtils() {
            return mLockPatternUtils;
        }

        @Override
        Context getContext() {
            return KeyguardSelectorView44.this.getContext();
        }

        @Override
        void showWidgetPicker(int appWidgetId) {
        }};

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


    public KeyguardSelectorView44(Context context) {
        this(context, null);
    }

    public KeyguardSelectorView44(Context context, AttributeSet attrs) {
        super(context, attrs);
        mLockPatternUtils = new LockPatternUtils(getContext());
    }

    @Override
    protected void onFinishInflate() {
        super.onFinishInflate();
        mGlowPadView = (GlowPad44) findViewById(K44.id("glow_pad_view"));
        mGlowPadView.setOnTriggerListener(mOnTriggerListener);
        updateTargets();

        mSecurityMessageDisplay = new KeyguardMessageArea44.Helper(this);
        View bouncerFrameView = findViewById(K44.id("keyguard_selector_view_frame"));
        mBouncerFrame = bouncerFrameView.getBackground();
    }

    public void setCarrierArea(View carrierArea) {
        mFadeView = carrierArea;
    }

    public boolean isTargetPresent(int resId) {
        return mGlowPadView.getTargetPosition(resId) != -1;
    }

    @Override
    public void showUsabilityHint() {
        mGlowPadView.ping();
    }

    private void updateTargets() {
        // (device policy: the system lock owns it; the overlay has no admin restrictions to apply)
        boolean cameraDisabledByAdmin = false;
        final KeyguardUpdateMonitor44 monitor = KeyguardUpdateMonitor44.getInstance(getContext());
        boolean disabledBySimState = monitor.isSimLocked();
        boolean cameraTargetPresent =
            isTargetPresent(K44.drawable("ic_lockscreen_camera"));
        boolean searchTargetPresent =
            isTargetPresent(K44.drawable("ic_action_assist_generic"));

        if (disabledBySimState) {
            Log.v(TAG, "Camera disabled by Sim State");
        }
        boolean currentUserSetup = true;
        boolean searchActionAvailable = assistIntent() != null;
        mCameraDisabled = cameraDisabledByAdmin || disabledBySimState || !cameraTargetPresent
                || !currentUserSetup;
        mSearchDisabled = disabledBySimState || !searchActionAvailable || !searchTargetPresent
                || !currentUserSetup;
        updateResources();
    }

    public void updateResources() {
        // Update the search icon with drawable from the search .apk
        if (!mSearchDisabled) {
            Intent intent = assistIntent();
            if (intent != null) {
                // XXX Hack. We need to substitute the icon here but haven't formalized
                // the public API. The "_google" metadata will be going away, so
                // DON'T USE IT!
                ComponentName component = intent.getComponent();
                boolean replaced = mGlowPadView.replaceTargetDrawablesIfPresent(component,
                        ASSIST_ICON_METADATA_NAME + "_google",
                        K44.drawable("ic_action_assist_generic"));

                if (!replaced && !mGlowPadView.replaceTargetDrawablesIfPresent(component,
                            ASSIST_ICON_METADATA_NAME,
                            K44.drawable("ic_action_assist_generic"))) {
                        android.util.Log.w(TAG, "Couldn't grab icon from package " + component);
                }
            }
        }

        mGlowPadView.setEnableTarget(K44.drawable("ic_lockscreen_camera"), !mCameraDisabled);
        mGlowPadView.setEnableTarget(K44.drawable("ic_action_assist_generic"), !mSearchDisabled);
    }

    void doTransition(View view, float to) {
        if (mAnim != null) {
            mAnim.cancel();
        }
        mAnim = ObjectAnimator.ofFloat(view, "alpha", to);
        mAnim.start();
    }

    public void setKeyguardCallback(KeyguardSecurityCallback44 callback) {
        mCallback = callback;
    }

    public void setLockPatternUtils(LockPatternUtils utils) {
        mLockPatternUtils = utils;
    }

    @Override
    public void reset() {
        mGlowPadView.reset(false);
    }

    @Override
    public boolean needsInput() {
        return false;
    }

    @Override
    public void onPause() {
        KeyguardUpdateMonitor44.getInstance(getContext()).removeCallback(mInfoCallback);
    }

    @Override
    public void onResume(int reason) {
        KeyguardUpdateMonitor44.getInstance(getContext()).registerCallback(mInfoCallback);
    }

    @Override
    public KeyguardSecurityCallback44 getCallback() {
        return mCallback;
    }

    @Override
    public void showBouncer(int duration) {
        mIsBouncing = true;
        KeyguardSecurityViewHelper44.
                showBouncer(mSecurityMessageDisplay, mFadeView, mBouncerFrame, duration);
    }

    @Override
    public void hideBouncer(int duration) {
        mIsBouncing = false;
        KeyguardSecurityViewHelper44.
                hideBouncer(mSecurityMessageDisplay, mFadeView, mBouncerFrame, duration);
    }
}
