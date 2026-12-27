package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.icecreamsandwich.lockscreen.LockPatternUtils40;

import android.content.Context;
import android.os.SystemClock;
import android.widget.Button;
import java.lang.reflect.Method;
import java.util.List;

/** com.android.internal.widget.LockPatternUtils (2.3 - 4.1) as far as the pattern screens use it. */
public final class LockPatternUtilsOld {
    static final int MIN_LOCK_PATTERN_SIZE = 4;
    public static final int MIN_PATTERN_REGISTER_FAIL = 3;
    public static final int FAILED_ATTEMPTS_BEFORE_TIMEOUT = 5;
    static final int FAILED_ATTEMPTS_BEFORE_RESET = 20;
    static final long FAILED_ATTEMPT_TIMEOUT_MS = 30000L;

    private static long sDeadline;

    private final Context mContext;
    private final LockPatternUtils40 p40;

    LockPatternUtilsOld(Context c) {
        mContext = c;
        p40 = new LockPatternUtils40(c);
    }

    public LockPatternUtils40 p40() {
        return p40;
    }

    public boolean isVisiblePatternEnabled() {
        return true;
    }

    public boolean isTactileFeedbackEnabled() {
        return true;
    }

    /** the cells of whichever era's LockPatternView.Cell: getRow() * 3 + getColumn() */
    public boolean checkPattern(List<?> pattern) {
        try {
            int[] r = new int[pattern.size()];
            for (int i = 0; i < r.length; i++) {
                Object cell = pattern.get(i);
                Method row = cell.getClass().getMethod("getRow");
                Method col = cell.getClass().getMethod("getColumn");
                r[i] = ((Integer) row.invoke(cell)) * 3 + ((Integer) col.invoke(cell));
            }
            return PatternStore.check(mContext, r);
        } catch (Throwable t) {
            return false;
        }
    }

    public long setLockoutAttemptDeadline() {
        sDeadline = SystemClock.elapsedRealtime() + FAILED_ATTEMPT_TIMEOUT_MS;
        return sDeadline;
    }

    public long getLockoutAttemptDeadline() {
        final long now = SystemClock.elapsedRealtime();
        if (sDeadline < now || sDeadline > (now + FAILED_ATTEMPT_TIMEOUT_MS)) {
            return 0L;
        }
        return sDeadline;
    }

    public String getNextAlarm() {
        return p40.getNextAlarm();
    }

    public void updateEmergencyCallButtonState(Button button, int phoneState, boolean shown) {
        p40.updateEmergencyCallButtonState(button, phoneState, shown);
    }

    public void updateEmergencyCallButtonState(Button button) {
        int state = android.telephony.TelephonyManager.CALL_STATE_IDLE;
        try {
            state = ((android.telephony.TelephonyManager) mContext.getSystemService(Context.TELEPHONY_SERVICE)).getCallState();
        } catch (Throwable t) {
            // keep idle
        }
        p40.updateEmergencyCallButtonState(button, state, true);
    }

    public static CharSequence getCarrierString(CharSequence telephonyPlmn, CharSequence telephonySpn) {
        if (telephonyPlmn != null && telephonySpn == null) {
            return telephonyPlmn;
        } else if (telephonyPlmn != null && telephonySpn != null) {
            return telephonyPlmn + "|" + telephonySpn;
        } else if (telephonyPlmn == null && telephonySpn != null) {
            return telephonySpn;
        } else {
            return "";
        }
    }

    boolean isEmergencyCallCapable() {
        return p40.isEmergencyCallCapable();
    }
}
