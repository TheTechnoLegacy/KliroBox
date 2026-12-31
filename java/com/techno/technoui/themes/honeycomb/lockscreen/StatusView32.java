// Copyright 2010 Google Inc. All Rights Reserved.
package com.techno.technoui.themes.honeycomb.lockscreen;
import com.techno.technoui.themes.common.util.KP;
import com.techno.technoui.themes.common.lockscreen.LockPatternUtilsOld;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.KeyguardUpdateMonitor40;


import java.util.Date;

import android.content.ContentResolver;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.provider.Settings;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.util.Log;
import android.view.View;
import android.widget.TextView;

public class StatusView32 {
    public static final int LOCK_ICON = 0; // KP.r(mView.getContext(), "drawable", "lp32_ic_lock_idle_lock");
    public final int ALARM_ICON;
    public static final int CHARGING_ICON = 0; //KP.r(mView.getContext(), "drawable", "lp32_ic_lock_idle_charging");
    public static final int BATTERY_LOW_ICON = 0; //KP.r(mView.getContext(), "drawable", "lp32_ic_lock_idle_low_battery");

    private String mDateFormatString;

    private TextView mCarrier;
    private TextView mDate;

    // are we showing battery information?
    private boolean mShowingBatteryInfo = false;

    // last known plugged in state
    private boolean mPluggedIn = false;

    // last known battery level
    private int mBatteryLevel = 100;

    private String mInstructions = null;
    private TextView mStatus1;
    private TextView mPropertyOf;

    private boolean mHasCarrier;
    private boolean mHasDate;

    private View mView;

    private TextView mAlarmStatus;
    private LockPatternUtilsOld mLockPatternUtils;
    private int mHelpMessageId;
    private int mHelpIconId;
    private KeyguardUpdateMonitor40 mUpdateMonitor;

    private View findViewById(int id) {
        return mView.findViewById(id);
    }

    private Context getContext() {
        return mView.getContext();
    }

    void setInstructions(String instructions) {
        mInstructions = instructions;
    }

    void setCarrierText(CharSequence carrierText) {
        if (mCarrier != null) {
            mCarrier.setText(carrierText);
        }
    }

    void onRefreshBatteryInfo(boolean showBatteryInfo, boolean pluggedIn, int batteryLevel) {
        mShowingBatteryInfo = showBatteryInfo;
        mPluggedIn = pluggedIn;
        mBatteryLevel = batteryLevel;
        updateStatusLines(true);
    }

    void onTimeChanged() {
        refreshTimeAndDateDisplay();
    }

    public void onRingerModeChanged(int state) {
    }

    void onRefreshCarrierInfo(CharSequence plmn, CharSequence spn) {
        setCarrierText(LockPatternUtilsOld.getCarrierString(plmn, spn));
    }

    public StatusView32(View view, KeyguardUpdateMonitor40 updateMonitor,
                  LockPatternUtilsOld lockPatternUtils) {
        mView = view;
        ALARM_ICON = KP.r(view.getContext(), "drawable", "lp32_ic_lock_idle_alarm");
        mCarrier = (TextView) findViewById(KP.r(mView.getContext(), "id", "carrier"));
        mHasCarrier = (mCarrier != null);
        mDate = (TextView) findViewById(KP.r(mView.getContext(), "id", "date"));
        mHasDate = (mDate != null);
        mDateFormatString = getContext().getString(KP.r(mView.getContext(), "string", "lp32_full_wday_month_day_no_year"));
        mLockPatternUtils = lockPatternUtils;
        mUpdateMonitor = updateMonitor;

        refreshTimeAndDateDisplay();

        mStatus1 = (TextView) findViewById(KP.r(mView.getContext(), "id", "status1"));
        mAlarmStatus = (TextView) findViewById(KP.r(mView.getContext(), "id", "alarm_status"));
        mAlarmStatus.setCompoundDrawablesWithIntrinsicBounds(ALARM_ICON, 0, 0, 0);
        mPropertyOf = (TextView) findViewById(KP.r(mView.getContext(), "id", "propertyOf"));

        resetStatusInfo(updateMonitor, lockPatternUtils);

        // Required to get Marquee to work.
        if (mHasCarrier) {
            mCarrier.setSelected(true);
            mCarrier.setTextColor(0xffffffff);
        }
    }

    void resetStatusInfo(KeyguardUpdateMonitor40 updateMonitor, LockPatternUtilsOld lockPatternUtils) {
        mInstructions = null;
        mShowingBatteryInfo = updateMonitor.shouldShowBatteryInfo();
        mPluggedIn = updateMonitor.isDevicePluggedIn();
        mBatteryLevel = updateMonitor.getBatteryLevel();
        updateStatusLines(true);
    }

    void setInstructionText(int stringId) {
        mStatus1.setText(stringId);
        mStatus1.setCompoundDrawablesWithIntrinsicBounds(LOCK_ICON, 0, 0, 0);
        mStatus1.setVisibility(stringId != 0 ? View.VISIBLE : View.INVISIBLE);
    }

    void setInstructionText(String string) {
        mStatus1.setText(string);
        mStatus1.setCompoundDrawablesWithIntrinsicBounds(LOCK_ICON, 0, 0, 0);
        mStatus1.setVisibility(TextUtils.isEmpty(string) ? View.INVISIBLE : View.VISIBLE);
    }

    void setCarrierText(int stringId) {
        mCarrier.setText(stringId);
    }
    void setCarrierText(String string) {
        mCarrier.setText(string);
    }

    /**
     * Update the status lines based on these rules:
     * AlarmStatus: Alarm state always gets it's own line.
     * Status1 is shared between help, battery status and generic unlock instructions,
     * prioritized in that order.
     * @param showStatusLines status lines are shown if true
     */
    void updateStatusLines(boolean showStatusLines) {
        if (!showStatusLines) {
            mStatus1.setVisibility(showStatusLines ? View.VISIBLE : View.INVISIBLE);
            mAlarmStatus.setVisibility(showStatusLines ? View.VISIBLE : View.INVISIBLE);
            return;
        }

        // Update owner info
        if (mPropertyOf != null) {
            ContentResolver res = getContext().getContentResolver();
            String info = Settings.Secure.getString(res, "lock_screen_owner_info");
            boolean enabled = Settings.Secure.getInt(res,
                    "lock_screen_owner_info_enabled", 1) != 0;

            mPropertyOf.setText(info);
            mPropertyOf.setVisibility(enabled && !TextUtils.isEmpty(info) ?
                    View.VISIBLE : View.INVISIBLE);
        }

        // Update Alarm status
        String nextAlarm = mLockPatternUtils.getNextAlarm();
        if (!TextUtils.isEmpty(nextAlarm)) {
            mAlarmStatus.setText(nextAlarm);
            mAlarmStatus.setVisibility(View.VISIBLE);
        } else {
            mAlarmStatus.setVisibility(View.INVISIBLE);
        }

        // Update Status1
        if (!TextUtils.isEmpty(mInstructions)) {
            // Instructions only
            mStatus1.setText(mInstructions);
            mStatus1.setCompoundDrawablesWithIntrinsicBounds(LOCK_ICON, 0, 0, 0);
            mStatus1.setVisibility(View.VISIBLE);
        } else if (mShowingBatteryInfo) {
            // Battery status
            if (mPluggedIn) {
                // Charging or charged
                if (mUpdateMonitor.isDeviceCharged()) {
                    mStatus1.setText(getContext().getString(KP.r(mView.getContext(), "string", "lp32_lockscreen_charged")));
                } else {
                    mStatus1.setText(getContext().getString(KP.r(mView.getContext(), "string", "lp32_lockscreen_plugged_in"),
                            mBatteryLevel));
                }
                mStatus1.setCompoundDrawablesWithIntrinsicBounds(CHARGING_ICON, 0, 0, 0);
                mStatus1.setVisibility(View.VISIBLE);
            } else if (mBatteryLevel < KeyguardUpdateMonitor40.LOW_BATTERY_THRESHOLD) {
                // Battery is low
                mStatus1.setText(getContext().getString(KP.r(mView.getContext(), "string", "lp32_lockscreen_low_battery")));
                mStatus1.setCompoundDrawablesWithIntrinsicBounds(BATTERY_LOW_ICON, 0, 0, 0);
                mStatus1.setVisibility(View.VISIBLE);
            } else {
                mStatus1.setVisibility(View.INVISIBLE);
            }
        } else {
            // nothing specific to show; show help message and icon, if provided
            if (mHelpMessageId != 0) {
                mStatus1.setText(mHelpMessageId);
                mStatus1.setCompoundDrawablesWithIntrinsicBounds(mHelpIconId, 0,0, 0);
                mStatus1.setVisibility(View.VISIBLE);
            } else {
                mStatus1.setVisibility(View.INVISIBLE);
            }
        }
    }

    void setHelpMessage(int messageId, int iconId) {
        mHelpMessageId = messageId;
        mHelpIconId = iconId;
    }

    void refreshTimeAndDateDisplay() {
        if (mHasDate) {
            mDate.setText(DateFormat.format(mDateFormatString, new Date()));
        }
    }

}
