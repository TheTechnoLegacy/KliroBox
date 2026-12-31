package com.techno.technoui.themes.lollipop.navigationbar;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;

import java.util.ArrayList;
import java.util.HashSet;

/** Port of KeyButtonRipple (AOSP 5.1), software path (same visuals as the hardware one). */
public class L51Ripple extends Drawable {
    private static final float GLOW_MAX_SCALE_FACTOR = 1.35f;
    private static final float GLOW_MAX_ALPHA = 0.2f;
    private static final int ANIMATION_DURATION_SCALE = 350;
    private static final int ANIMATION_DURATION_FADE = 450;

    private Paint mRipplePaint;
    private float mGlowAlpha = 0f;
    private float mGlowScale = 1f;
    private boolean mPressed;
    private final int mMaxWidth;
    private final Interpolator mInterpolator = new Interpolator() {
        @Override
        public float getInterpolation(float input) {
            return 1 - (float) Math.pow(400, -input * 1.4);
        }
    };
    private final Interpolator mAlphaExitInterpolator = new PathInterpolator(0f, 0f, 0.8f, 1f);
    private final HashSet<Animator> mRunning = new HashSet<Animator>();
    private final ArrayList<Animator> mTmp = new ArrayList<Animator>();

    public L51Ripple(int maxWidthPx) {
        mMaxWidth = maxWidthPx;
    }

    private Paint paint() {
        if (mRipplePaint == null) {
            mRipplePaint = new Paint();
            mRipplePaint.setAntiAlias(true);
            mRipplePaint.setColor(0xffffffff);
        }
        return mRipplePaint;
    }

    @Override
    public void draw(Canvas canvas) {
        if (mGlowAlpha > 0f) {
            final Paint p = paint();
            p.setAlpha((int) (mGlowAlpha * 255f));
            final float w = getBounds().width();
            final float h = getBounds().height();
            final boolean horizontal = w > h;
            final float diameter = Math.min(horizontal ? w : h, mMaxWidth) * mGlowScale;
            final float radius = diameter * .5f;
            final float cx = w * .5f;
            final float cy = h * .5f;
            final float rx = horizontal ? radius : cx;
            final float ry = horizontal ? cy : radius;
            final float corner = horizontal ? cy : cx;
            canvas.drawRoundRect(new android.graphics.RectF(cx - rx, cy - ry, cx + rx, cy + ry), corner, corner, p);
        }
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

    public void setGlowAlpha(float x) {
        mGlowAlpha = x;
        invalidateSelf();
    }

    public float getGlowAlpha() {
        return mGlowAlpha;
    }

    public void setGlowScale(float x) {
        mGlowScale = x;
        invalidateSelf();
    }

    public float getGlowScale() {
        return mGlowScale;
    }

    @Override
    protected boolean onStateChange(int[] state) {
        boolean pressed = false;
        for (int s : state) {
            if (s == android.R.attr.state_pressed) {
                pressed = true;
                break;
            }
        }
        if (pressed != mPressed) {
            if (pressed) {
                enter();
            } else {
                exit();
            }
            mPressed = pressed;
            return true;
        }
        return false;
    }

    @Override
    public void jumpToCurrentState() {
        cancelAnimations();
    }

    @Override
    public boolean isStateful() {
        return true;
    }

    private void cancelAnimations() {
        mTmp.addAll(mRunning);
        for (Animator a : mTmp) {
            a.cancel();
        }
        mTmp.clear();
        mRunning.clear();
    }

    private void enter() {
        cancelAnimations();
        mGlowAlpha = GLOW_MAX_ALPHA;
        ObjectAnimator a = ObjectAnimator.ofFloat(this, "glowScale", 0f, GLOW_MAX_SCALE_FACTOR);
        a.setInterpolator(mInterpolator);
        a.setDuration(ANIMATION_DURATION_SCALE);
        a.addListener(mListener);
        a.start();
        mRunning.add(a);
    }

    private void exit() {
        ObjectAnimator a = ObjectAnimator.ofFloat(this, "glowAlpha", mGlowAlpha, 0f);
        a.setInterpolator(mAlphaExitInterpolator);
        a.setDuration(ANIMATION_DURATION_FADE);
        a.addListener(mListener);
        a.start();
        mRunning.add(a);
    }

    private final AnimatorListenerAdapter mListener = new AnimatorListenerAdapter() {
        @Override
        public void onAnimationEnd(Animator animation) {
            mRunning.remove(animation);
            if (mRunning.isEmpty() && !mPressed) {
                invalidateSelf();
            }
        }
    };
}
