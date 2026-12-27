package com.techno.technoui.themes.keylimepie.quicksettings;
import com.techno.technoui.themes.common.quicksettings.QsCfg;

import android.content.Context;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;

/** Port of AOSP 4.4.4 BatteryMeterView used as the Quick Settings battery tile icon. */
public class QsBatt extends Drawable {
    static final int FULL = 96, EMPTY = 4;
    static final float SUB = 0.4f;
    static final float[] BOLT = {73, 0, 392, 0, 201, 259, 442, 259, 4, 703, 157, 334, 0, 334};
    final int w, h, pad;
    final int level;
    final boolean plugged;
    final Paint frame = new Paint(Paint.ANTI_ALIAS_FLAG), fill = new Paint(Paint.ANTI_ALIAS_FLAG),
            bolt = new Paint(Paint.ANTI_ALIAS_FLAG), warn = new Paint(Paint.ANTI_ALIAS_FLAG);
    final String warnStr;

    QsBatt(Context c, int level, boolean plugged) {
        float d = c.getResources().getDisplayMetrics().density;
        w = Math.round(22 * d);
        h = Math.round(32 * d);
        pad = Math.round(3 * d);
        this.level = level;
        this.plugged = plugged;
        frame.setColor(0x66FFFFFF);
        frame.setStyle(Paint.Style.FILL_AND_STROKE);
        frame.setStrokeWidth(0);
        frame.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_ATOP));
        fill.setStyle(Paint.Style.FILL_AND_STROKE);
        fill.setStrokeWidth(0);
        bolt.setColor(0xB2000000);
        warn.setColor(0xFFFF3300);
        warn.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        warn.setTextAlign(Paint.Align.CENTER);
        warnStr = "!";
    }

    public int getIntrinsicWidth() { return w; }
    public int getIntrinsicHeight() { return h; }
    public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    public void setAlpha(int a) { }
    public void setColorFilter(ColorFilter f) { }

    public void draw(Canvas c) {
        Rect b = getBounds();
        int sc = c.saveLayer(b.left, b.top, b.right, b.bottom, null, Canvas.ALL_SAVE_FLAG);
        // centre the 22x32dp box inside the bounds
        float ox = b.left + (b.width() - w) / 2f, oy = b.top + (b.height() - h) / 2f;
        c.translate(ox, oy);
        float frac = level / 100f;
        int height = h - 2 * pad, width = w - 2 * pad;
        int btnH = (int) (height * 0.12f);
        RectF fr = new RectF(0, 0, width, height);
        fr.offset(pad, pad);
        RectF btn = new RectF(fr.left + width * 0.25f, fr.top, fr.right - width * 0.25f, fr.top + btnH + 5);
        btn.top += SUB; btn.left += SUB; btn.right -= SUB;
        fr.top += btnH; fr.left += SUB; fr.top += SUB; fr.right -= SUB; fr.bottom -= SUB;
        c.drawRect(fr, frame);
        int col = plugged ? 0xFFFFFFFF : (level <= 15 ? 0xFFFF3300 : 0xFFFFFFFF);
        fill.setColor(col);
        if (level >= FULL) frac = 1f; else if (level <= EMPTY) frac = 0f;
        c.drawRect(btn, frac == 1f ? fill : frame);
        RectF clip = new RectF(fr);
        clip.top += fr.height() * (1f - frac);
        c.save();
        c.clipRect(clip);
        c.drawRect(fr, fill);
        c.restore();
        if (plugged) {
            float bl = fr.left + fr.width() / 4.5f, bt = fr.top + fr.height() / 6f;
            float br = fr.right - fr.width() / 7f, bb = fr.bottom - fr.height() / 10f;
            Path p = new Path();
            float mx = 442, my = 703;
            for (int i = 0; i < BOLT.length; i += 2) {
                float x = bl + BOLT[i] / mx * (br - bl), y = bt + BOLT[i + 1] / my * (bb - bt);
                if (i == 0) p.moveTo(x, y); else p.lineTo(x, y);
            }
            p.close();
            c.drawPath(p, bolt);
        } else if (level <= EMPTY) {
            warn.setTextSize(h * 0.75f);
            float th = -warn.getFontMetrics().ascent;
            c.drawText(warnStr, w * 0.5f, (h + th) * 0.48f, warn);
        }
        c.restoreToCount(sc);
    }

    /** Called from KkQuickSettings.rBatt after setTile. */
    public static void apply(Context c, ImageView v, int level, boolean plugged) {
        try {
            if (v == null || QsCfg.sysIcons(c)) return;
            v.setImageDrawable(new QsBatt(c, level, plugged));
        } catch (Throwable t) {
        }
    }
}
