package com.techno.technoui.themes.jellybean.lockscreen;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.FrameLayout;

/**
 * Port of android-4.2.2_r1 KeyguardViewBase. The media-key / volume interception (hidden IAudioService) is left to the
 * system: this overlay does not own the key events.
 */
public abstract class KeyguardViewBase extends FrameLayout {
    private static final int BACKGROUND_COLOR = 0x70000000;

    protected KeyguardViewMediator.ViewMediatorCallback mViewMediatorCallback;

    // This is a faster way to draw the background on devices without hardware acceleration
    private static final Drawable mBackgroundDrawable = new Drawable() {
        @Override
        public void draw(Canvas canvas) {
            canvas.drawColor(BACKGROUND_COLOR, PorterDuff.Mode.SRC);
        }

        @Override
        public void setAlpha(int alpha) {
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    };

    public KeyguardViewBase(Context context) {
        this(context, null);
    }

    public KeyguardViewBase(Context context, AttributeSet attrs) {
        super(context, attrs);
        resetBackground();
    }

    public void resetBackground() {
        setBackgroundDrawable(mBackgroundDrawable);
    }

    abstract public void reset();

    abstract public void onScreenTurnedOff();

    abstract public void onScreenTurnedOn();

    abstract public void show();

    abstract public void wakeWhenReadyTq(int keyCode);

    abstract public void verifyUnlock();

    abstract public void cleanUp();

    abstract public long getUserActivityTimeout();

    public void setViewMediatorCallback(KeyguardViewMediator.ViewMediatorCallback viewMediatorCallback) {
        mViewMediatorCallback = viewMediatorCallback;
    }
}
