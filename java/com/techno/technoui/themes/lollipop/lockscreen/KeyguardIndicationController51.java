package com.techno.technoui.themes.lollipop.lockscreen;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import android.view.View;

/**
 * android-5.1.1_r1 KeyguardIndicationController. The charge-time estimate comes from the hidden
 * IBatteryStats service in the real one; here we use the plain "Charging" / "Charged" strings.
 */
public class KeyguardIndicationController51 {
    private static final int MSG_HIDE_TRANSIENT = 1;

    private final Context mContext;
    private final KeyguardIndicationTextView51 mTextView;
    private String mRestingIndication;
    private String mTransientIndication;
    private boolean mVisible;
    private boolean mPowerPluggedIn;
    private boolean mPowerCharged;

    public KeyguardIndicationController51(Context context, KeyguardIndicationTextView51 textView) {
        mContext = context;
        mTextView = textView;
        Intent i = context.registerReceiver(mReceiver, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (i != null) update(i);
    }

    public void destroy() {
        try { mContext.unregisterReceiver(mReceiver); } catch (Throwable t) { }
        mHandler.removeCallbacksAndMessages(null);
    }

    public void setVisible(boolean visible) {
        mVisible = visible;
        mTextView.setVisibility(visible ? View.VISIBLE : View.GONE);
        if (visible) {
            hideTransientIndication();
            updateIndication();
        }
    }

    public void setRestingIndication(String restingIndication) {
        mRestingIndication = restingIndication;
        updateIndication();
    }

    public void hideTransientIndicationDelayed(long delayMs) {
        mHandler.sendMessageDelayed(mHandler.obtainMessage(MSG_HIDE_TRANSIENT), delayMs);
    }

    public void showTransientIndication(int res) {
        showTransientIndication(mContext.getResources().getString(res));
    }

    public void showTransientIndication(String t) {
        mTransientIndication = t;
        mHandler.removeMessages(MSG_HIDE_TRANSIENT);
        updateIndication();
    }

    public void hideTransientIndication() {
        if (mTransientIndication != null) {
            mTransientIndication = null;
            mHandler.removeMessages(MSG_HIDE_TRANSIENT);
            updateIndication();
        }
    }

    private void updateIndication() {
        if (mVisible) mTextView.switchIndication(computeIndication());
    }

    private String computeIndication() {
        if (!TextUtils.isEmpty(mTransientIndication)) return mTransientIndication;
        if (mPowerPluggedIn) {
            return mContext.getResources().getString(
                    K51.str(mPowerCharged ? "keyguard_charged" : "keyguard_plugged_in"));
        }
        return mRestingIndication;
    }

    private void update(Intent intent) {
        int status = intent.getIntExtra(BatteryManager.EXTRA_STATUS, 0);
        int plugged = intent.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0);
        boolean chargingOrFull = status == BatteryManager.BATTERY_STATUS_CHARGING
                || status == BatteryManager.BATTERY_STATUS_FULL;
        mPowerPluggedIn = plugged != 0 && chargingOrFull;
        mPowerCharged = status == BatteryManager.BATTERY_STATUS_FULL
                || intent.getIntExtra(BatteryManager.EXTRA_LEVEL, 0) >= 100;
        updateIndication();
    }

    private final BroadcastReceiver mReceiver = new BroadcastReceiver() {
        @Override public void onReceive(Context c, Intent intent) { update(intent); }
    };

    private final Handler mHandler = new Handler() {
        @Override public void handleMessage(Message msg) {
            if (msg.what == MSG_HIDE_TRANSIENT && mTransientIndication != null) {
                mTransientIndication = null;
                updateIndication();
            }
        }
    };
}
