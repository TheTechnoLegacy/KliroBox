package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.KeyguardWidgetFrame;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/** Launcher's CheckLongPressHelper (as used by KeyguardWidgetFrame). */
public class CheckLongPressHelper {
    private View mView;
    private boolean mHasPerformedLongPress;
    private CheckForLongPress mPendingCheckForLongPress;
    private float mDownX;
    private float mDownY;
    private int mSlop;

    public class CheckForLongPress implements Runnable {
        public void run() {
            if ((mView.getParent() != null) && mView.hasWindowFocus()
                    && !mHasPerformedLongPress) {
                if (mView.performLongClick()) {
                    mView.setPressed(false);
                    mHasPerformedLongPress = true;
                }
            }
        }
    }

    public CheckLongPressHelper(View v) {
        mView = v;
        mSlop = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
    }

    public void postCheckForLongPress(MotionEvent ev) {
        mHasPerformedLongPress = false;
        mDownX = ev.getX();
        mDownY = ev.getY();
        if (mPendingCheckForLongPress == null) {
            mPendingCheckForLongPress = new CheckForLongPress();
        }
        mView.postDelayed(mPendingCheckForLongPress, ViewConfiguration.getLongPressTimeout());
    }

    public void onMove(MotionEvent ev) {
        if (Math.abs(ev.getX() - mDownX) > mSlop || Math.abs(ev.getY() - mDownY) > mSlop) {
            cancelLongPress();
        }
    }

    public void cancelLongPress() {
        mHasPerformedLongPress = false;
        if (mPendingCheckForLongPress != null) {
            mView.removeCallbacks(mPendingCheckForLongPress);
            mPendingCheckForLongPress = null;
        }
    }

    public boolean hasPerformedLongPress() {
        return mHasPerformedLongPress;
    }
}
