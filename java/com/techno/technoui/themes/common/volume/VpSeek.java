package com.techno.technoui.themes.common.volume;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.widget.SeekBar;

/** Holo-style volume seekbar drawn by hand so the blue bar always reaches the thumb centre and the halo is never clipped. */
public class VpSeek extends SeekBar {
    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint prog = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float dp;
    private boolean l51;

    public void setL51(boolean b) {
        l51 = b;
        track.setColor(0x4dffffff);
        prog.setColor(0xff80cbc4);
        invalidate();
    }

    public VpSeek(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
        track.setColor(0x80666666);
        prog.setColor(0xff33b5e5);
    }

    @Override
    protected synchronized void onMeasure(int w, int h) {
        Drawable t = getThumb();
        int th = t == null ? (int) (32 * dp) : t.getIntrinsicHeight();
        setMeasuredDimension(getDefaultSize(getSuggestedMinimumWidth(), w), th + getPaddingTop() + getPaddingBottom());
    }

    @Override
    protected synchronized void onDraw(Canvas c) {
        int l = getPaddingLeft();
        int r = getWidth() - getPaddingRight();
        float cy = getHeight() / 2f;
        int max = getMax();
        float f = max <= 0 ? 0f : Math.min(1f, Math.max(0f, getProgress() / (float) max));
        float x = l + f * (r - l);
        float th = l51 ? 2f * dp : Math.max(1f, dp);
        c.drawRect(l, cy - th / 2f, r, cy + th / 2f, track);
        float ph = l51 ? 2f * dp : 3.33f * dp;
        c.drawRect(l, cy - ph / 2f, x, cy + ph / 2f, prog);
        Drawable t = getThumb();
        if (l51) {
            c.drawCircle(x, cy, (isPressed() ? 9f : 6f) * dp, prog);
        } else if (t != null) {
            int tw = t.getIntrinsicWidth();
            int thh = t.getIntrinsicHeight();
            t.setBounds((int) (x - tw / 2f), (int) (cy - thh / 2f), (int) (x - tw / 2f) + tw, (int) (cy - thh / 2f) + thh);
            t.draw(c);
        }
    }
}
