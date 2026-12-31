package com.techno.technoui.themes.eclair.statusbar;

import android.content.Context;
import android.widget.TextSwitcher;

/** Port of com.android.server.status.TickerView. */
final class TickerView extends TextSwitcher {
    Ticker ticker;

    TickerView(Context context) {
        super(context);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        if (ticker != null) {
            ticker.reflowText();
        }
    }
}
