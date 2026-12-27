package com.techno.technoui.themes.keylimepie.lockscreen;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;


public class KeyguardSecurityContainer44 extends FrameLayout {
    public KeyguardSecurityContainer44(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }

    public KeyguardSecurityContainer44(Context context) {
        this(null, null, 0);
    }

    public KeyguardSecurityContainer44(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
    }

    KeyguardSecurityViewFlipper44 getFlipper() {
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            if (child instanceof KeyguardSecurityViewFlipper44) {
                return (KeyguardSecurityViewFlipper44) child;
            }
        }
        return null;
    }

    public void showBouncer(int duration) {
        KeyguardSecurityViewFlipper44 flipper = getFlipper();
        if (flipper != null) {
            flipper.showBouncer(duration);
        }
    }

    public void hideBouncer(int duration) {
        KeyguardSecurityViewFlipper44 flipper = getFlipper();
        if (flipper != null) {
            flipper.hideBouncer(duration);
        }
    }
}

