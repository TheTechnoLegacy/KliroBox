package com.techno.technoui.themes.lollipop.statusbar;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.BatteryManager;
import android.os.Build;
import android.provider.Settings;
import android.view.View;

/** Port of com.android.systemui.BatteryMeterView from AOSP 5.1 (lollipop-mr1-release). */
public class L51Battery extends View {
    private static final boolean ENABLE_PERCENT = true;
    private static final boolean SINGLE_DIGIT_PERCENT = false;
    private static final boolean SHOW_100_PERCENT = false;
    private static final int FULL = 96;
    private static final float BOLT_LEVEL_THRESHOLD = 0.3f;

    // batterymeter_color_levels / _values
    private final int[] mColors = {15, 0xfff4511e, 100, 0xffffffff};
    boolean mShowPercent;
    private final float mButtonHeightFraction = 0.105f;
    private final Paint mFramePaint, mBatteryPaint, mWarningTextPaint, mTextPaint, mBoltPaint;
    private float mTextHeight, mWarningTextHeight;
    private int mHeight, mWidth;
    private final String mWarningString = "!";
    private final int mCriticalLevel = 5;
    private final int mChargeColor = 0xffffffff;
    private final float[] mBoltPoints;
    private final Path mBoltPath = new Path();
    private final RectF mFrame = new RectF();
    private final RectF mButtonFrame = new RectF();
    private final RectF mBoltFrame = new RectF();
    private final Path mShapePath = new Path();
    private final Path mClipPath = new Path();
    private final Path mTextPath = new Path();

    int level = -1;
    boolean plugged;

    private final BroadcastReceiver mTracker = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (!Intent.ACTION_BATTERY_CHANGED.equals(intent.getAction())) {
                return;
            }
            level = (int) (100f * intent.getIntExtra(BatteryManager.EXTRA_LEVEL, 0)
                    / intent.getIntExtra(BatteryManager.EXTRA_SCALE, 100));
            plugged = intent.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) != 0;
            setContentDescription("Battery " + level + " percent.");
            postInvalidate();
        }
    };

    @Override
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        Intent sticky = getContext().registerReceiver(mTracker, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (sticky != null) {
            mTracker.onReceive(getContext(), sticky);
        }
    }

    @Override
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            getContext().unregisterReceiver(mTracker);
        } catch (Throwable t) {
            // not registered
        }
    }

    public L51Battery(Context context) {
        super(context);
        try {
            mShowPercent = ENABLE_PERCENT && 0 != Settings.System.getInt(context.getContentResolver(),
                    "status_bar_show_battery_percent", 0);
        } catch (Throwable t) {
            mShowPercent = false;
        }
        mFramePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        mFramePaint.setColor(0x66ffffff); // batterymeter_frame_color, 40% white
        mFramePaint.setDither(true);
        mFramePaint.setStrokeWidth(0);
        mFramePaint.setStyle(Paint.Style.FILL_AND_STROKE);

        mBatteryPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        mBatteryPaint.setDither(true);
        mBatteryPaint.setStrokeWidth(0);
        mBatteryPaint.setStyle(Paint.Style.FILL_AND_STROKE);

        mTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        mTextPaint.setTypeface(Typeface.create("sans-serif-condensed", Typeface.BOLD));
        mTextPaint.setTextAlign(Paint.Align.CENTER);

        mWarningTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        mWarningTextPaint.setColor(mColors[1]);
        mWarningTextPaint.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        mWarningTextPaint.setTextAlign(Paint.Align.CENTER);

        mBoltPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        mBoltPaint.setColor(0xffffffff);
        int[] pts = {73, 0, 392, 0, 201, 259, 442, 259, 4, 703, 157, 334, 0, 334};
        int maxX = 0, maxY = 0;
        for (int i = 0; i < pts.length; i += 2) {
            maxX = Math.max(maxX, pts[i]);
            maxY = Math.max(maxY, pts[i + 1]);
        }
        mBoltPoints = new float[pts.length];
        for (int i = 0; i < pts.length; i += 2) {
            mBoltPoints[i] = (float) pts[i] / maxX;
            mBoltPoints[i + 1] = (float) pts[i + 1] / maxY;
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        mHeight = h;
        mWidth = w;
        mWarningTextPaint.setTextSize(h * 0.75f);
        mWarningTextHeight = -mWarningTextPaint.getFontMetrics().ascent;
    }

    private int getColorForLevel(int percent) {
        int thresh, color = 0;
        for (int i = 0; i < mColors.length; i += 2) {
            thresh = mColors[i];
            color = mColors[i + 1];
            if (percent <= thresh) {
                return color;
            }
        }
        return color;
    }

    @Override
    public void draw(Canvas c) {
        if (level < 0) {
            return;
        }
        float drawFrac = (float) level / 100f;
        final int pt = getPaddingTop(), pl = getPaddingLeft(), pr = getPaddingRight(), pb = getPaddingBottom();
        final int height = mHeight - pt - pb;
        final int width = mWidth - pl - pr;
        final int buttonHeight = (int) (height * mButtonHeightFraction);

        mFrame.set(0, 0, width, height);
        mFrame.offset(pl, pt);
        mButtonFrame.set(mFrame.left + Math.round(width * 0.25f), mFrame.top,
                mFrame.right - Math.round(width * 0.25f), mFrame.top + buttonHeight);
        mFrame.top += buttonHeight;

        mBatteryPaint.setColor(plugged ? mChargeColor : getColorForLevel(level));
        if (level >= FULL) {
            drawFrac = 1f;
        } else if (level <= mCriticalLevel) {
            drawFrac = 0f;
        }
        final float levelTop = drawFrac == 1f ? mButtonFrame.top
                : (mFrame.top + (mFrame.height() * (1f - drawFrac)));

        mShapePath.reset();
        mShapePath.moveTo(mButtonFrame.left, mButtonFrame.top);
        mShapePath.lineTo(mButtonFrame.right, mButtonFrame.top);
        mShapePath.lineTo(mButtonFrame.right, mFrame.top);
        mShapePath.lineTo(mFrame.right, mFrame.top);
        mShapePath.lineTo(mFrame.right, mFrame.bottom);
        mShapePath.lineTo(mFrame.left, mFrame.bottom);
        mShapePath.lineTo(mFrame.left, mFrame.top);
        mShapePath.lineTo(mButtonFrame.left, mFrame.top);
        mShapePath.lineTo(mButtonFrame.left, mButtonFrame.top);

        final boolean op = Build.VERSION.SDK_INT >= 19;
        if (plugged) {
            final float bl = mFrame.left + mFrame.width() / 4.5f;
            final float bt = mFrame.top + mFrame.height() / 6f;
            final float br = mFrame.right - mFrame.width() / 7f;
            final float bb = mFrame.bottom - mFrame.height() / 10f;
            if (mBoltFrame.left != bl || mBoltFrame.top != bt || mBoltFrame.right != br || mBoltFrame.bottom != bb) {
                mBoltFrame.set(bl, bt, br, bb);
                mBoltPath.reset();
                mBoltPath.moveTo(mBoltFrame.left + mBoltPoints[0] * mBoltFrame.width(),
                        mBoltFrame.top + mBoltPoints[1] * mBoltFrame.height());
                for (int i = 2; i < mBoltPoints.length; i += 2) {
                    mBoltPath.lineTo(mBoltFrame.left + mBoltPoints[i] * mBoltFrame.width(),
                            mBoltFrame.top + mBoltPoints[i + 1] * mBoltFrame.height());
                }
                mBoltPath.lineTo(mBoltFrame.left + mBoltPoints[0] * mBoltFrame.width(),
                        mBoltFrame.top + mBoltPoints[1] * mBoltFrame.height());
            }
            float boltPct = (mBoltFrame.bottom - levelTop) / (mBoltFrame.bottom - mBoltFrame.top);
            boltPct = Math.min(Math.max(boltPct, 0), 1);
            if (boltPct <= BOLT_LEVEL_THRESHOLD) {
                c.drawPath(mBoltPath, mBoltPaint);
            } else if (op) {
                mShapePath.op(mBoltPath, Path.Op.DIFFERENCE);
            }
        }

        boolean pctOpaque = false;
        float pctX = 0, pctY = 0;
        String pctText = null;
        if (!plugged && level > mCriticalLevel && mShowPercent && !(level == 100 && !SHOW_100_PERCENT)) {
            mTextPaint.setColor(getColorForLevel(level));
            mTextPaint.setTextSize(height * (SINGLE_DIGIT_PERCENT ? 0.75f : (level == 100 ? 0.38f : 0.5f)));
            mTextHeight = -mTextPaint.getFontMetrics().ascent;
            pctText = String.valueOf(SINGLE_DIGIT_PERCENT ? (level / 10) : level);
            pctX = mWidth * 0.5f;
            pctY = (mHeight + mTextHeight) * 0.47f;
            pctOpaque = levelTop > pctY;
            if (!pctOpaque && op) {
                mTextPath.reset();
                mTextPaint.getTextPath(pctText, 0, pctText.length(), pctX, pctY, mTextPath);
                mShapePath.op(mTextPath, Path.Op.DIFFERENCE);
            }
        }

        c.drawPath(mShapePath, mFramePaint);
        mFrame.top = levelTop;
        mClipPath.reset();
        mClipPath.addRect(mFrame, Path.Direction.CCW);
        if (op) {
            mShapePath.op(mClipPath, Path.Op.INTERSECT);
        }
        c.drawPath(mShapePath, mBatteryPaint);

        if (!plugged) {
            if (level <= mCriticalLevel) {
                c.drawText(mWarningString, mWidth * 0.5f, (mHeight + mWarningTextHeight) * 0.48f, mWarningTextPaint);
            } else if (pctOpaque) {
                c.drawText(pctText, pctX, pctY, mTextPaint);
            }
        }
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }
}
