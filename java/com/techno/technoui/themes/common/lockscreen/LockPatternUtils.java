package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.LockPatternUtils40;
import com.techno.technoui.themes.jellybean.lockscreen.LockPatternView42;

import android.app.KeyguardManager;
import android.app.admin.DevicePolicyManager;
import android.content.Context;
import android.content.Intent;
import android.provider.Settings;
import android.view.View;
import android.widget.Button;
import java.util.ArrayList;
import java.util.List;

/**
 * The parts of com.android.internal.widget.LockPatternUtils (4.2.2) the lock screen uses. The widget page order that the
 * real class keeps in Settings.Secure.lock_screen_appwidget_ids is kept in the prefs lock_widget_ids/lock_status_index
 * (widgets left of the status page + position of the status page).
 */
public final class LockPatternUtils {
    public static final int ID_DEFAULT_STATUS_WIDGET = -2;
    static final int ID_EMPTY = -3;

    /** LockPatternUtils.FAILED_ATTEMPTS_BEFORE_TIMEOUT etc. (4.2.2 / 4.4 values) */
    static final int MIN_LOCK_PATTERN_SIZE = 4;
    public static final int MIN_PATTERN_REGISTER_FAIL = 3;
    public static final int FAILED_ATTEMPTS_BEFORE_TIMEOUT = 5;
    static final int FAILED_ATTEMPTS_BEFORE_RESET = 20;
    static final long FAILED_ATTEMPT_TIMEOUT_MS = 30000L;

    private static long sLockoutDeadline;

    private final Context mContext;

    public boolean isVisiblePatternEnabled() {
        return true;
    }

    public boolean isTactileFeedbackEnabled() {
        return true;
    }

    public boolean checkPattern(java.util.List<LockPatternView42.Cell> pattern) {
        return PatternStore.check(mContext, PatternStore.idx(pattern));
    }

    /** the real one writes lockscreen.lockoutattemptdeadline (elapsedRealtime) and returns it */
    public long setLockoutAttemptDeadline() {
        sLockoutDeadline = android.os.SystemClock.elapsedRealtime() + FAILED_ATTEMPT_TIMEOUT_MS;
        return sLockoutDeadline;
    }

    public long getLockoutAttemptDeadline() {
        final long now = android.os.SystemClock.elapsedRealtime();
        if (sLockoutDeadline < now || sLockoutDeadline > (now + FAILED_ATTEMPT_TIMEOUT_MS)) {
            return 0L;
        }
        return sLockoutDeadline;
    }

    public LockPatternUtils(Context context) {
        mContext = context;
    }

    public int getCurrentUser() {
        return 0;
    }

    public static boolean isSafeModeEnabled() {
        return false;
    }

    DevicePolicyManager getDevicePolicyManager() {
        return (DevicePolicyManager) mContext.getSystemService(Context.DEVICE_POLICY_SERVICE);
    }

    public boolean isSecure() {
        if (PatternStore.active(mContext)) {
            return true;
        }
        try {
            return ((KeyguardManager) mContext.getSystemService(Context.KEYGUARD_SERVICE)).isKeyguardSecure();
        } catch (Throwable t) {
            return false;
        }
    }

    public String getNextAlarm() {
        return new LockPatternUtils40(mContext).getNextAlarm();
    }

    public boolean isEmergencyCallCapable() {
        int id = mContext.getResources().getIdentifier("config_voice_capable", "bool", "android");
        return id == 0 || mContext.getResources().getBoolean(id);
    }

    public boolean isEmergencyCallEnabledWhileSimLocked() {
        int id = mContext.getResources().getIdentifier("config_enableEmergencyCallWhileSimLocked", "bool", "android");
        return id != 0 && mContext.getResources().getBoolean(id);
    }

    /** the platform shows the emergency dialer (or returns to the call in progress) */
    public boolean resumeCall() {
        try {
            android.telecom.TelecomManager tm = (android.telecom.TelecomManager) mContext.getSystemService("telecom");
            if (tm != null && tm.isInCall()) {
                tm.showInCallScreen(false);
                return true;
            }
        } catch (Throwable t) {
            // not on this Android version
        }
        return false;
    }

    /** Page order: ids (status page = ID_DEFAULT_STATUS_WIDGET) */
    public int[] getAppWidgets() {
        List<Integer> l = order();
        int[] r = new int[l.size()];
        for (int i = 0; i < r.length; i++) {
            r[i] = l.get(i).intValue();
        }
        return r;
    }

    private List<Integer> order() {
        List<Integer> ids = LockWidgets.ids(mContext);
        int st = LockWidgets.statusIndex(mContext);
        if (st < 0 || st > ids.size()) {
            st = ids.size();
        }
        List<Integer> l = new ArrayList<Integer>(ids);
        l.add(st, Integer.valueOf(ID_DEFAULT_STATUS_WIDGET));
        return l;
    }

    private void store(List<Integer> l) {
        List<Integer> ids = new ArrayList<Integer>();
        int st = -1;
        for (Integer i : l) {
            if (i.intValue() == ID_DEFAULT_STATUS_WIDGET) {
                st = ids.size();
            } else if (i.intValue() > 0) {
                ids.add(i);
            }
        }
        if (st == ids.size()) {
            st = -1;
        }
        LockWidgets.save(mContext, ids);
        LockWidgets.setStatusIndex(mContext, st);
    }

    public void addAppWidget(int widgetId, int index) {
        List<Integer> l = order();
        l.remove(Integer.valueOf(widgetId));
        l.add(Math.max(0, Math.min(index, l.size())), Integer.valueOf(widgetId));
        store(l);
    }

    public boolean removeAppWidget(int widgetId) {
        List<Integer> l = order();
        boolean r = l.remove(Integer.valueOf(widgetId));
        store(l);
        return r;
    }

    public int getFallbackAppWidgetId() {
        return -1;
    }

    public void writeFallbackAppWidgetId(int appWidgetId) {
    }

    public void updateEmergencyCallButtonState(Button button, int phoneState, boolean shown, boolean showIcon,
            boolean upperCase) {
        updateEmergencyCallButtonState(button, phoneState, shown, showIcon);
        if (upperCase) {
            button.setText(button.getText().toString().toUpperCase());
        }
    }

    public void updateEmergencyCallButtonState(Button button, int phoneState, boolean shown, boolean showIcon) {
        if (isEmergencyCallCapable() && shown) {
            button.setVisibility(View.VISIBLE);
        } else {
            button.setVisibility(View.GONE);
            return;
        }
        int textId;
        if (phoneState == android.telephony.TelephonyManager.CALL_STATE_OFFHOOK) {
            textId = K.str("lockscreen_emergency_call");
        } else {
            textId = K.str("kg_emergency_call_label");
        }
        button.setText(textId);
    }
}
