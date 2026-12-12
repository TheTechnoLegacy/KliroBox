package com.techno.technoui.l51;

import android.accessibilityservice.AccessibilityService;
import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.ColorStateList;
import android.database.ContentObserver;
import android.graphics.Typeface;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.hardware.camera2.CameraManager;
import android.location.LocationManager;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import java.util.ArrayList;

/**
 * QSPanel + QSTileView of AOSP 5.1: brightness slider, then tiles in 3 columns. The first row holds the dual
 * tiles (112dp x 134dp), the others are 88dp x 106dp. Tile order: wifi, bt, inversion, cell, airplane,
 * rotation, flashlight, location, cast, hotspot.
 */
public class L51Qs extends ViewGroup {
    public interface Closer {
        void close();
    }

    static final float TILE_ASPECT = 1.2f;
    static final int COLUMNS = 3;
    static final String[] IDS = {"wifi", "bt", "inversion", "cell", "airplane", "rotation", "flashlight", "location", "cast", "hotspot"};

    final AccessibilityService svc;
    final Closer closer;
    final ArrayList<Tile> tiles = new ArrayList<Tile>();
    final LinearLayout brightnessView;
    final SeekBar brightness;
    final Handler h = new Handler();
    final int cellW, cellH, largeW, largeH, padBottom, underlap, brightTop;
    boolean torch;

    /** QSTileView. */
    final class Tile extends ViewGroup {
        final String id;
        final boolean dual;
        final ImageView icon;
        final TextView label;
        final View divider, top;
        final int iconPx, spacing, padTop, padBelow;
        RippleDrawable ripple;
        int row, col;
        String iconName;

        Tile(Context c, String id) {
            super(c);
            this.id = id;
            dual = "wifi".equals(id) || "bt".equals(id) || "cell".equals(id);
            iconPx = L51Res.dp(c, 28);
            spacing = L51Res.dp(c, 4);
            padTop = L51Res.dp(c, 14);
            padBelow = L51Res.dp(c, 12);
            setClipChildren(false);
            top = new View(c);
            addView(top);
            icon = new ImageView(c);
            icon.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            addView(icon);
            divider = new View(c);
            divider.setBackgroundColor(0x29ffffff); // qs_tile_divider
            divider.setLayoutParams(new LayoutParams(-1, L51Res.dp(c, 1)));
            addView(divider);
            label = new TextView(c);
            label.setTextColor(0xb3ffffff); // qs_tile_text
            label.setGravity(Gravity.CENTER_HORIZONTAL);
            label.setMinLines(2);
            label.setMaxLines(2);
            label.setEllipsize(android.text.TextUtils.TruncateAt.END);
            label.setTypeface(Typeface.create("sans-serif-condensed", Typeface.NORMAL));
            label.setTextSize(TypedValue.COMPLEX_UNIT_PX, L51Res.dp(c, 12) * 1f * (c.getResources().getDisplayMetrics().scaledDensity / c.getResources().getDisplayMetrics().density));
            if (dual) {
                label.setPadding(0, L51Res.dp(c, 8), 0, L51Res.dp(c, 8));
                label.setMinLines(1);
                label.setMaxLines(2);
                Drawable caret = L51Res.drawable(c, "qs_dual_tile_caret");
                if (caret != null) {
                    label.setCompoundDrawablesWithIntrinsicBounds(null, null, caret, null);
                    label.setCompoundDrawablePadding(L51Res.dp(c, 2));
                }
                label.setClickable(true);
                label.setOnClickListener(new OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        longClick(Tile.this.id);
                    }
                });
            }
            addView(label);
            ripple = new RippleDrawable(ColorStateList.valueOf(0x33ffffff), null, null);
            OnClickListener primary = new OnClickListener() {
                @Override
                public void onClick(View v) {
                    click(Tile.this.id);
                }
            };
            if (dual) {
                top.setBackground(ripple);
                top.setClickable(true);
                top.setOnClickListener(primary);
                top.setOnLongClickListener(new OnLongClickListener() {
                    @Override
                    public boolean onLongClick(View v) {
                        longClick(Tile.this.id);
                        return true;
                    }
                });
            } else {
                divider.setVisibility(GONE);
                setBackground(ripple);
                setClickable(true);
                setOnClickListener(primary);
                setOnLongClickListener(new OnLongClickListener() {
                    @Override
                    public boolean onLongClick(View v) {
                        longClick(Tile.this.id);
                        return true;
                    }
                });
            }
        }

        void set(String drawable, String text) {
            Drawable d = L51Res.drawable(getContext(), drawable);
            if (!drawable.equals(iconName)) {
                icon.setImageDrawable(d);
                iconName = drawable;
                if (d instanceof AnimatedVectorDrawable && drawable.endsWith("_animation")) {
                    ((AnimatedVectorDrawable) d).start();
                }
            }
            label.setText(text);
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getSize(wSpec), hh = MeasureSpec.getSize(hSpec);
            icon.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.AT_MOST), MeasureSpec.makeMeasureSpec(iconPx, MeasureSpec.EXACTLY));
            label.measure(wSpec, MeasureSpec.makeMeasureSpec(hh, MeasureSpec.AT_MOST));
            if (dual) {
                divider.measure(wSpec, MeasureSpec.makeMeasureSpec(L51Res.dp(getContext(), 1), MeasureSpec.EXACTLY));
            }
            top.measure(wSpec, MeasureSpec.makeMeasureSpec(iconPx + padBelow + padTop, MeasureSpec.EXACTLY));
            setMeasuredDimension(w, hh);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int w = getMeasuredWidth(), hh = getMeasuredHeight();
            lay(top, 0, spacing);
            int y = spacing + padTop;
            lay(icon, (w - icon.getMeasuredWidth()) / 2, y);
            int cx = w / 2;
            int cy = dual ? icon.getTop() + icon.getHeight() / 2 : hh / 2;
            int rad = (int) (icon.getHeight() * 1.25f);
            ripple.setHotspotBounds(cx - rad, cy - rad, cx + rad, cy + rad);
            y = icon.getBottom() + padBelow;
            if (dual) {
                lay(divider, 0, y);
                y = divider.getBottom();
            }
            lay(label, 0, y);
        }

        void lay(View v, int l, int t) {
            v.layout(l, t, l + v.getMeasuredWidth(), t + v.getMeasuredHeight());
        }
    }

    final BroadcastReceiver rx = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            refresh();
        }
    };
    final ContentObserver obs = new ContentObserver(new Handler()) {
        @Override
        public void onChange(boolean s) {
            refresh();
        }
    };

    public L51Qs(AccessibilityService s, Closer closer) {
        super(s);
        svc = s;
        this.closer = closer;
        cellH = L51Res.dp(s, 88);
        cellW = (int) (cellH * TILE_ASPECT);
        largeH = L51Res.dp(s, 112);
        largeW = (int) (largeH * TILE_ASPECT);
        padBottom = L51Res.dp(s, 8);
        underlap = L51Res.dp(s, 8);
        brightTop = L51Res.dp(s, 6);

        brightnessView = new LinearLayout(s);
        brightnessView.setPadding(L51Res.dp(s, 16), 0, L51Res.dp(s, 16), 0);
        brightness = new SeekBar(s);
        brightness.setMax(255);
        brightness.setPadding(L51Res.dp(s, 20), L51Res.dp(s, 16), L51Res.dp(s, 20), L51Res.dp(s, 16));
        brightness.setProgressTintList(ColorStateList.valueOf(0xffffffff));
        brightness.setProgressBackgroundTintList(ColorStateList.valueOf(0x4dffffff));
        brightness.setSplitTrack(false);
        Drawable thumb = L51Res.drawable(s, "ic_brightness_thumb");
        if (thumb != null) {
            brightness.setThumb(thumb);
        }
        brightness.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar sb, int p, boolean user) {
                if (user) {
                    try {
                        Settings.System.putInt(svc.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE, 0);
                        Settings.System.putInt(svc.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS, Math.max(10, p));
                    } catch (Throwable t) {
                        // no WRITE_SETTINGS
                    }
                }
            }

            @Override
            public void onStartTrackingTouch(SeekBar sb) {
                sb.getParent().requestDisallowInterceptTouchEvent(true);
            }

            @Override
            public void onStopTrackingTouch(SeekBar sb) {
            }
        });
        brightnessView.addView(brightness, new LinearLayout.LayoutParams(0, -2, 1f));
        addView(brightnessView);
        for (String id : IDS) {
            Tile t = new Tile(s, id);
            tiles.add(t);
            addView(t);
        }
    }

    @Override
    protected void onMeasure(int wSpec, int hSpec) {
        int w = MeasureSpec.getSize(wSpec);
        brightnessView.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.UNSPECIFIED);
        int r = -1, c = -1, rows = 0;
        boolean rowDual = false;
        for (Tile t : tiles) {
            if (r == -1 || c == COLUMNS - 1 || rowDual != t.dual) {
                r++;
                c = 0;
                rowDual = t.dual;
            } else {
                c++;
            }
            t.row = r;
            t.col = c;
            rows = r + 1;
        }
        for (Tile t : tiles) {
            int cw = t.row == 0 ? largeW : cellW, ch = t.row == 0 ? largeH : cellH;
            t.measure(MeasureSpec.makeMeasureSpec(cw, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(ch, MeasureSpec.EXACTLY));
        }
        setMeasuredDimension(w, rowTop(rows) + padBottom);
    }

    int rowTop(int row) {
        int b = brightnessView.getMeasuredHeight() + brightTop;
        if (row <= 0) {
            return b;
        }
        return b + largeH - underlap + (row - 1) * cellH;
    }

    int cols(int row) {
        int n = 0;
        for (Tile t : tiles) {
            if (t.row == row) {
                n++;
            }
        }
        return n;
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        int w = getWidth();
        brightnessView.layout(0, brightTop, brightnessView.getMeasuredWidth(), brightTop + brightnessView.getMeasuredHeight());
        for (Tile tl : tiles) {
            int cols = cols(tl.row);
            int cw = tl.row == 0 ? largeW : cellW;
            int extra = (w - cw * cols) / (cols + 1);
            int left = tl.col * cw + (tl.col + 1) * extra;
            int top = rowTop(tl.row);
            tl.layout(left, top, left + tl.getMeasuredWidth(), top + tl.getMeasuredHeight());
        }
    }

    Tile tile(String id) {
        for (Tile t : tiles) {
            if (t.id.equals(id)) {
                return t;
            }
        }
        return null;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        IntentFilter f = new IntentFilter();
        f.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
        f.addAction(WifiManager.RSSI_CHANGED_ACTION);
        f.addAction(BluetoothAdapter.ACTION_STATE_CHANGED);
        f.addAction(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED);
        f.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
        f.addAction("android.location.MODE_CHANGED");
        f.addAction("android.location.PROVIDERS_CHANGED");
        getContext().registerReceiver(rx, f);
        getContext().getContentResolver().registerContentObserver(Settings.System.CONTENT_URI, true, obs);
        getContext().getContentResolver().registerContentObserver(Settings.Secure.CONTENT_URI, true, obs);
        refresh();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        try {
            getContext().unregisterReceiver(rx);
            getContext().getContentResolver().unregisterContentObserver(obs);
        } catch (Throwable t) {
            // ignore
        }
    }

    void refresh() {
        Context c = svc;
        try {
            brightness.setProgress(Settings.System.getInt(c.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS, 128));
        } catch (Throwable t) {
            // ignore
        }
        // Wi-Fi (WifiTile): full icons when connected, "Wi-Fi off", else "Not connected"
        try {
            WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            WifiInfo wi = wm.getConnectionInfo();
            boolean on = wm.isWifiEnabled();
            boolean conn = on && wi != null && wi.getNetworkId() != -1;
            if (!on) {
                tile("wifi").set("ic_qs_wifi_disabled", "Wi‑Fi");
            } else if (conn) {
                String ssid = wi.getSSID();
                if (ssid != null && ssid.length() > 1 && ssid.startsWith("\"")) {
                    ssid = ssid.substring(1, ssid.length() - 1);
                }
                tile("wifi").set("ic_qs_wifi_full_" + WifiManager.calculateSignalLevel(wi.getRssi(), 5),
                        ssid == null || ssid.contains("unknown") ? "Wi‑Fi" : ssid);
            } else {
                tile("wifi").set("ic_qs_wifi_no_network", "Not connected");
            }
        } catch (Throwable t) {
            tile("wifi").set("ic_qs_wifi_no_network", "Wi‑Fi");
        }
        // Bluetooth
        try {
            BluetoothAdapter ba = BluetoothAdapter.getDefaultAdapter();
            if (ba == null || !ba.isEnabled()) {
                tile("bt").set("ic_qs_bluetooth_off", "Bluetooth");
            } else if (ba.getProfileConnectionState(android.bluetooth.BluetoothProfile.HEADSET) == 2
                    || ba.getProfileConnectionState(android.bluetooth.BluetoothProfile.A2DP) == 2) {
                tile("bt").set("ic_qs_bluetooth_connected", "Connected");
            } else {
                tile("bt").set("ic_qs_bluetooth_on", "Not connected");
            }
        } catch (Throwable t) {
            tile("bt").set("ic_qs_bluetooth_off", "Bluetooth");
        }
        // Invert colors
        boolean inv = Settings.Secure.getInt(c.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
        tile("inversion").set(inv ? "ic_invert_colors_enable" : "ic_invert_colors_disable", "Invert colors");
        // Cellular
        try {
            android.telephony.TelephonyManager tm = (android.telephony.TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            String op = tm.getNetworkOperatorName();
            boolean air = Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) != 0;
            if (tm.getSimState() == android.telephony.TelephonyManager.SIM_STATE_ABSENT || air) {
                tile("cell").set("ic_qs_signal_no_signal", air ? "Airplane mode" : "No SIM");
            } else {
                tile("cell").set("ic_qs_signal_full_4", op == null || op.length() == 0 ? "Cellular data" : op);
            }
        } catch (Throwable t) {
            tile("cell").set("ic_qs_signal_disabled", "Cellular data");
        }
        boolean air = Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) != 0;
        tile("airplane").set(air ? "ic_signal_airplane_enable" : "ic_signal_airplane_disable", "Airplane mode");
        boolean auto = Settings.System.getInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, 1) != 0;
        tile("rotation").set(auto ? "ic_portrait_to_auto_rotate" : "ic_portrait_from_auto_rotate", auto ? "Auto-rotate" : "Portrait");
        tile("flashlight").set(torch ? "ic_signal_flashlight_enable" : "ic_signal_flashlight_disable", "Flashlight");
        boolean loc = false;
        try {
            LocationManager lm = (LocationManager) c.getSystemService(Context.LOCATION_SERVICE);
            loc = lm.isProviderEnabled(LocationManager.GPS_PROVIDER) || lm.isProviderEnabled(LocationManager.NETWORK_PROVIDER);
        } catch (Throwable t) {
            // ignore
        }
        tile("location").set(loc ? "ic_signal_location_enable" : "ic_signal_location_disable", "Location");
        tile("cast").set("ic_qs_cast_off", "Cast screen");
        tile("hotspot").set("ic_hotspot_disable", "Hotspot");
    }

    void settings(String action) {
        try {
            Intent i = new Intent(action).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            svc.startActivity(i);
        } catch (Throwable t) {
            // ignore
        }
        closer.close();
    }

    void click(String id) {
        Context c = svc;
        try {
            if ("wifi".equals(id)) {
                WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
                if (!wm.setWifiEnabled(!wm.isWifiEnabled())) {
                    settings(Settings.ACTION_WIFI_SETTINGS);
                }
            } else if ("bt".equals(id)) {
                BluetoothAdapter ba = BluetoothAdapter.getDefaultAdapter();
                boolean ok = ba != null && (ba.isEnabled() ? ba.disable() : ba.enable());
                if (!ok) {
                    settings(Settings.ACTION_BLUETOOTH_SETTINGS);
                }
            } else if ("airplane".equals(id)) {
                boolean air = Settings.Global.getInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, 0) != 0;
                try {
                    Settings.Global.putInt(c.getContentResolver(), Settings.Global.AIRPLANE_MODE_ON, air ? 0 : 1);
                    c.sendBroadcast(new Intent(Intent.ACTION_AIRPLANE_MODE_CHANGED).putExtra("state", !air));
                } catch (Throwable t) {
                    settings(Settings.ACTION_AIRPLANE_MODE_SETTINGS);
                }
            } else if ("rotation".equals(id)) {
                boolean auto = Settings.System.getInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, 1) != 0;
                Settings.System.putInt(c.getContentResolver(), Settings.System.ACCELEROMETER_ROTATION, auto ? 0 : 1);
            } else if ("flashlight".equals(id)) {
                CameraManager cm = (CameraManager) c.getSystemService(Context.CAMERA_SERVICE);
                torch = !torch;
                cm.setTorchMode(cm.getCameraIdList()[0], torch);
            } else if ("cell".equals(id)) {
                settings(Settings.ACTION_DATA_ROAMING_SETTINGS);
            } else if ("location".equals(id)) {
                settings(Settings.ACTION_LOCATION_SOURCE_SETTINGS);
            } else if ("inversion".equals(id)) {
                boolean inv = Settings.Secure.getInt(c.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
                try {
                    Settings.Secure.putInt(c.getContentResolver(), "accessibility_display_inversion_enabled", inv ? 0 : 1);
                } catch (Throwable t) {
                    settings(Settings.ACTION_ACCESSIBILITY_SETTINGS);
                }
            } else if ("cast".equals(id)) {
                settings("android.settings.CAST_SETTINGS");
            } else if ("hotspot".equals(id)) {
                settings("android.settings.TETHER_SETTINGS");
            }
        } catch (Throwable t) {
            torch = false;
        }
        h.postDelayed(new Runnable() {
            @Override
            public void run() {
                refresh();
            }
        }, 150);
    }

    void longClick(String id) {
        if ("wifi".equals(id)) {
            settings(Settings.ACTION_WIFI_SETTINGS);
        } else if ("bt".equals(id)) {
            settings(Settings.ACTION_BLUETOOTH_SETTINGS);
        } else if ("cell".equals(id)) {
            settings(Settings.ACTION_DATA_ROAMING_SETTINGS);
        } else if ("airplane".equals(id)) {
            settings(Settings.ACTION_AIRPLANE_MODE_SETTINGS);
        } else if ("location".equals(id)) {
            settings(Settings.ACTION_LOCATION_SOURCE_SETTINGS);
        } else if ("rotation".equals(id)) {
            settings(Settings.ACTION_DISPLAY_SETTINGS);
        } else if ("inversion".equals(id)) {
            settings(Settings.ACTION_ACCESSIBILITY_SETTINGS);
        } else if ("cast".equals(id)) {
            settings("android.settings.CAST_SETTINGS");
        } else if ("hotspot".equals(id)) {
            settings("android.settings.TETHER_SETTINGS");
        }
    }
}
