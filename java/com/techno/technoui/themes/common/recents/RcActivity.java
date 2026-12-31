package com.techno.technoui.themes.common.recents;

import android.app.Activity;
import android.os.Bundle;

/** Host for the Recents panel: a wallpaper-themed activity, like the stock 4.1-4.3 RecentsActivity. */
public class RcActivity extends Activity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        overridePendingTransition(0x10a0000, 0);
        RcPanel.attach(this);
    }

    @Override
    public void onBackPressed() {
        RcPanel.hide();
    }

    @Override
    protected void onStop() {
        super.onStop();
        if (!isFinishing()) {
            RcPanel.hide();
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        RcPanel.gone(this);
    }
}
