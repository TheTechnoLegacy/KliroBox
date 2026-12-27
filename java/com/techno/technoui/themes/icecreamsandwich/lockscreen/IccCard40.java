package com.techno.technoui.themes.icecreamsandwich.lockscreen;

import android.content.Context;
import android.telephony.TelephonyManager;

/** The constants of com.android.internal.telephony.IccCard that the lock screen uses. */
public final class IccCard40 {
    public enum State {
        UNKNOWN, ABSENT, PIN_REQUIRED, PUK_REQUIRED, NETWORK_LOCKED, READY, NOT_READY, PERM_DISABLED
    }

    static final String INTENT_KEY_ICC_STATE = "ss";
    static final String INTENT_VALUE_ICC_ABSENT = "ABSENT";
    static final String INTENT_VALUE_ICC_READY = "READY";
    static final String INTENT_VALUE_ICC_LOCKED = "LOCKED";
    static final String INTENT_VALUE_LOCKED_NETWORK = "NETWORK";
    static final String INTENT_KEY_LOCKED_REASON = "reason";
    static final String INTENT_VALUE_LOCKED_ON_PIN = "PIN";
    static final String INTENT_VALUE_LOCKED_ON_PUK = "PUK";
    static final String INTENT_VALUE_ABSENT_ON_PERM_DISABLED = "PERM_DISABLED";

    private IccCard40() {
    }

    /** Modern Android no longer sends a sticky SIM_STATE_CHANGED, so the initial state comes from TelephonyManager. */
    static State stateFromTelephony(Context c, State fallback) {
        try {
            TelephonyManager tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            switch (tm.getSimState()) {
                case TelephonyManager.SIM_STATE_ABSENT:
                    return State.ABSENT;
                case TelephonyManager.SIM_STATE_PIN_REQUIRED:
                    return State.PIN_REQUIRED;
                case TelephonyManager.SIM_STATE_PUK_REQUIRED:
                    return State.PUK_REQUIRED;
                case TelephonyManager.SIM_STATE_NETWORK_LOCKED:
                    return State.NETWORK_LOCKED;
                case TelephonyManager.SIM_STATE_READY:
                    return State.READY;
                case 6:
                    return State.NOT_READY;
                case 7:
                    return State.PERM_DISABLED;
                default:
                    return fallback;
            }
        } catch (Throwable t) {
            return fallback;
        }
    }
}
