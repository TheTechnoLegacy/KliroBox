package com.techno.technoui.themes.eclair.statusbar;

import android.app.AlarmManager;
import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.graphics.drawable.AnimationDrawable;
import android.media.AudioManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.provider.Settings;
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.format.DateFormat;
import android.text.style.RelativeSizeSpan;
import android.view.View;
import android.widget.TextView;
import com.techno.technoui.themes.common.ClassicEra;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.statusbar.ColorInd;
import com.techno.technoui.themes.common.statusbar.MockSignal;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * Port of com.android.server.status.StatusBarPolicy (Android 2.2): which system icon shows when.
 * The icons are added left to right, i.e. status_bar_icon_order reversed, so the clock ends up last.
 */
final class StatusBarPolicy {
    private final Context context;
    private final TelephonyManager phone;
    private final WifiManager wifi;
    private final ConnectivityManager connectivity;
    private final boolean hasTelephony;

    final StatusBarIcon gps;
    final StatusBarIcon bluetooth;
    final StatusBarIcon wifiIcon;
    final StatusBarIcon volume;
    final StatusBarIcon data;
    final StatusBarIcon phoneSignal;
    final StatusBarIcon battery;
    final StatusBarIcon alarm;
    final TextView clock;

    private ServiceState serviceState;
    private SignalStrength signalStrength;
    private int dataActivity;
    private int dataState;
    private boolean bluetoothConnected;
    private int batteryKey = -1;
    private boolean listening;

    StatusBarPolicy(Context context, StatusBarIcon gps, StatusBarIcon bluetooth, StatusBarIcon wifiIcon,
            StatusBarIcon volume, StatusBarIcon data, StatusBarIcon phoneSignal, StatusBarIcon battery,
            StatusBarIcon alarm, TextView clock) {
        this.context = context;
        this.gps = gps;
        this.bluetooth = bluetooth;
        this.wifiIcon = wifiIcon;
        this.volume = volume;
        this.data = data;
        this.phoneSignal = phoneSignal;
        this.battery = battery;
        this.alarm = alarm;
        this.clock = clock;
        phone = (TelephonyManager) context.getSystemService(Context.TELEPHONY_SERVICE);
        wifi = (WifiManager) context.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
        connectivity = (ConnectivityManager) context.getSystemService(Context.CONNECTIVITY_SERVICE);
        hasTelephony = context.getPackageManager().hasSystemFeature(PackageManager.FEATURE_TELEPHONY);
        gps.view.setVisibility(View.GONE);
        bluetooth.view.setVisibility(View.GONE);
        wifiIcon.view.setVisibility(View.GONE);
        volume.view.setVisibility(View.GONE);
        data.view.setVisibility(View.GONE);
        phoneSignal.view.setVisibility(hasTelephony ? View.VISIBLE : View.GONE);
        alarm.view.setVisibility(View.GONE);
        phoneSignal.setImageResource(res("stat_sys_signal_null"));
        battery.setImageResource(res("stat_sys_battery_unknown"));
        alarm.setImageResource(res("stat_notify_alarm"));
    }

    private int res(String name) {
        return context.getResources().getIdentifier("sb_" + name, "drawable", context.getPackageName());
    }

    void start() {
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_TIME_TICK);
        filter.addAction(Intent.ACTION_TIME_CHANGED);
        filter.addAction(Intent.ACTION_CONFIGURATION_CHANGED);
        filter.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        filter.addAction(Intent.ACTION_BATTERY_CHANGED);
        filter.addAction("android.app.action.NEXT_ALARM_CLOCK_CHANGED");
        filter.addAction(AudioManager.RINGER_MODE_CHANGED_ACTION);
        filter.addAction(AudioManager.VIBRATE_SETTING_CHANGED_ACTION);
        filter.addAction(BluetoothAdapter.ACTION_STATE_CHANGED);
        filter.addAction(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED);
        filter.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
        filter.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
        filter.addAction(WifiManager.RSSI_CHANGED_ACTION);
        filter.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
        filter.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
        filter.addAction("android.intent.action.SIM_STATE_CHANGED");
        filter.addAction("android.location.GPS_ENABLED_CHANGE");
        filter.addAction("android.location.GPS_FIX_CHANGE");
        context.registerReceiver(receiver, filter);
        int activity = PhoneStateListener.LISTEN_DATA_CONNECTION_STATE | PhoneStateListener.LISTEN_DATA_ACTIVITY
                | PhoneStateListener.LISTEN_SIGNAL_STRENGTHS;
        // some of these need permissions that may not be granted: fall back to fewer
        for (int events : new int[] {activity | PhoneStateListener.LISTEN_SERVICE_STATE, activity,
                PhoneStateListener.LISTEN_SIGNAL_STRENGTHS}) {
            try {
                phone.listen(phoneListener, events);
                break;
            } catch (Exception e) {
                // try the next set
            }
        }
        listening = true;
        updateClock();
        updateAlarm();
        updateVolume();
        updateBluetooth();
        updateWifi();
        updateSignalStrength();
        updateDataIcon();
    }

    void stop() {
        if (!listening) {
            return;
        }
        listening = false;
        try {
            context.unregisterReceiver(receiver);
        } catch (IllegalArgumentException e) {
            // not registered
        }
        try {
            phone.listen(phoneListener, PhoneStateListener.LISTEN_NONE);
        } catch (Exception e) {
            // no phone permission
        }
    }

    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent intent) {
            String action = intent.getAction();
            if (Intent.ACTION_TIME_TICK.equals(action) || Intent.ACTION_TIME_CHANGED.equals(action)
                    || Intent.ACTION_CONFIGURATION_CHANGED.equals(action)
                    || Intent.ACTION_TIMEZONE_CHANGED.equals(action)) {
                updateClock();
                if (Intent.ACTION_CONFIGURATION_CHANGED.equals(action)) {
                    refresh();
                }
            } else if (Intent.ACTION_BATTERY_CHANGED.equals(action)) {
                updateBattery(intent);
                refresh();
            } else if ("android.app.action.NEXT_ALARM_CLOCK_CHANGED".equals(action)) {
                updateAlarm();
            } else if (AudioManager.RINGER_MODE_CHANGED_ACTION.equals(action)
                    || AudioManager.VIBRATE_SETTING_CHANGED_ACTION.equals(action)) {
                updateVolume();
            } else if (BluetoothAdapter.ACTION_STATE_CHANGED.equals(action)) {
                bluetoothConnected = false;
                updateBluetooth();
            } else if (BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED.equals(action)) {
                bluetoothConnected = intent.getIntExtra(BluetoothAdapter.EXTRA_CONNECTION_STATE, 0)
                        == BluetoothAdapter.STATE_CONNECTED;
                updateBluetooth();
            } else if ("android.location.GPS_ENABLED_CHANGE".equals(action)
                    || "android.location.GPS_FIX_CHANGE".equals(action)) {
                updateGps(intent);
            } else {
                updateWifi();
                updateSignalStrength();
                updateDataIcon();
            }
        }
    };

    /** settings (mock signal, coloured indicators, data icon on Wi-Fi) may have changed */
    private void refresh() {
        updateWifi();
        updateSignalStrength();
        updateDataIcon();
    }

    private final PhoneStateListener phoneListener = new PhoneStateListener() {
        @Override
        public void onSignalStrengthsChanged(SignalStrength s) {
            signalStrength = s;
            updateSignalStrength();
        }

        @Override
        public void onServiceStateChanged(ServiceState state) {
            serviceState = state;
            updateSignalStrength();
            updateDataIcon();
        }

        @Override
        public void onDataConnectionStateChanged(int state, int networkType) {
            dataState = state;
            updateDataIcon();
        }

        @Override
        public void onDataActivity(int direction) {
            dataActivity = direction;
            updateDataIcon();
        }
    };

    // ---- clock: getSmallTime(), with a small AM/PM ----

    void updateClock() {
        String format = DateFormat.is24HourFormat(context) ? "H:mm" : "h:mm a";
        String result = new SimpleDateFormat(format).format(new Date());
        int a = DateFormat.is24HourFormat(context) ? -1 : result.lastIndexOf(' ');
        if (a >= 0) {
            SpannableStringBuilder formatted = new SpannableStringBuilder(result);
            formatted.setSpan(new RelativeSizeSpan(0.7f), a, result.length(), Spanned.SPAN_EXCLUSIVE_INCLUSIVE);
            clock.setText(formatted);
        } else {
            clock.setText(result);
        }
    }

    // ---- battery: the stat_sys_battery and stat_sys_battery_charge level lists ----

    private static int step(int level) {
        return level <= 4 ? 0 : level <= 14 ? 1 : level <= 29 ? 2 : level <= 49 ? 3
                : level <= 69 ? 4 : level <= 89 ? 5 : 6;
    }

    private void updateBattery(Intent intent) {
        int level = intent.getIntExtra("level", 0) * 100 / Math.max(1, intent.getIntExtra("scale", 100));
        boolean charging = intent.getIntExtra("status", 0) == 2;
        int key;
        if (charging) {
            // maxLevel 14, 29, 49, 69, 89, 100
            int first = level <= 14 ? 0 : level <= 29 ? 1 : level <= 49 ? 2 : level <= 69 ? 3 : level <= 89 ? 4 : 5;
            key = 10 + first;
            if (key == batteryKey) {
                return;
            }
            AnimationDrawable anim = new AnimationDrawable();
            for (int i = first; i <= 5; i++) {
                anim.addFrame(context.getDrawable(res("stat_sys_battery_charge_anim" + i)),
                        i == first && first < 5 ? 2000 : 1000);
            }
            anim.setOneShot(false);
            battery.setImageDrawable(anim);
            anim.start();
        } else {
            key = step(level);
            if (key == batteryKey) {
                return;
            }
            int[] art = {0, 10, 20, 40, 60, 80, 100};
            battery.setImageDrawable(context.getDrawable(res("stat_sys_battery_" + art[key])));
        }
        batteryKey = key;
    }

    private void updateAlarm() {
        AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        alarm.view.setVisibility(am.getNextAlarmClock() != null ? View.VISIBLE : View.GONE);
    }

    private void updateVolume() {
        AudioManager audio = (AudioManager) context.getSystemService(Context.AUDIO_SERVICE);
        final int mode = audio.getRingerMode();
        final boolean visible = mode == AudioManager.RINGER_MODE_SILENT || mode == AudioManager.RINGER_MODE_VIBRATE;
        if (visible) {
            volume.setImageResource(res(mode == AudioManager.RINGER_MODE_VIBRATE
                    ? "stat_sys_ringer_vibrate" : "stat_sys_ringer_silent"));
        }
        volume.view.setVisibility(visible ? View.VISIBLE : View.GONE);
    }

    private void updateBluetooth() {
        boolean enabled = false;
        try {
            BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            enabled = adapter != null && adapter.getState() == BluetoothAdapter.STATE_ON;
            if (enabled) {
                // headset (1) or A2DP (2) connected
                bluetoothConnected |= adapter.getProfileConnectionState(1) == 2
                        || adapter.getProfileConnectionState(2) == 2;
            }
        } catch (SecurityException e) {
            // no bluetooth permission
        }
        bluetooth.setImageResource(res(bluetoothConnected
                ? "stat_sys_data_bluetooth_connected" : "stat_sys_data_bluetooth"));
        bluetooth.view.setVisibility(enabled ? View.VISIBLE : View.GONE);
    }

    private boolean wifiConnected() {
        try {
            NetworkInfo info = connectivity.getActiveNetworkInfo();
            return info != null && info.isConnected() && info.getType() == ConnectivityManager.TYPE_WIFI;
        } catch (Exception e) {
            return false;
        }
    }

    /** shown only when connected; sWifiSignalImages = wifi_signal_1..4 */
    private void updateWifi() {
        if (!wifiConnected()) {
            wifiIcon.view.setVisibility(View.GONE);
            return;
        }
        int level = 0;
        try {
            WifiInfo info = wifi.getConnectionInfo();
            level = WifiManager.calculateSignalLevel(info.getRssi(), 4);
        } catch (Exception e) {
            // keep level 0
        }
        wifiIcon.setImageResource(res("stat_sys_wifi_signal_" + (level + 1)));
        wifiIcon.view.setVisibility(View.VISIBLE);
    }

    private void updateGps(Intent intent) {
        boolean enabled = intent.getBooleanExtra("enabled", false);
        if ("android.location.GPS_FIX_CHANGE".equals(intent.getAction()) && enabled) {
            gps.setImageResource(res("stat_sys_gps_on"));
            gps.view.setVisibility(View.VISIBLE);
        } else if ("android.location.GPS_ENABLED_CHANGE".equals(intent.getAction()) && !enabled) {
            gps.view.setVisibility(View.GONE);
        } else {
            // stat_sys_gps_acquiring_anim
            AnimationDrawable anim = new AnimationDrawable();
            anim.addFrame(context.getDrawable(res("stat_sys_gps_acquiring")), 500);
            anim.addFrame(context.getDrawable(res("stat_sys_gps_on")), 500);
            anim.setOneShot(false);
            gps.setImageDrawable(anim);
            anim.start();
            gps.view.setVisibility(View.VISIBLE);
        }
    }

    private boolean airplane() {
        return Settings.Global.getInt(context.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) == 1;
    }

    private boolean hasService() {
        if (airplane()) {
            return false;
        }
        if (serviceState == null) {
            return true;
        }
        int s = serviceState.getState();
        return s != ServiceState.STATE_OUT_OF_SERVICE && s != ServiceState.STATE_POWER_OFF;
    }

    private int signalLevel() {
        SignalStrength s = signalStrength;
        if (s == null) {
            return 0;
        }
        try {
            int level = (Integer) SignalStrength.class.getMethod("getLevel").invoke(s);
            return Math.max(0, Math.min(4, level));
        } catch (Exception e) {
            // StatusBarPolicy's own asu thresholds
            int asu = s.getGsmSignalStrength();
            return asu <= 2 || asu == 99 ? 0 : asu >= 12 ? 4 : asu >= 8 ? 3 : asu >= 5 ? 2 : 1;
        }
    }

    private void updateSignalStrength() {
        if (!hasTelephony) {
            return;
        }
        if (airplane()) {
            phoneSignal.setImageResource(res("stat_sys_signal_flightmode"));
        } else if (!hasService() || phone.getSimState() != TelephonyManager.SIM_STATE_READY) {
            phoneSignal.setImageResource(res("stat_sys_signal_null"));
        } else {
            String list = phone.isNetworkRoaming() ? "stat_sys_r_signal_" : "stat_sys_signal_";
            phoneSignal.setImageResource(res(list + signalLevel()));
        }
        tint();
    }

    /** updateDataNetType(); "4g" is only reachable through the mock signal setting */
    private String netType() {
        int real = 0;
        try {
            real = phone.getNetworkType();
        } catch (Exception e) {
            // no phone permission
        }
        int type = MockSignal.type(context, real);
        boolean era2 = "20".equals(android.preference.PreferenceManager
                .getDefaultSharedPreferences(context).getString("classic_era", "20"));
        boolean mocked = type != real;
        switch (type) {
            case TelephonyManager.NETWORK_TYPE_EDGE:
                return "e";
            case TelephonyManager.NETWORK_TYPE_UMTS:
            case TelephonyManager.NETWORK_TYPE_EVDO_0:
            case TelephonyManager.NETWORK_TYPE_EVDO_A:
            case 12: // EVDO_B
            case 14: // EHRPD
                return "3g";
            case TelephonyManager.NETWORK_TYPE_HSDPA:
            case TelephonyManager.NETWORK_TYPE_HSUPA:
            case TelephonyManager.NETWORK_TYPE_HSPA:
            case 15: // HSPA+
                return era2 ? "h" : "3g";
            case TelephonyManager.NETWORK_TYPE_CDMA:
            case TelephonyManager.NETWORK_TYPE_1xRTT:
                return "1x";
            case 13: // LTE did not exist yet: the fastest icon of the time
                return mocked ? "4g" : era2 ? "h" : "3g";
            case 20: // NR
                return era2 ? "h" : "3g";
            default:
                return "g";
        }
    }

    private boolean dataOnWifi() {
        SharedPreferences p = IcsSettings.prefs(context);
        return p.getBoolean("data_icon_wifi", false) && wifiConnected();
    }

    private void updateDataIcon() {
        if (!hasTelephony) {
            return;
        }
        int sim = phone.getSimState();
        boolean visible = true;
        if (airplane()) {
            visible = false;
        } else if (sim == TelephonyManager.SIM_STATE_READY || sim == TelephonyManager.SIM_STATE_UNKNOWN) {
            try {
                dataState = phone.getDataState();
            } catch (Exception e) {
                // keep the listener's value
            }
            if (hasService() && (dataState == TelephonyManager.DATA_CONNECTED || dataOnWifi())) {
                String type = netType();
                if ("4g".equals(type)) {
                    data.setImageResource(context.getResources().getIdentifier(
                            "fy_stat_sys_data_fully_connected_4g", "drawable", context.getPackageName()));
                } else {
                    String activity = dataActivity == TelephonyManager.DATA_ACTIVITY_IN ? "in_"
                            : dataActivity == TelephonyManager.DATA_ACTIVITY_OUT ? "out_"
                            : dataActivity == TelephonyManager.DATA_ACTIVITY_INOUT ? "inandout_" : "connected_";
                    data.setImageResource(res("stat_sys_data_" + activity + type));
                }
            } else {
                visible = false;
            }
        } else {
            data.setImageResource(res("stat_sys_no_sim"));
        }
        data.view.setVisibility(visible ? View.VISIBLE : View.GONE);
        tint();
    }

    private void tint() {
        ColorInd.apply(context, phoneSignal.image, data.image);
    }
}
