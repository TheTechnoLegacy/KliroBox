package com.techno.technoui.hc;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.widget.ImageView;

import com.techno.technoui.rc.Rc;

/** Honeycomb KeyButtonView: plain image button with default/pressed drawable (no glow). */
public class HcKey extends ImageView {
    public interface Hook {
        boolean onKeyAction(int action);
    }

    final AccessibilityService svc;
    final int action;
    Hook hook;

    public HcKey(AccessibilityService s, int action, int drawable) {
        super(s);
        svc = s;
        this.action = action;
        setImageResource(drawable);
        setScaleType(ScaleType.CENTER);
        setClickable(true);
    }

    public void setHook(Hook h) {
        hook = h;
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        switch (e.getAction()) {
            case MotionEvent.ACTION_DOWN:
                setPressed(true);
                performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);
                return true;
            case MotionEvent.ACTION_MOVE:
                boolean in = e.getX() >= 0 && e.getX() <= getWidth() && e.getY() >= 0 && e.getY() <= getHeight();
                setPressed(in);
                return true;
            case MotionEvent.ACTION_UP:
                boolean was = isPressed();
                setPressed(false);
                if (was) {
                    if (hook != null && hook.onKeyAction(action)) {
                        return true;
                    }
                    Rc.perform(svc, action);
                }
                return true;
            case MotionEvent.ACTION_CANCEL:
                setPressed(false);
                return true;
            default:
                return super.onTouchEvent(e);
        }
    }
}
