package com.techno.technoui.themes.keylimepie.notification;

import android.content.Context;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;

/** Two-finger pinch on a card expands/collapses it (like 4.4's ExpandHelper). Observes touches only. */
public final class KkPinch implements ScaleGestureDetector.OnScaleGestureListener {
    final KkTpl.Exp row;
    final ScaleGestureDetector det;
    float start;

    public KkPinch(Context c, KkTpl.Exp r) {
        row = r;
        det = new ScaleGestureDetector(c, this);
    }

    public void feed(MotionEvent e) {
        try {
            det.onTouchEvent(e);
        } catch (Throwable t) {
        }
    }

    @Override
    public boolean onScale(ScaleGestureDetector d) {
        return false;
    }

    @Override
    public boolean onScaleBegin(ScaleGestureDetector d) {
        start = d.getCurrentSpan();
        return true;
    }

    @Override
    public void onScaleEnd(ScaleGestureDetector d) {
        float end = d.getCurrentSpan();
        if (start > 0 && end > start * 1.25f) {
            row.userExpand(true);
        } else if (start > 0 && end < start * 0.8f) {
            row.userExpand(false);
        }
    }
}
