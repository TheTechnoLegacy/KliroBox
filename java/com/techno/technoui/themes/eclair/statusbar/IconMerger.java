package com.techno.technoui.themes.eclair.statusbar;

import android.content.Context;
import android.os.Handler;
import android.view.View;
import android.widget.LinearLayout;

/** Port of com.android.server.status.IconMerger (Android 2.2): icons that do not fit collapse into "+N". */
final class IconMerger extends LinearLayout {
    StatusBarIcon moreIcon;
    private int bugWorkaroundNumber;
    private final Handler bugWorkaroundHandler = new Handler();
    private final Runnable bugWorkaroundRunnable = new Runnable() {
        @Override
        public void run() {
            moreIcon.update(bugWorkaroundNumber);
            moreIcon.view.invalidate();
        }
    };

    IconMerger(Context context) {
        super(context);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);

        final int maxWidth = r - l;
        final int n = getChildCount();
        if (moreIcon == null || n == 0) {
            return;
        }
        int i;

        // get the rightmost one, and see if we even need to do anything
        int fitRight = -1;
        for (i = n - 1; i >= 0; i--) {
            final View child = getChildAt(i);
            if (child.getVisibility() != GONE) {
                fitRight = child.getRight();
                break;
            }
        }

        // find the first visible one that isn't the more icon
        View moreView = null;
        int fitLeft = -1;
        int startIndex = -1;
        for (i = 0; i < n; i++) {
            final View child = getChildAt(i);
            if (child == moreIcon.view) {
                moreView = child;
                startIndex = i + 1;
            } else if (child.getVisibility() != GONE) {
                fitLeft = child.getLeft();
                break;
            }
        }
        if (moreView == null) {
            return;
        }

        // if it fits without the more icon, then hide the more icon and update fitLeft
        // so everything gets pushed left
        int adjust = 0;
        if (fitLeft < 0 || fitRight - fitLeft <= maxWidth) {
            adjust = fitLeft < 0 ? 0 : fitLeft - moreView.getLeft();
            fitLeft -= adjust;
            fitRight -= adjust;
            moreView.layout(0, moreView.getTop(), 0, moreView.getBottom());
        }
        int extra = fitRight - r;
        int shift = -1;

        int breakingPoint = fitLeft + extra + adjust;
        int number = 0;
        for (i = startIndex; i < n; i++) {
            final View child = getChildAt(i);
            if (child.getVisibility() != GONE) {
                int childLeft = child.getLeft();
                int childRight = child.getRight();
                if (childLeft < breakingPoint) {
                    // hide this one
                    child.layout(0, child.getTop(), 0, child.getBottom());
                    Object tag = child.getTag();
                    int num = tag instanceof StatusBarIcon ? ((StatusBarIcon) tag).number : 0;
                    number += num > 0 ? num : 1;
                } else {
                    // decide how much to shift by
                    if (shift < 0) {
                        shift = childLeft - fitLeft;
                    }
                    child.layout(childLeft - shift, child.getTop(), childRight - shift, child.getBottom());
                }
            }
        }

        // the number is posted, like in the original (updating it during layout does not redraw)
        bugWorkaroundNumber = number;
        bugWorkaroundHandler.post(bugWorkaroundRunnable);
    }
}
