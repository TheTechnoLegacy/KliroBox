package com.techno.technoui.p51;

import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.hardware.camera2.CameraManager;
import android.location.LocationManager;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.telephony.TelephonyManager;

import com.techno.technoui.p51.qs.QSTile;
import com.techno.technoui.p51.qs.QSTileView;
import com.techno.technoui.p51.qs.SignalTileView;
import com.techno.technoui.p51.statusbar.phone.QSTileHost;

/** The default tile set of 5.1 ("wifi,bt,inversion,cell,airplane,rotation,flashlight,location,cast,hotspot"). */
final class P51Tiles {
    static boolean torch;

    static void addAll(QSTileHost h) {
        h.add(new Wifi(h));
        h.add(new Bool(h, "bt"));
        h.add(new Bool(h, "inversion"));
        h.add(new Cell(h));
        h.add(new Bool(h, "airplane"));
        h.add(new Bool(h, "rotation"));
        h.add(new Bool(h, "flashlight"));
        h.add(new Bool(h, "location"));
        h.add(new Bool(h, "cast"));
        h.add(new Bool(h, "hotspot"));
    }

    /** Shared listening: a broadcast receiver plus a settings observer. */
    static final class Watch {
        final Context c;
        final Runnable changed;
        boolean on;
        final BroadcastReceiver rx = new BroadcastReceiver() {
            @Override
            public void onReceive(Context x, Intent i) {
                changed.run();
            }
        };
        final ContentObserver obs = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean self) {
                changed.run();
            }
        };

        Watch(Context c, Runnable changed) {
            this.c = c;
            this.changed = changed;
        }

        void set(boolean listen) {
            if (listen == on) {
                return;
            }
            on = listen;
            try {
                if (listen) {
                    IntentFilter f = new IntentFilter();
                    f.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
                    f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
                    f.addAction(WifiManager.RSSI_CHANGED_ACTION);
                    f.addAction(BluetoothAdapter.ACTION_STATE_CHANGED);
                    f.addAction(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED);
                    f.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
                    f.addAction("android.location.MODE_CHANGED");
                    f.addAction("android.location.PROVIDERS_CHANGED");
                    c.registerReceiver(rx, f);
                    c.getContentResolver().registerContentObserver(Settings.System.CONTENT_URI, true, obs);
                    c.getContentResolver().registerContentObserver(Settings.Secure.CONTENT_URI, true, obs);
                    changed.run();
                } else {
                    c.unregisterReceiver(rx);
                    c.getContentResolver().unregisterContentObserver(obs);
                }
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    static void settings(QSTile.Host h, String action) {
        h.startSettingsActivity(new Intent(action));
    }

    static boolean airplane(Context c) {
        return Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) != 0;
    }

    static final class Wifi extends QSTile<QSTile.SignalState> {
        final Watch watch;

        Wifi(Host h) {
            super(h);
            watch = new Watch(mContext, new Runnable() {
                @Override
                public void run() {
                    refreshState();
                }
            });
        }

        @Override
        public boolean supportsDualTargets() {
            return true;
        }

        @Override
        public QSTileView createTileView(Context c) {
            return new SignalTileView(c);
        }

        @Override
        protected SignalState newTileState() {
            return new SignalState();
        }

        @Override
        public void setListening(boolean listening) {
            watch.set(listening);
        }

        WifiManager wm() {
            return (WifiManager) mContext.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
        }

        @Override
        protected void handleClick() {
            if (!wm().setWifiEnabled(!wm().isWifiEnabled())) {
                settings(mHost, Settings.ACTION_WIFI_SETTINGS);
            }
            refreshState();
        }

        @Override
        protected void handleSecondaryClick() {
            settings(mHost, Settings.ACTION_WIFI_SETTINGS);
        }

        @Override
        protected void handleLongClick() {
            settings(mHost, Settings.ACTION_WIFI_SETTINGS);
        }

        @Override
        protected void handleUpdateState(SignalState s, Object arg) {
            s.visible = true;
            s.filter = true;
            String label = mContext.getString(R.string.quick_settings_wifi_label);
            int icon = R.drawable.ic_qs_wifi_no_network;
            boolean on = false, connected = false;
            try {
                on = wm().isWifiEnabled();
                WifiInfo wi = wm().getConnectionInfo();
                connected = on && wi != null && wi.getNetworkId() != -1;
                if (!on) {
                    icon = R.drawable.ic_qs_wifi_disabled;
                } else if (connected) {
                    int[] full = {R.drawable.ic_qs_wifi_full_0, R.drawable.ic_qs_wifi_full_1, R.drawable.ic_qs_wifi_full_2,
                            R.drawable.ic_qs_wifi_full_3, R.drawable.ic_qs_wifi_full_4};
                    icon = full[WifiManager.calculateSignalLevel(wi.getRssi(), 5)];
                    String ssid = wi.getSSID();
                    if (ssid != null && ssid.length() > 1 && ssid.startsWith("\"")) {
                        ssid = ssid.substring(1, ssid.length() - 1);
                    }
                    if (ssid != null && !ssid.contains("unknown")) {
                        label = ssid;
                    }
                }
            } catch (Throwable t) {
                // no access
            }
            s.enabled = on;
            s.connected = connected;
            s.icon = ResourceIcon.get(icon);
            s.label = label;
            s.contentDescription = label;
            s.dualLabelContentDescription = label;
        }
    }

    static final class Cell extends QSTile<QSTile.SignalState> {
        final Watch watch;

        Cell(Host h) {
            super(h);
            watch = new Watch(mContext, new Runnable() {
                @Override
                public void run() {
                    refreshState();
                }
            });
        }

        @Override
        public QSTileView createTileView(Context c) {
            return new SignalTileView(c);
        }

        @Override
        protected SignalState newTileState() {
            return new SignalState();
        }

        @Override
        public void setListening(boolean listening) {
            watch.set(listening);
        }

        @Override
        protected void handleClick() {
            settings(mHost, Settings.ACTION_DATA_ROAMING_SETTINGS);
        }

        @Override
        protected void handleLongClick() {
            handleClick();
        }

        @Override
        protected void handleUpdateState(SignalState s, Object arg) {
            s.visible = true;
            s.filter = true;
            String label = mContext.getString(R.string.quick_settings_rssi_emergency_only);
            int icon = R.drawable.ic_qs_signal_disabled;
            try {
                TelephonyManager tm = (TelephonyManager) mContext.getSystemService(Context.TELEPHONY_SERVICE);
                if (tm.getSimState() == TelephonyManager.SIM_STATE_ABSENT || airplane(mContext)) {
                    icon = R.drawable.ic_qs_signal_no_signal;
                } else {
                    icon = R.drawable.ic_qs_signal_full_4;
                    String op = tm.getNetworkOperatorName();
                    if (op != null && op.length() > 0) {
                        label = op;
                    }
                }
            } catch (Throwable t) {
                // no access
            }
            s.icon = ResourceIcon.get(icon);
            s.label = label;
            s.contentDescription = label;
            s.dualLabelContentDescription = label;
        }
    }

    static final class Bool extends QSTile<QSTile.BooleanState> {
        final String id;
        final Watch watch;

        Bool(Host h, String id) {
            super(h);
            this.id = id;
            watch = new Watch(mContext, new Runnable() {
                @Override
                public void run() {
                    refreshState();
                }
            });
        }

        @Override
        public boolean supportsDualTargets() {
            return "bt".equals(id);
        }

        @Override
        protected BooleanState newTileState() {
            return new BooleanState();
        }

        @Override
        public void setListening(boolean listening) {
            watch.set(listening);
        }

        @Override
        protected void handleClick() {
            Context c = mContext;
            try {
                if ("bt".equals(id)) {
                    BluetoothAdapter ba = BluetoothAdapter.getDefaultAdapter();
                    if (ba == null || !(ba.isEnabled() ? ba.disable() : ba.enable())) {
                        settings(mHost, Settings.ACTION_BLUETOOTH_SETTINGS);
                    }
                } else if ("inversion".equals(id)) {
                    boolean inv = Settings.Secure.getInt(c.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
                    try {
                        Settings.Secure.putInt(c.getContentResolver(), "accessibility_display_inversion_enabled", inv ? 0 : 1);
                    } catch (Throwable t) {
                        settings(mHost, Settings.ACTION_ACCESSIBILITY_SETTINGS);
                    }
                } else if ("airplane".equals(id)) {
                    boolean air = airplane(c);
                    try {
                        Settings.Global.putInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, air ? 0 : 1);
                        c.sendBroadcast(new Intent(Intent.ACTION_AIRPLANE_MODE_CHANGED).putExtra("state", !air));
                    } catch (Throwable t) {
                        settings(mHost, Settings.ACTION_AIRPLANE_MODE_SETTINGS);
                    }
                } else if ("rotation".equals(id)) {
                    boolean auto = Settings.System.getInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, 1) != 0;
                    try {
                        Settings.System.putInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, auto ? 0 : 1);
                    } catch (Throwable t) {
                        settings(mHost, Settings.ACTION_DISPLAY_SETTINGS);
                    }
                } else if ("flashlight".equals(id)) {
                    CameraManager cm = (CameraManager) c.getSystemService(Context.CAMERA_SERVICE);
                    cm.setTorchMode(cm.getCameraIdList()[0], !torch);
                    torch = !torch;
                } else {
                    handleLongClick();
                }
            } catch (Throwable t) {
                torch = false;
            }
            refreshState();
        }

        @Override
        protected void handleSecondaryClick() {
            handleLongClick();
        }

        @Override
        protected void handleLongClick() {
            String a = "bt".equals(id) ? Settings.ACTION_BLUETOOTH_SETTINGS
                    : "airplane".equals(id) ? Settings.ACTION_AIRPLANE_MODE_SETTINGS
                    : "location".equals(id) ? Settings.ACTION_LOCATION_SOURCE_SETTINGS
                    : "rotation".equals(id) ? Settings.ACTION_DISPLAY_SETTINGS
                    : "cast".equals(id) ? "android.settings.CAST_SETTINGS"
                    : "hotspot".equals(id) ? "android.settings.TETHER_SETTINGS"
                    : "inversion".equals(id) ? Settings.ACTION_ACCESSIBILITY_SETTINGS : null;
            if (a != null) {
                settings(mHost, a);
            }
        }

        @Override
        protected void handleUpdateState(BooleanState s, Object arg) {
            Context c = mContext;
            s.visible = true;
            boolean v = false;
            int icon = 0, label = 0;
            String text = null;
            try {
                if ("bt".equals(id)) {
                    BluetoothAdapter ba = BluetoothAdapter.getDefaultAdapter();
                    v = ba != null && ba.isEnabled();
                    label = R.string.quick_settings_bluetooth_label;
                    icon = R.drawable.ic_qs_bluetooth_off;
                    if (v) {
                        boolean conn = ba.getProfileConnectionState(android.bluetooth.BluetoothProfile.HEADSET) == 2
                                || ba.getProfileConnectionState(android.bluetooth.BluetoothProfile.A2DP) == 2;
                        icon = conn ? R.drawable.ic_qs_bluetooth_connected : R.drawable.ic_qs_bluetooth_on;
                    }
                } else if ("inversion".equals(id)) {
                    v = Settings.Secure.getInt(c.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
                    label = R.string.quick_settings_inversion_label;
                    icon = v ? R.drawable.ic_invert_colors_enable : R.drawable.ic_invert_colors_disable;
                } else if ("airplane".equals(id)) {
                    v = airplane(c);
                    label = R.string.quick_settings_airplane_mode_label;
                    icon = v ? R.drawable.ic_signal_airplane_enable : R.drawable.ic_signal_airplane_disable;
                } else if ("rotation".equals(id)) {
                    v = Settings.System.getInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, 1) != 0;
                    label = v ? R.string.quick_settings_rotation_unlocked_label : R.string.quick_settings_rotation_locked_portrait_label;
                    icon = v ? R.drawable.ic_portrait_to_auto_rotate : R.drawable.ic_portrait_from_auto_rotate;
                } else if ("flashlight".equals(id)) {
                    v = torch;
                    label = R.string.quick_settings_flashlight_label;
                    icon = v ? R.drawable.ic_signal_flashlight_enable : R.drawable.ic_signal_flashlight_disable;
                } else if ("location".equals(id)) {
                    LocationManager lm = (LocationManager) c.getSystemService(Context.LOCATION_SERVICE);
                    v = lm.isProviderEnabled(LocationManager.GPS_PROVIDER) || lm.isProviderEnabled(LocationManager.NETWORK_PROVIDER);
                    label = R.string.quick_settings_location_label;
                    icon = v ? R.drawable.ic_signal_location_enable : R.drawable.ic_signal_location_disable;
                } else if ("cast".equals(id)) {
                    label = R.string.quick_settings_cast_title;
                    icon = R.drawable.ic_qs_cast_off;
                } else {
                    label = R.string.quick_settings_hotspot_label;
                    icon = R.drawable.ic_hotspot_disable;
                }
            } catch (Throwable t) {
                // no access
            }
            s.value = v;
            s.icon = icon == 0 ? null : ResourceIcon.get(icon);
            text = label == 0 ? id : c.getString(label);
            s.label = text;
            s.contentDescription = text;
            s.dualLabelContentDescription = text;
        }
    }
}
