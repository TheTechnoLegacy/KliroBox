package com.techno.technoui.themes.icsmr.systembar;


import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.drawable.Drawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiManager;
import android.os.BatteryManager;
import android.telephony.PhoneStateListener;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.widget.ImageView;
import android.widget.TextView;
import android.view.View;

/** Battery / Bluetooth / network state for the 4.1 tablet bar and panel. */
final class Jt41Status {
    final Context c;
    final java.util.ArrayList<Views> views = new java.util.ArrayList<Views>();
    int batLevel = -1;
    boolean charging, plugged;
    boolean btEnabled, btConnected;
    boolean wifi, wifiInet = true;
    int wifiLevel;
    boolean data, roaming, airplane, noService = true, validated = true;
    int sigLevel, netType; // netType: 0 none,1 g,2 e,3 3g,4 h,5 4g,6 1x
    int dir; // 0 none, 1 in, 2 out, 3 inout
    public String netText = "";
    TelephonyManager tm;
    boolean started;

    static class Views {
        ImageView bluetooth, wifi, mobile, type, airplane, battery;
        View wifiGroup, mobileGroup;
        TextView wifiText, mobileText, batText, networkText;
    }

    Jt41Status(Context ctx) {
        c = ctx;
    }

    Views bind(Views v) {
        views.add(v);
        refresh();
        return v;
    }

    public void unbind(Views v) {
        views.remove(v);
    }

    final BroadcastReceiver rx = new BroadcastReceiver() {
        @Override
        public void onReceive(Context ctx, Intent i) {
            String a = i.getAction();
            if (Intent.ACTION_BATTERY_CHANGED.equals(a)) {
                int lvl = i.getIntExtra(BatteryManager.EXTRA_LEVEL, 0);
                int scale = i.getIntExtra(BatteryManager.EXTRA_SCALE, 100);
                batLevel = scale > 0 ? lvl * 100 / scale : lvl;
                int st = i.getIntExtra(BatteryManager.EXTRA_STATUS, 0);
                plugged = i.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) != 0;
                charging = plugged && st != BatteryManager.BATTERY_STATUS_FULL || st == BatteryManager.BATTERY_STATUS_CHARGING;
            } else if (Intent.ACTION_AIRPLANE_MODE_CHANGED.equals(a)) {
                airplane = i.getBooleanExtra("state", false);
            }
            pollNetwork();
            refresh();
        }
    };

    public void start() {
        if (started) {
            return;
        }
        started = true;
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_BATTERY_CHANGED);
        f.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
        f.addAction("android.bluetooth.adapter.action.STATE_CHANGED");
        f.addAction("android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED");
        f.addAction(WifiManager.RSSI_CHANGED_ACTION);
        f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
        f.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
        try {
            c.registerReceiver(rx, f);
        } catch (Throwable t) {
            // ignore
        }
        try {
            tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            tm.listen(pl, PhoneStateListener.LISTEN_SIGNAL_STRENGTHS | PhoneStateListener.LISTEN_DATA_ACTIVITY
                    | PhoneStateListener.LISTEN_DATA_CONNECTION_STATE | PhoneStateListener.LISTEN_SERVICE_STATE);
        } catch (Throwable t) {
            tm = null;
        }
        pollNetwork();
    }

    public void stop() {
        if (!started) {
            return;
        }
        started = false;
        try {
            c.unregisterReceiver(rx);
        } catch (Throwable t) {
            // ignore
        }
        try {
            if (tm != null) {
                tm.listen(pl, PhoneStateListener.LISTEN_NONE);
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    final PhoneStateListener pl = new PhoneStateListener() {
        @Override
        public void onSignalStrengthsChanged(SignalStrength s) {
            sigLevel = s.getLevel();
            pollNetwork();
            refresh();
        }

        @Override
        public void onDataActivity(int d) {
            dir = d == TelephonyManager.DATA_ACTIVITY_IN ? 1 : d == TelephonyManager.DATA_ACTIVITY_OUT ? 2
                    : d == TelephonyManager.DATA_ACTIVITY_INOUT ? 3 : 0;
            refresh();
        }

        @Override
        public void onDataConnectionStateChanged(int s, int nt) {
            pollNetwork();
            refresh();
        }

        @Override
        public void onServiceStateChanged(android.telephony.ServiceState ss) {
            noService = ss.getState() != android.telephony.ServiceState.STATE_IN_SERVICE;
            roaming = ss.getRoaming();
            pollNetwork();
            refresh();
        }
    };

    void pollNetwork() {
        try {
            BluetoothAdapterState();
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            NetworkInfo ni = cm.getActiveNetworkInfo();
            wifi = ni != null && ni.getType() == ConnectivityManager.TYPE_WIFI && ni.isConnected();
            data = ni != null && ni.getType() == ConnectivityManager.TYPE_MOBILE && ni.isConnected();
            if (wifi) {
                WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
                int rssi = wm.getConnectionInfo().getRssi();
                wifiLevel = WifiManager.calculateSignalLevel(rssi, 5);
                netText = wm.getConnectionInfo().getSSID().replace("\"", "");
            } else if (data && tm != null) {
                netText = tm.getNetworkOperatorName();
                int t = tm.getNetworkType();
                switch (t) {
                    case TelephonyManager.NETWORK_TYPE_GPRS:
                        netType = 1;
                        break;
                    case TelephonyManager.NETWORK_TYPE_EDGE:
                        netType = 2;
                        break;
                    case TelephonyManager.NETWORK_TYPE_UMTS:
                    case TelephonyManager.NETWORK_TYPE_EVDO_0:
                    case TelephonyManager.NETWORK_TYPE_EVDO_A:
                        netType = 3;
                        break;
                    case TelephonyManager.NETWORK_TYPE_HSDPA:
                    case TelephonyManager.NETWORK_TYPE_HSUPA:
                    case TelephonyManager.NETWORK_TYPE_HSPA:
                    case TelephonyManager.NETWORK_TYPE_HSPAP:
                        netType = 4;
                        break;
                    case TelephonyManager.NETWORK_TYPE_LTE:
                        netType = 5;
                        break;
                    case TelephonyManager.NETWORK_TYPE_CDMA:
                        netType = 6;
                        break;
                    default:
                        netType = 3;
                }
            } else {
                netText = tm != null && !airplane ? tm.getNetworkOperatorName() : "";
                netType = 0;
            }
        } catch (Throwable t) {
            // missing permission: keep previous state
        }
    }

    @SuppressWarnings("MissingPermission")
    void BluetoothAdapterState() {
        try {
            android.bluetooth.BluetoothAdapter a = android.bluetooth.BluetoothAdapter.getDefaultAdapter();
            btEnabled = a != null && a.isEnabled();
            btConnected = a != null && a.getProfileConnectionState(android.bluetooth.BluetoothProfile.HEADSET)
                    == android.bluetooth.BluetoothProfile.STATE_CONNECTED;
        } catch (Throwable t) {
            btEnabled = false;
        }
    }

    boolean isAirplane() {
        try {
            return android.provider.Settings.Global.getInt(c.getContentResolver(), "airplane_mode_on", 0) != 0;
        } catch (Throwable t) {
            return false;
        }
    }

    void refresh() {
        airplane = isAirplane();
        for (Views v : views) {
            apply(v);
        }
    }

    private Drawable d(String n) {
        return Jt41R.d(c, n);
    }

    private static void show(View v, boolean on) {
        if (v != null) {
            v.setVisibility(on ? View.VISIBLE : View.GONE);
        }
    }

    /** SignalClusterView.apply(), plus the battery and Bluetooth icon views. */
    private void apply(Views v) {
        if (v.battery != null && batLevel >= 0) {
            Drawable d = d(charging ? "stat_sys_battery_charge" : "stat_sys_battery");
            if (d != null) {
                d.setLevel(batLevel);
                v.battery.setImageDrawable(d);
            }
        }
        if (v.batText != null && batLevel >= 0) {
            v.batText.setText(batLevel + "%");
        }
        if (v.bluetooth != null) {
            if (btEnabled) {
                v.bluetooth.setImageDrawable(d(btConnected ? "stat_sys_data_bluetooth_connected"
                        : "stat_sys_data_bluetooth"));
            }
            show(v.bluetooth, btEnabled);
        }
        boolean mobileOk = tm != null && tm.getSimState() != TelephonyManager.SIM_STATE_ABSENT;
        show(v.wifiGroup, wifi);
        show(v.mobileGroup, mobileOk && !airplane);
        show(v.airplane, airplane);
        if (wifi && v.wifi != null) {
            v.wifi.setImageDrawable(d("stat_sys_wifi_signal_" + Math.min(4, Math.max(0, wifiLevel))
                    + (wifiLevel > 0 ? "_fully" : "")));
        }
        if (airplane && v.airplane != null) {
            v.airplane.setImageDrawable(d("stat_sys_signal_flightmode"));
        }
        if (mobileOk && !airplane && v.mobile != null) {
            Drawable sig = noService ? d("stat_sys_signal_null")
                    : d("stat_sys_signal_" + Math.min(4, sigLevel) + (data ? "_fully" : ""));
            v.mobile.setImageDrawable(sig);
            Drawable type = null;
            String[] t = {"", "g", "e", "3g", "h", "4g", "1x"};
            if (data && !wifi && netType > 0) {
                type = d("stat_sys_data_fully_connected_" + t[netType]);
                if (type == null) {
                    type = d("stat_sys_data_connected_" + t[netType]);
                }
            }
            if (v.type != null) {
                v.type.setImageDrawable(type);
            }
        }
        if (v.wifiText != null) {
            v.wifiText.setText(wifi ? netText : "");
            show(v.wifiText, wifi);
        }
        if (v.mobileText != null) {
            String op = "";
            try {
                op = mobileOk && !airplane ? tm.getNetworkOperatorName() : "";
            } catch (Throwable t) {
                // ignore
            }
            v.mobileText.setText(op);
            show(v.mobileText, op.length() > 0);
        }
    }
}
