package com.techno.technoui.themes.keylimepie.recents;

import android.graphics.drawable.ColorDrawable;

public class ColorDrawableWithDimensions44 extends ColorDrawable {
    private int mWidth;
    private int mHeight;

    public ColorDrawableWithDimensions44(int color, int width, int height) {
        super(color);
        mWidth = width;
        mHeight = height;
    }

    @Override
    public int getIntrinsicWidth() {
        return mWidth;
    }

    @Override
    public int getIntrinsicHeight() {
        return mHeight;
    }
}
