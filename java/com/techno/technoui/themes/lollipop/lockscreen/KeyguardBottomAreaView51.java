/*
 * Copyright (C) 2014 The Android Open Source Project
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
 * limitations under the License
 */
package com.techno.technoui.themes.lollipop.lockscreen;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.provider.MediaStore;
import android.telecom.TelecomManager;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * Implementation for the bottom area of the Keyguard, including camera/phone affordance and status
 * text. android-5.1.1_r1 SystemUI KeyguardBottomAreaView; the trust circle, face unlock, flashlight,
 * DPM, accessibility controller and the camera/phone preview inflater are not ported (no secure lock here).
 */
public class KeyguardBottomAreaView51 extends FrameLayout implements View.OnClickListener {

    /** ActivityStarter: starts an activity from the lock screen (dismisses the keyguard first). */
    public interface ActivityStarter51 {
        void startActivity(Intent intent, boolean dismissShade);
    }

    private static final Intent SECURE_CAMERA_INTENT =
            new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA_SECURE)
                    .addFlags(Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS);
    private static final Intent INSECURE_CAMERA_INTENT =
            new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA);
    private static final Intent PHONE_INTENT = new Intent(Intent.ACTION_DIAL);

    private KeyguardAffordanceView51 mCameraImageView;
    private KeyguardAffordanceView51 mPhoneImageView;
    private KeyguardAffordanceView51 mLockIcon;
    private TextView mIndicationText;
    private ViewGroup mPreviewContainer;

    private View mPhonePreview;
    private View mCameraPreview;

    private ActivityStarter51 mActivityStarter;
    private KeyguardIndicationController51 mIndicationController;

    private final Interpolator mLinearOutSlowInInterpolator;
    private int mLastUnlockIconRes = 0;

    public KeyguardBottomAreaView51(Context context) {
        this(context, null);
    }

    public KeyguardBottomAreaView51(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }

    public KeyguardBottomAreaView51(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        mLinearOutSlowInInterpolator =
                AnimationUtils.loadInterpolator(context, android.R.interpolator.linear_out_slow_in);
    }

    @Override
    protected void onFinishInflate() {
        super.onFinishInflate();
        mPreviewContainer = (ViewGroup) findViewById(K51.id("preview_container"));
        mCameraImageView = (KeyguardAffordanceView51) findViewById(K51.id("camera_button"));
        mPhoneImageView = (KeyguardAffordanceView51) findViewById(K51.id("phone_button"));
        mLockIcon = (KeyguardAffordanceView51) findViewById(K51.id("lock_icon"));
        mIndicationText = (TextView) findViewById(K51.id("keyguard_indication_text"));
        updateCameraVisibility();
        updatePhoneVisibility();
        updateLockIcon();
        setClipChildren(false);
        setClipToPadding(false);
        mLockIcon.setOnClickListener(this);
        mCameraImageView.setOnClickListener(this);
        mPhoneImageView.setOnClickListener(this);
    }

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        int indicationBottomMargin = getResources().getDimensionPixelSize(
                K51.dimen("keyguard_indication_margin_bottom"));
        MarginLayoutParams mlp = (MarginLayoutParams) mIndicationText.getLayoutParams();
        if (mlp.bottomMargin != indicationBottomMargin) {
            mlp.bottomMargin = indicationBottomMargin;
            mIndicationText.setLayoutParams(mlp);
        }

        // Respect font size setting.
        mIndicationText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
    }

    public void setActivityStarter(ActivityStarter51 activityStarter) {
        mActivityStarter = activityStarter;
    }

    private Intent getCameraIntent() {
        return INSECURE_CAMERA_INTENT;
    }

    private void updateCameraVisibility() {
        if (mCameraImageView == null) {
            // Things are not set up yet; reply hazy, ask again later
            return;
        }
        ResolveInfo resolved = getContext().getPackageManager().resolveActivity(getCameraIntent(),
                PackageManager.MATCH_DEFAULT_ONLY);
        boolean visible = resolved != null
                && getResources().getBoolean(K51.bool("config_keyguardShowCameraAffordance"));
        mCameraImageView.setVisibility(visible ? View.VISIBLE : View.GONE);
    }

    private void updatePhoneVisibility() {
        boolean visible = isPhoneVisible();
        mPhoneImageView.setVisibility(visible ? View.VISIBLE : View.GONE);
    }

    private boolean isPhoneVisible() {
        PackageManager pm = getContext().getPackageManager();
        return pm.hasSystemFeature(PackageManager.FEATURE_TELEPHONY)
                && pm.resolveActivity(PHONE_INTENT, 0) != null;
    }

    @Override
    public void onClick(View v) {
        if (v == mCameraImageView) {
            launchCamera();
        } else if (v == mPhoneImageView) {
            launchPhone();
        }
    }

    public void launchCamera() {
        mActivityStarter.startActivity(getCameraIntent(), false /* dismissShade */);
    }

    public void launchPhone() {
        try {
            final TelecomManager tm = (TelecomManager) getContext().getSystemService(Context.TELECOM_SERVICE);
            if (tm.isInCall()) {
                tm.showInCallScreen(false /* showDialpad */);
                return;
            }
        } catch (Throwable t) {
            // fall through to the dialer
        }
        mActivityStarter.startActivity(PHONE_INTENT, false /* dismissShade */);
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (changedView == this && visibility == VISIBLE) {
            updateLockIcon();
            updateCameraVisibility();
        }
    }

    /** No lock method: UnlockMethodCache.isCurrentlyInsecure() is true, so the open lock icon is used. */
    private void updateLockIcon() {
        int iconRes = K51.drawable("ic_lock_open_24dp");
        if (mLastUnlockIconRes != iconRes) {
            Drawable icon = getContext().getDrawable(iconRes);
            int iconHeight = getResources().getDimensionPixelSize(
                    K51.dimen("keyguard_affordance_icon_height"));
            int iconWidth = getResources().getDimensionPixelSize(
                    K51.dimen("keyguard_affordance_icon_width"));
            if (icon.getIntrinsicHeight() != iconHeight || icon.getIntrinsicWidth() != iconWidth) {
                icon = new IntrinsicSizeDrawable(icon, iconWidth, iconHeight);
            }
            mLockIcon.setImageDrawable(icon);
            mLastUnlockIconRes = iconRes;
        }
    }

    public KeyguardAffordanceView51 getPhoneView() {
        return mPhoneImageView;
    }

    public KeyguardAffordanceView51 getCameraView() {
        return mCameraImageView;
    }

    public View getPhonePreview() {
        return mPhonePreview;
    }

    public View getCameraPreview() {
        return mCameraPreview;
    }

    public KeyguardAffordanceView51 getLockIcon() {
        return mLockIcon;
    }

    public View getIndicationView() {
        return mIndicationText;
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }

    public void setKeyguardIndicationController(
            KeyguardIndicationController51 keyguardIndicationController) {
        mIndicationController = keyguardIndicationController;
    }

    /**
     * A wrapper around another Drawable that overrides the intrinsic size.
     */
    private static class IntrinsicSizeDrawable extends InsetDrawable {

        private final int mIntrinsicWidth;
        private final int mIntrinsicHeight;

        public IntrinsicSizeDrawable(Drawable drawable, int intrinsicWidth, int intrinsicHeight) {
            super(drawable, 0);
            mIntrinsicWidth = intrinsicWidth;
            mIntrinsicHeight = intrinsicHeight;
        }

        @Override
        public int getIntrinsicWidth() {
            return mIntrinsicWidth;
        }

        @Override
        public int getIntrinsicHeight() {
            return mIntrinsicHeight;
        }
    }
}
