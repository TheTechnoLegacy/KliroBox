package com.techno.technoui.themes.lollipop.statusbar;
import com.techno.technoui.themes.lollipop.L51Res;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.provider.Settings;
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.statusbar.ColorInd;

/** SignalClusterView (AOSP 5.1): wifi, mobile (signal + type), no-SIM, airplane. */
public class L51Signal extends LinearLayout {
    final ImageView wifi, mobile, type, noSims, airplane;
    final View wifiSpacer, airSpacer;
    final FrameLayout mobileCombo;
    final int endPad;

    boolean airplaneOn, wifiEnabled, wifiConnected, mobileActive, noSim, inService = true, dataConnected;
    int wifiLevel, mobileLevel, netType;
    TelephonyManager tm;
    boolean registered;

    public L51Signal(Context c) {
        super(c);
        setOrientation(HORIZONTAL);
        setGravity(Gravity.CENTER_VERTICAL);
        endPad = L51Res.dp(c, 7); // signal_cluster_battery_padding
        wifi = new ImageView(c);
        FrameLayout wifiCombo = new FrameLayout(c);
        wifiCombo.addView(wifi, new FrameLayout.LayoutParams(-2, -2));
        wifiSpacer = new View(c);
        mobile = new ImageView(c);
        type = new ImageView(c);
        mobileCombo = new FrameLayout(c);
        mobileCombo.addView(mobile, new FrameLayout.LayoutParams(-2, -2));
        mobileCombo.addView(type, new FrameLayout.LayoutParams(-2, -2));
        noSims = new ImageView(c);
        airSpacer = new View(c);
        airplane = new ImageView(c);
        int four = L51Res.dp(c, 4);
        addView(wifiCombo, new LayoutParams(-2, -2));
        addView(wifiSpacer, new LayoutParams(four, four));
        addView(mobileCombo, new LayoutParams(-2, -2));
        addView(noSims, new LayoutParams(-2, -2));
        addView(airSpacer, new LayoutParams(four, four));
        addView(airplane, new LayoutParams(-2, -2));
        noSims.setImageDrawable(L51Res.drawable(c, "stat_sys_no_sims"));
        airplane.setImageDrawable(L51Res.drawable(c, "stat_sys_airplane_mode"));
        tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
    }

    final BroadcastReceiver rx = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            refresh();
        }
    };

    final PhoneStateListener psl = new PhoneStateListener() {
        @Override
        public void onSignalStrengthsChanged(SignalStrength s) {
            int lvl = 0;
            try {
                lvl = (Integer) SignalStrength.class.getMethod("getLevel").invoke(s);
            } catch (Throwable t) {
                int asu = s.getGsmSignalStrength();
                lvl = asu <= 0 || asu == 99 ? 0 : asu >= 12 ? 4 : asu >= 8 ? 3 : asu >= 5 ? 2 : 1;
            }
            mobileLevel = Math.max(0, Math.min(4, lvl));
            refresh();
        }

        @Override
        public void onServiceStateChanged(ServiceState s) {
            inService = s.getState() == ServiceState.STATE_IN_SERVICE;
            refresh();
        }

        @Override
        public void onDataConnectionStateChanged(int state, int nt) {
            dataConnected = state == TelephonyManager.DATA_CONNECTED;
            netType = nt;
            refresh();
        }
    };

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
        f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.RSSI_CHANGED_ACTION);
        f.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
        f.addAction("android.intent.action.SIM_STATE_CHANGED");
        getContext().registerReceiver(rx, f);
        try {
            tm.listen(psl, PhoneStateListener.LISTEN_SIGNAL_STRENGTHS | PhoneStateListener.LISTEN_SERVICE_STATE
                    | PhoneStateListener.LISTEN_DATA_CONNECTION_STATE);
        } catch (Throwable t) {
            // no phone permission
        }
        registered = true;
        refresh();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            getContext().unregisterReceiver(rx);
            tm.listen(psl, PhoneStateListener.LISTEN_NONE);
        } catch (Throwable t) {
            // ignore
        }
        registered = false;
    }

    static int typeIcon(int nt) {
        return 0;
    }

    void refresh() {
        Context c = getContext();
        try {
            airplaneOn = Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) != 0;
            WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            wifiEnabled = wm.isWifiEnabled();
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            NetworkInfo wi = cm.getNetworkInfo(ConnectivityManager.TYPE_WIFI);
            wifiConnected = wi != null && wi.isConnected();
            NetworkInfo act = cm.getActiveNetworkInfo();
            mobileActive = act != null && act.isConnected() && act.getType() == ConnectivityManager.TYPE_MOBILE;
            if (wifiConnected) {
                WifiInfo info = wm.getConnectionInfo();
                wifiLevel = WifiManager.calculateSignalLevel(info.getRssi(), 5);
            }
            noSim = tm.getSimState() == TelephonyManager.SIM_STATE_ABSENT;
            if (netType == 0) {
                netType = tm.getNetworkType();
            }
        } catch (Throwable t) {
            // keep previous state
        }
        apply();
    }

    String dataIcon() {
        // "Mock Signal": show the chosen network type whatever the real one is
        String mock = IcsSettings.prefs(getContext()).getString("mock_signal", "default");
        if ("hplus".equals(mock)) {
            return "h"; // 5.1 has no H+ icon
        }
        if ("1x".equals(mock) || "g".equals(mock) || "e".equals(mock) || "3g".equals(mock)
                || "h".equals(mock) || "4g".equals(mock)) {
            return mock;
        }
        switch (netType) {
            case TelephonyManager.NETWORK_TYPE_GPRS:
                return "g";
            case TelephonyManager.NETWORK_TYPE_EDGE:
                return "e";
            case TelephonyManager.NETWORK_TYPE_CDMA:
            case TelephonyManager.NETWORK_TYPE_1xRTT:
                return "1x";
            case TelephonyManager.NETWORK_TYPE_UMTS:
            case TelephonyManager.NETWORK_TYPE_HSDPA:
            case TelephonyManager.NETWORK_TYPE_HSUPA:
            case TelephonyManager.NETWORK_TYPE_HSPA:
            case TelephonyManager.NETWORK_TYPE_HSPAP:
            case TelephonyManager.NETWORK_TYPE_EVDO_0:
            case TelephonyManager.NETWORK_TYPE_EVDO_A:
            case TelephonyManager.NETWORK_TYPE_EVDO_B:
            case TelephonyManager.NETWORK_TYPE_EHRPD:
                return "3g";
            case TelephonyManager.NETWORK_TYPE_LTE:
                return "lte";
            default:
                return null;
        }
    }

    void apply() {
        Context c = getContext();
        boolean wifiVisible = wifiEnabled && !airplaneOn || wifiConnected;
        if (wifiVisible) {
            String n = wifiConnected
                    ? "stat_sys_wifi_signal_" + wifiLevel + (!mobileActive || true ? "_fully" : "")
                    : "stat_sys_wifi_signal_null";
            wifi.setImageDrawable(L51Res.drawable(c, n));
        }
        wifi.setVisibility(wifiVisible ? VISIBLE : GONE);
        boolean mobVisible = !airplaneOn && !noSim;
        if (mobVisible) {
            if (!inService) {
                mobile.setImageDrawable(L51Res.drawable(c, "stat_sys_signal_null"));
            } else {
                mobile.setImageDrawable(L51Res.drawable(c, "stat_sys_signal_" + mobileLevel + (mobileActive ? "_fully" : "")));
            }
            boolean onWifi = wifiConnected && IcsSettings.prefs(c).getBoolean("data_icon_wifi", false);
            String t = ((dataConnected && mobileActive || onWifi) && inService) ? dataIcon() : null;
            if (t != null) {
                type.setImageDrawable(L51Res.drawable(c, "stat_sys_data_fully_connected_" + t));
                type.setVisibility(VISIBLE);
            } else {
                type.setVisibility(GONE);
            }
        }
        mobileCombo.setVisibility(mobVisible ? VISIBLE : GONE);
        noSims.setVisibility(noSim && !airplaneOn ? VISIBLE : GONE);
        airplane.setVisibility(airplaneOn ? VISIBLE : GONE);
        airSpacer.setVisibility(airplaneOn && wifiVisible ? VISIBLE : GONE);
        wifiSpacer.setVisibility(((mobVisible && type.getVisibility() == VISIBLE) || (noSim && !airplaneOn)) && wifiVisible
                ? VISIBLE : GONE);
        boolean any = noSim || wifiVisible || airplaneOn || mobVisible;
        setPaddingRelative(0, 0, any ? endPad : L51Res.dp(c, 3), 0);
        ColorInd.apply(c, mobile, type);
        ColorInd.apply(c, wifi, airplane);
    }
}
