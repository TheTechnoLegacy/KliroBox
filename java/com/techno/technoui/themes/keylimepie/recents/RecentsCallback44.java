package com.techno.technoui.themes.keylimepie.recents;

import android.view.View;

public interface RecentsCallback44 {
    static final int SWIPE_LEFT = 0;
    static final int SWIPE_RIGHT = 1;
    static final int SWIPE_UP = 2;
    static final int SWIPE_DOWN = 3;

    void handleOnClick(View selectedView);
    void handleSwipe(View selectedView);
    void handleLongPress(View selectedView, View anchorView, View thumbnailView);
    void dismiss();
}
