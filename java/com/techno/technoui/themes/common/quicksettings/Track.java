package com.techno.technoui.themes.common.quicksettings;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/** Android 5 brightness slider track: 2dp line, 30% white, with teal progress (uses level 0..10000). */
public final class Track extends Drawable {
    final Paint bg = new Paint();
    final Paint fg = new Paint();
    final float h;

    public Track(float density) {
        h = 2f * density;
        bg.setColor(0x4dffffff);
        fg.setColor(0xff80cbc4);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        float cy = b.exactCenterY();
        c.drawRect(b.left, cy - h / 2, b.right, cy + h / 2, bg);
        float x = b.left + b.width() * (getLevel() / 10000f);
        c.drawRect(b.left, cy - h / 2, x, cy + h / 2, fg);
    }

    @Override
    protected boolean onLevelChange(int level) {
        invalidateSelf();
        return true;
    }

    @Override
    public int getIntrinsicHeight() {
        return (int) h;
    }

    @Override
    public void setAlpha(int a) {
    }

    @Override
    public void setColorFilter(ColorFilter f) {
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
