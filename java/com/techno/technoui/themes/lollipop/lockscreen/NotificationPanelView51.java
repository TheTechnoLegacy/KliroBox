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
package com.techno.technoui.themes.lollipop.lockscreen;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.TextView;

/**
 * android-5.1.1_r1 NotificationPanelView, keyguard state only. The notification stack, quick
 * settings, keyguard status bar, doze, trust and the secure camera launch manager are not ported:
 * what is here is the lock screen part (clock positioning, unlock icon, affordance swipes, tap
 * hints and the swipe-up-to-unlock drag inherited from PanelView51).
 */
public class NotificationPanelView51 extends PanelView51 implements
        KeyguardAffordanceHelper51.Callback {

    private static final int CAP_HEIGHT = 1456;
    private static final int FONT_HEIGHT = 2163;

    private static final float LOCK_ICON_ACTIVE_SCALE = 1.2f;

    private KeyguardAffordanceHelper51 mAfforanceHelper;
    private KeyguardStatusView51 mKeyguardStatusView;
    private TextView mClockView;
    private int mStatusBarMinHeight;
    private int mNotificationsHeaderCollideDistance;
    private int mUnlockMoveDistance;
    private boolean mUnlockIconActive;
    private boolean mBlockTouches;
    private boolean mOnlyAffordanceInThisMotion;
    private int mOldLayoutDirection;
    private boolean mKeyguardStatusViewAnimating;

    private Interpolator mFastOutSlowInInterpolator;
    private Interpolator mFastOutLinearInterpolator;

    private final KeyguardClockPositionAlgorithm51 mClockPositionAlgorithm =
            new KeyguardClockPositionAlgorithm51();
    private final KeyguardClockPositionAlgorithm51.Result mClockPositionResult =
            new KeyguardClockPositionAlgorithm51.Result();

    public NotificationPanelView51(Context context, AttributeSet attrs) {
        super(context, attrs);
        setWillNotDraw(true);
    }

    public void setStatusBar(Bar51 bar) {
        mStatusBar = bar;
    }

    public void setBar(PanelBar51 bar) {
        super.setBar(bar);
    }

    @Override
    protected void onFinishInflate() {
        super.onFinishInflate();
        mKeyguardStatusView = (KeyguardStatusView51) findViewById(K51.id("keyguard_status_view"));
        mClockView = (TextView) findViewById(K51.id("clock_view"));
        mFastOutSlowInInterpolator = AnimationUtils.loadInterpolator(getContext(),
                android.R.interpolator.fast_out_slow_in);
        mFastOutLinearInterpolator = AnimationUtils.loadInterpolator(getContext(),
                android.R.interpolator.fast_out_linear_in);
        mKeyguardBottomArea = (KeyguardBottomAreaView51) findViewById(K51.id("keyguard_bottom_area"));
        mAfforanceHelper = new KeyguardAffordanceHelper51(this, getContext());
    }

    @Override
    protected void loadDimens() {
        super.loadDimens();
        Resources r = getResources();
        mStatusBarMinHeight = Math.round(24 * r.getDisplayMetrics().density);
        int id = Resources.getSystem().getIdentifier("status_bar_height", "dimen", "android");
        if (id != 0) mStatusBarMinHeight = Resources.getSystem().getDimensionPixelSize(id);
        mNotificationsHeaderCollideDistance =
                r.getDimensionPixelSize(K51.dimen("header_notifications_collide_distance"));
        mUnlockMoveDistance = r.getDimensionPixelOffset(K51.dimen("unlock_move_distance"));
        mClockPositionAlgorithm.loadDimens(r);
    }

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);

        // Update Clock Pivot
        mKeyguardStatusView.setPivotX(getWidth() / 2);
        mKeyguardStatusView.setPivotY((FONT_HEIGHT - CAP_HEIGHT) / 2048f * mClockView.getTextSize());

        positionClockAndNotifications();
        updateHeaderKeyguard();
    }

    private void positionClockAndNotifications() {
        mClockPositionAlgorithm.setup(
                mStatusBar.getMaxKeyguardNotifications(),
                getMaxPanelHeight(),
                getExpandedHeight(),
                0 /* notification count */,
                getHeight(),
                mKeyguardStatusView.getHeight(),
                0 /* empty drag amount */);
        mClockPositionAlgorithm.run(mClockPositionResult);
        mKeyguardStatusView.setY(mClockPositionResult.clockY);
        updateClock(mClockPositionResult.clockAlpha, mClockPositionResult.clockScale);
    }

    private void updateClock(float alpha, float scale) {
        if (!mKeyguardStatusViewAnimating) {
            mKeyguardStatusView.setAlpha(alpha);
        }
        mKeyguardStatusView.setScaleX(scale);
        mKeyguardStatusView.setScaleY(scale);
    }

    @Override
    public void resetViews() {
        mAfforanceHelper.reset(true);
        collapse(false);
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent event) {
        if (mBlockTouches) {
            return false;
        }
        resetDownStates(event);
        return super.onInterceptTouchEvent(event);
    }

    @Override
    protected boolean isInContentBounds(float x, float y) {
        return false;
    }

    private void resetDownStates(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
            mOnlyAffordanceInThisMotion = false;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (mBlockTouches) {
            return false;
        }
        resetDownStates(event);
        if (!mIsExpandingOrHint()) {
            mAfforanceHelper.onTouchEvent(event);
        }
        if (mOnlyAffordanceInThisMotion) {
            return true;
        }
        super.onTouchEvent(event);
        return true;
    }

    private boolean mIsExpanding;

    private boolean mIsExpandingOrHint() {
        return mIsExpanding && !mHintAnimationRunning;
    }

    @Override
    protected boolean hasConflictingGestures() {
        return true;
    }

    @Override
    protected boolean isTrackingBlocked() {
        return false;
    }

    @Override
    protected void setOverExpansion(float overExpansion, boolean isPixels) {
    }

    @Override
    protected float getOverExpansionAmount() {
        return 0;
    }

    @Override
    protected float getOverExpansionPixels() {
        return 0;
    }

    @Override
    protected int getMaxPanelHeight() {
        return Math.max(getHeight(), mStatusBarMinHeight);
    }

    @Override
    protected void onHeightUpdated(float expandedHeight) {
        positionClockAndNotifications();
        updateHeaderKeyguard();
        updateUnlockIcon();
    }

    private void updateHeaderKeyguard() {
        // With no notifications, getNotificationsTopY() is the expanded height.
        float alphaNotifications = getExpandedHeight()
                / (mStatusBarMinHeight + mNotificationsHeaderCollideDistance);
        alphaNotifications = Math.max(0f, Math.min(1f, alphaNotifications));
        alphaNotifications = (float) Math.pow(alphaNotifications, 0.75);
        mKeyguardBottomArea.setAlpha(alphaNotifications);
    }

    private void updateUnlockIcon() {
        boolean active = getMaxPanelHeight() - getExpandedHeight() > mUnlockMoveDistance;
        KeyguardAffordanceView51 lockIcon = mKeyguardBottomArea.getLockIcon();
        if (active && !mUnlockIconActive && mTracking) {
            lockIcon.setImageAlpha(1.0f, true, 150, mFastOutLinearInterpolator, null);
            lockIcon.setImageScale(LOCK_ICON_ACTIVE_SCALE, true, 150,
                    mFastOutLinearInterpolator);
        } else if (!active && mUnlockIconActive && mTracking) {
            lockIcon.setImageAlpha(KeyguardAffordanceHelper51.SWIPE_RESTING_ALPHA_AMOUNT, true,
                    150, mFastOutLinearInterpolator, null);
            lockIcon.setImageScale(1.0f, true, 150,
                    mFastOutLinearInterpolator);
        }
        mUnlockIconActive = active;
    }

    @Override
    protected void onExpandingStarted() {
        super.onExpandingStarted();
        mIsExpanding = true;
    }

    @Override
    protected void onExpandingFinished() {
        super.onExpandingFinished();
        mIsExpanding = false;
    }

    @Override
    protected void onTrackingStarted() {
        super.onTrackingStarted();
        mAfforanceHelper.animateHideLeftRightIcon();
    }

    @Override
    protected void onTrackingStopped(boolean expand) {
        super.onTrackingStopped(expand);
        if (expand) {
            if (!mHintAnimationRunning) {
                mAfforanceHelper.reset(true);
            }
        } else {
            KeyguardAffordanceView51 lockIcon = mKeyguardBottomArea.getLockIcon();
            lockIcon.setImageAlpha(0.0f, true, 100, mFastOutLinearInterpolator, null);
            lockIcon.setImageScale(2.0f, true, 100, mFastOutLinearInterpolator);
        }
    }

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        mAfforanceHelper.onConfigurationChanged();
    }

    @Override
    public void onRtlPropertiesChanged(int layoutDirection) {
        if (layoutDirection != mOldLayoutDirection) {
            mAfforanceHelper.onRtlPropertiesChanged();
            mOldLayoutDirection = layoutDirection;
        }
    }

    @Override
    public void onAnimationToSideStarted(boolean rightPage, float translation, float vel) {
        boolean start = getLayoutDirection() == LAYOUT_DIRECTION_RTL ? rightPage : !rightPage;
        if (start) {
            mKeyguardBottomArea.launchPhone();
        } else {
            mKeyguardBottomArea.launchCamera();
        }
        mBlockTouches = true;
    }

    @Override
    public void onAnimationToSideEnded() {
    }

    @Override
    protected void onEdgeClicked(boolean right) {
        if ((right && getRightIcon().getVisibility() != View.VISIBLE)
                || (!right && getLeftIcon().getVisibility() != View.VISIBLE)
                || isDozing()) {
            return;
        }
        mHintAnimationRunning = true;
        mAfforanceHelper.startHintAnimation(right, new Runnable() {
            @Override
            public void run() {
                mHintAnimationRunning = false;
                mStatusBar.onHintFinished();
            }
        });
    }

    @Override
    protected void startUnlockHintAnimation() {
        super.startUnlockHintAnimation();
        startHighlightIconAnimation(getCenterIcon());
    }

    /**
     * Starts the highlight (making it fully opaque) animation on an icon.
     */
    private void startHighlightIconAnimation(final KeyguardAffordanceView51 icon) {
        icon.setImageAlpha(1.0f, true, KeyguardAffordanceHelper51.HINT_PHASE1_DURATION,
                mFastOutSlowInInterpolator, new Runnable() {
                    @Override
                    public void run() {
                        icon.setImageAlpha(KeyguardAffordanceHelper51.SWIPE_RESTING_ALPHA_AMOUNT,
                                true, KeyguardAffordanceHelper51.HINT_PHASE1_DURATION,
                                mFastOutSlowInInterpolator, null);
                    }
                });
    }

    @Override
    public float getPageWidth() {
        return getWidth();
    }

    @Override
    public void onSwipingStarted() {
        requestDisallowInterceptTouchEvent(true);
        mOnlyAffordanceInThisMotion = true;
    }

    @Override
    public KeyguardAffordanceView51 getLeftIcon() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL
                ? mKeyguardBottomArea.getCameraView()
                : mKeyguardBottomArea.getPhoneView();
    }

    @Override
    public KeyguardAffordanceView51 getCenterIcon() {
        return mKeyguardBottomArea.getLockIcon();
    }

    @Override
    public KeyguardAffordanceView51 getRightIcon() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL
                ? mKeyguardBottomArea.getPhoneView()
                : mKeyguardBottomArea.getCameraView();
    }

    @Override
    public View getLeftPreview() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL
                ? mKeyguardBottomArea.getCameraPreview()
                : mKeyguardBottomArea.getPhonePreview();
    }

    @Override
    public View getRightPreview() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL
                ? mKeyguardBottomArea.getPhonePreview()
                : mKeyguardBottomArea.getCameraPreview();
    }

    @Override
    public float getAffordanceFalsingFactor() {
        return mStatusBar.isScreenOnComingFromTouch() ? 1.5f : 1.0f;
    }

    @Override
    protected float getPeekHeight() {
        return 0;
    }

    @Override
    protected float getCannedFlingDurationFactor() {
        return 0.6f;
    }

    @Override
    protected boolean fullyExpandedClearAllVisible() {
        return false;
    }

    @Override
    protected boolean isClearAllVisible() {
        return false;
    }

    @Override
    protected int getClearAllHeight() {
        return 0;
    }

    @Override
    public boolean isDozing() {
        return false;
    }

    @Override
    public boolean shouldDelayChildPressedState() {
        return true;
    }
}
