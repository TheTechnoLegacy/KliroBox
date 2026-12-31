package com.techno.technoui.themes.icecreamsandwich.lockscreen;

import android.app.admin.DevicePolicyManager;
import android.content.Context;
import android.provider.Settings;
import android.view.View;
import android.widget.Button;

/** The parts of com.android.internal.widget.LockPatternUtils that the 4.0 lock screen uses. */
public final class LockPatternUtils40 {
    private final Context mContext;

    public LockPatternUtils40(Context context) {
        mContext = context;
    }

    public DevicePolicyManager getDevicePolicyManager() {
        return (DevicePolicyManager) mContext.getSystemService(Context.DEVICE_POLICY_SERVICE);
    }

    /** Settings.System.NEXT_ALARM_FORMATTED, or on API 21+ the formatted next alarm clock. */
    public String getNextAlarm() {
        try {
            if (android.os.Build.VERSION.SDK_INT >= 21) {
                android.app.AlarmManager a = (android.app.AlarmManager) mContext.getSystemService(Context.ALARM_SERVICE);
                android.app.AlarmManager.AlarmClockInfo i = a.getNextAlarmClock();
                if (i == null) {
                    return null;
                }
                return android.text.format.DateFormat.format(
                        android.text.format.DateFormat.is24HourFormat(mContext) ? "E kk:mm" : "E h:mm aa",
                        i.getTriggerTime()).toString();
            }
            return Settings.System.getString(mContext.getContentResolver(), "next_alarm_formatted");
        } catch (Throwable t) {
            return null;
        }
    }

    public boolean isEmergencyCallCapable() {
        int id = mContext.getResources().getIdentifier("config_voice_capable", "bool", "android");
        return id == 0 || mContext.getResources().getBoolean(id);
    }

    public boolean isPukUnlockScreenEnable() {
        return false;
    }

    public boolean isEmergencyCallEnabledWhileSimLocked() {
        return false; // config_enableEmergencyCallWhileSimLocked is not used: there is no emergency dialer here
    }

    /** LockPatternUtils.updateEmergencyCallButtonState (android-4.0.4_r1) */
    public void updateEmergencyCallButtonState(Button button, int phoneState, boolean shown) {
        if (isEmergencyCallCapable() && shown) {
            button.setVisibility(View.VISIBLE);
        } else {
            button.setVisibility(View.GONE);
            return;
        }
        boolean offhook = phoneState == android.telephony.TelephonyManager.CALL_STATE_OFFHOOK;
        android.content.res.Resources r = mContext.getResources();
        String pkg = mContext.getPackageName();
        button.setCompoundDrawablesWithIntrinsicBounds(r.getIdentifier(
                offhook ? "kg40_stat_sys_phone_call" : "kg40_ic_emergency", "drawable", pkg), 0, 0, 0);
        button.setText(r.getIdentifier(
                offhook ? "kg40_lockscreen_return_to_call" : "kg40_lockscreen_emergency_call", "string", pkg));
    }
}
