package com.techno.technoui.themes.eclair.statusbar;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.widget.TextView;
import java.text.DateFormat;
import java.util.Date;

/** Port of com.android.server.status.DateView: the long date shown in the bar while the panel is open. */
final class DateView extends TextView {
    private boolean updating;
    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            updateClock();
        }
    };

    DateView(Context context) {
        super(context);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        setUpdates(false);
    }

    @Override
    protected int getSuggestedMinimumWidth() {
        // makes the large background bitmap not force us to full width
        return 0;
    }

    void updateClock() {
        setText(DateFormat.getDateInstance(DateFormat.LONG).format(new Date()));
    }

    void setUpdates(boolean update) {
        if (update != updating) {
            updating = update;
            if (update) {
                IntentFilter filter = new IntentFilter();
                filter.addAction(Intent.ACTION_TIME_TICK);
                filter.addAction(Intent.ACTION_TIMEZONE_CHANGED);
                getContext().registerReceiver(receiver, filter);
                updateClock();
            } else {
                try {
                    getContext().unregisterReceiver(receiver);
                } catch (IllegalArgumentException e) {
                    // not registered
                }
            }
        }
    }
}
