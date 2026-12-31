package com.techno.technoui.themes.common.quicksettings;

import android.accessibilityservice.AccessibilityService;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.hardware.camera2.CameraManager;
import android.media.AudioManager;
import android.os.Handler;
import android.provider.Settings;
import android.widget.ImageView;
import android.widget.TextView;

/** Extra quick-settings tiles (ids 11..25). */
public final class QsExtra {
    static boolean torch;
    static boolean torchInit;
    static String torchId;
    static final int[] TIMEOUTS = {15000, 30000, 60000, 120000, 300000, 600000};

    static final boolean[] ICO = {true, false, true, true, true, true, false, true, true, true, true, true, true, true, true};
    static boolean recording;
    static final int CAFFEINE_MS = 1800000;
    static final String[] GLYPH = {"☀", "♪", "⊘", "◔", "◉", "NFC", "⇅", "▣", "■", "⊙", "●", "☕", "⟳", "◐", "◙"};

    public static String label(int id) {
        switch (id) {
            case 11: return "Flashlight";
            case 12: return "Sound";
            case 13: return "Do Not Disturb";
            case 14: return "Screen timeout";
            case 15: return "Hotspot";
            case 16: return "NFC";
            case 17: return "Mobile data";
            case 18: return "Screenshot";
            case 19: return "Lock screen";
            case 20: return "Power menu";
            case 21: return "Screen recording";
            case 22: return "Caffeine";
            case 23: return "Sync";
            case 24: return "Color inversion";
            case 25: return "Camera";
        }
        return "";
    }

    public static void root(final String cmd) {
        new Thread(new Runnable() {
            public void run() {
                try {
                    Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", cmd});
                    p.waitFor();
                } catch (Throwable t) {
                }
            }
        }).start();
    }

    static void open(Context c, Intent i) {
        try {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
        }
    }

    static void initTorch(Context c) {
        if (torchInit) {
            return;
        }
        torchInit = true;
        try {
            CameraManager cm = (CameraManager) c.getSystemService(Context.CAMERA_SERVICE);
            for (String id : cm.getCameraIdList()) {
                Boolean f = cm.getCameraCharacteristics(id).get(android.hardware.camera2.CameraCharacteristics.FLASH_INFO_AVAILABLE);
                if (f != null && f) {
                    torchId = id;
                    break;
                }
            }
            cm.registerTorchCallback(new CameraManager.TorchCallback() {
                @Override
                public void onTorchModeChanged(String id, boolean enabled) {
                    if (id.equals(torchId)) {
                        torch = enabled;
                    }
                }
            }, new Handler());
        } catch (Throwable t) {
        }
    }

    public static void click(final AccessibilityService s, int id, final Runnable closer) {
        try {
            switch (id) {
                case 11:
                    initTorch(s);
                    if (torchId != null) {
                        ((CameraManager) s.getSystemService(Context.CAMERA_SERVICE)).setTorchMode(torchId, !torch);
                    }
                    return;
                case 12: {
                    AudioManager am = (AudioManager) s.getSystemService(Context.AUDIO_SERVICE);
                    int m = am.getRingerMode();
                    int n = m == AudioManager.RINGER_MODE_NORMAL ? AudioManager.RINGER_MODE_VIBRATE
                        : m == AudioManager.RINGER_MODE_VIBRATE ? AudioManager.RINGER_MODE_SILENT : AudioManager.RINGER_MODE_NORMAL;
                    try {
                        am.setRingerMode(n);
                    } catch (Throwable t) {
                        am.setRingerMode(AudioManager.RINGER_MODE_NORMAL);
                    }
                    return;
                }
                case 13: {
                    NotificationManager nm = (NotificationManager) s.getSystemService(Context.NOTIFICATION_SERVICE);
                    boolean on = nm.getCurrentInterruptionFilter() > NotificationManager.INTERRUPTION_FILTER_ALL;
                    root(on ? "cmd notification set_dnd off" : "cmd notification set_dnd priority");
                    return;
                }
                case 14: {
                    int cur = Settings.System.getInt(s.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, 60000);
                    int n = TIMEOUTS[0];
                    for (int i = 0; i < TIMEOUTS.length; i++) {
                        if (TIMEOUTS[i] > cur) {
                            n = TIMEOUTS[i];
                            break;
                        }
                    }
                    try {
                        if (!Settings.System.canWrite(s)) {
                            throw new SecurityException();
                        }
                        Settings.System.putInt(s.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, n);
                    } catch (Throwable t) {
                        root("settings put system screen_off_timeout " + n);
                    }
                    return;
                }
                case 15: {
                    Intent i = new Intent();
                    i.setClassName("com.android.settings", "com.android.settings.TetherSettings");
                    open(s, i);
                    closer.run();
                    return;
                }
                case 16:
                    open(s, new Intent("android.settings.NFC_SETTINGS"));
                    closer.run();
                    return;
                case 17: {
                    boolean on = Settings.Global.getInt(s.getContentResolver(), "mobile_data", 1) != 0;
                    root(on ? "svc data disable" : "svc data enable");
                    return;
                }
                case 18:
                case 19:
                case 20: {
                    final int act = id == 18 ? 9 : id == 19 ? 8 : 6;
                    closer.run();
                    new Handler().postDelayed(new Runnable() {
                        public void run() {
                            s.performGlobalAction(act);
                        }
                    }, 450);
                    return;
                }
                case 21: {
                    if (recording) {
                        root("pkill -2 screenrecord");
                    } else {
                        closer.run();
                        new Handler().postDelayed(new Runnable() {
                            public void run() {
                                startRecording();
                            }
                        }, 700);
                    }
                    return;
                }
                case 22: {
                    int cur = Settings.System.getInt(s.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, 60000);
                    android.content.SharedPreferences sp = QsCfg.sp(s);
                    int n;
                    if (cur >= CAFFEINE_MS) {
                        n = sp.getInt("qs_caffeine_prev", 60000);
                    } else {
                        sp.edit().putInt("qs_caffeine_prev", cur).commit();
                        n = CAFFEINE_MS;
                    }
                    try {
                        if (!Settings.System.canWrite(s)) {
                            throw new SecurityException();
                        }
                        Settings.System.putInt(s.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, n);
                    } catch (Throwable t) {
                        root("settings put system screen_off_timeout " + n);
                    }
                    return;
                }
                case 23:
                    android.content.ContentResolver.setMasterSyncAutomatically(!android.content.ContentResolver.getMasterSyncAutomatically());
                    return;
                case 24: {
                    boolean on = Settings.Secure.getInt(s.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
                    try {
                        Settings.Secure.putInt(s.getContentResolver(), "accessibility_display_inversion_enabled", on ? 0 : 1);
                    } catch (Throwable t) {
                        root("settings put secure accessibility_display_inversion_enabled " + (on ? 0 : 1));
                    }
                    return;
                }
                case 25:
                    open(s, new Intent("android.media.action.STILL_IMAGE_CAMERA"));
                    closer.run();
                    return;
            }
        } catch (Throwable t) {
        }
    }

    static void startRecording() {
        if (recording) {
            return;
        }
        recording = true;
        new Thread(new Runnable() {
            public void run() {
                try {
                    String f = "/sdcard/Movies/ScreenRecord_" + new java.text.SimpleDateFormat("yyyyMMdd_HHmmss").format(new java.util.Date()) + ".mp4";
                    Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", "mkdir -p /sdcard/Movies; screenrecord --time-limit 180 " + f});
                    p.waitFor();
                } catch (Throwable t) {
                }
                recording = false;
            }
        }).start();
    }

    static String timeoutText(int ms) {
        return ms < 60000 ? (ms / 1000) + " seconds" : (ms / 60000) + (ms == 60000 ? " minute" : " minutes");
    }

    /** Set icon and label of tile id; views may be null if the tile isn't shown. */
    public static void apply(Context c, int id, ImageView iv, TextView tv) {
        if (iv == null && tv == null) {
            return;
        }
        String text = label(id);
        boolean on = true;
        String glyph = GLYPH[id - 11];
        String fw = null;
        String bundled = null;
        try {
            switch (id) {
                case 11:
                    initTorch(c);
                    on = torch;
                    break;
                case 12: {
                    int m = ((AudioManager) c.getSystemService(Context.AUDIO_SERVICE)).getRingerMode();
                    text = m == 2 ? "Sound" : m == 1 ? "Vibrate" : "Silent";
                    glyph = m == 2 ? "♪" : m == 1 ? "≋" : "⊘";
                    fw = m == 0 ? "ic_lock_silent_mode" : "ic_lock_silent_mode_off";
                    on = m != 0;
                    break;
                }
                case 13:
                    on = ((NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE)).getCurrentInterruptionFilter() > 1;
                    break;
                case 14:
                    text = timeoutText(Settings.System.getInt(c.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, 60000));
                    break;
                case 15:
                    on = false;
                    break;
                case 16: {
                    android.nfc.NfcAdapter a = android.nfc.NfcAdapter.getDefaultAdapter(c);
                    on = a != null && a.isEnabled();
                    break;
                }
                case 17:
                    on = Settings.Global.getInt(c.getContentResolver(), "mobile_data", 1) != 0;
                    bundled = "jb_qs_signal_4g";
                    break;
                case 21:
                    on = recording;
                    text = recording ? "Stop recording" : "Screen recording";
                    break;
                case 22:
                    on = Settings.System.getInt(c.getContentResolver(), Settings.System.SCREEN_OFF_TIMEOUT, 60000) >= CAFFEINE_MS;
                    break;
                case 23:
                    on = android.content.ContentResolver.getMasterSyncAutomatically();
                    break;
                case 24:
                    on = Settings.Secure.getInt(c.getContentResolver(), "accessibility_display_inversion_enabled", 0) != 0;
                    break;
            }
        } catch (Throwable t) {
        }
        if (tv != null) {
            tv.setText(text);
        }
        if (iv != null) {
            Drawable d = null;
            if (bundled != null) {
                try {
                    int rid = c.getResources().getIdentifier(bundled, "drawable", c.getPackageName());
                    if (rid != 0) {
                        d = c.getResources().getDrawable(rid);
                    }
                } catch (Throwable t) {
                }
            }
            if (d == null && ICO[id - 11]) {
                d = new Ico(id, c.getResources().getDisplayMetrics().density);
            }
            if (d == null && fw != null) {
                try {
                    Resources r = Resources.getSystem();
                    int rid = r.getIdentifier(fw, "drawable", "android");
                    if (rid != 0) {
                        d = r.getDrawable(rid);
                    }
                } catch (Throwable t) {
                }
            }
            if (d == null) {
                d = new Glyph(glyph, c.getResources().getDisplayMetrics().density);
            }
            iv.setImageDrawable(d);
            iv.setAlpha(on ? 1f : 0.45f);
        }
    }


    /** Holo-style white line icons drawn in code (4.3 has no such tiles). */
    public static final class Ico extends Drawable {
        final int id;
        final Paint f = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint s = new Paint(Paint.ANTI_ALIAS_FLAG);
        final int size;

        Ico(int id, float density) {
            this.id = id;
            size = (int) (40 * density);
            f.setColor(0xffffffff);
            s.setColor(0xffffffff);
            s.setStyle(Paint.Style.STROKE);
            s.setStrokeCap(Paint.Cap.ROUND);
        }

        @Override
        public void draw(Canvas c) {
            Rect b = getBounds();
            float u = Math.min(b.width(), b.height()) / 48f;
            c.save();
            c.translate(b.exactCenterX() - 24 * u, b.exactCenterY() - 24 * u);
            c.scale(u, u);
            s.setStrokeWidth(3f);
            switch (id) {
                case 11: {
                    android.graphics.Path p = new android.graphics.Path();
                    p.moveTo(15, 5); p.lineTo(33, 5); p.lineTo(29, 17); p.lineTo(19, 17); p.close();
                    c.drawPath(p, f);
                    c.drawRoundRect(new android.graphics.RectF(19, 20, 29, 43), 2, 2, f);
                    break;
                }
                case 13:
                    c.drawCircle(24, 24, 16, s);
                    c.drawRect(15, 21.5f, 33, 26.5f, f);
                    break;
                case 14:
                    c.drawCircle(24, 24, 17, s);
                    c.drawLine(24, 24, 24, 12, s);
                    c.drawLine(24, 24, 33, 29, s);
                    break;
                case 15:
                    c.drawCircle(24, 33, 3.5f, f);
                    for (int r = 9; r <= 21; r += 6) {
                        c.drawArc(new android.graphics.RectF(24 - r, 33 - r, 24 + r, 33 + r), 225, 90, false, s);
                    }
                    break;
                case 16:
                    c.drawRoundRect(new android.graphics.RectF(10, 6, 30, 42), 3, 3, s);
                    for (int r = 6; r <= 12; r += 6) {
                        c.drawArc(new android.graphics.RectF(30 - r, 24 - r, 30 + r, 24 + r), -45, 90, false, s);
                    }
                    break;
                case 18:
                    c.drawLine(8, 18, 8, 8, s); c.drawLine(8, 8, 18, 8, s);
                    c.drawLine(30, 8, 40, 8, s); c.drawLine(40, 8, 40, 18, s);
                    c.drawLine(8, 30, 8, 40, s); c.drawLine(8, 40, 18, 40, s);
                    c.drawLine(30, 40, 40, 40, s); c.drawLine(40, 40, 40, 30, s);
                    c.drawRect(18, 18, 30, 30, f);
                    break;
                case 19:
                    c.drawRoundRect(new android.graphics.RectF(11, 21, 37, 42), 3, 3, f);
                    c.drawArc(new android.graphics.RectF(16, 7, 32, 23), 180, 180, false, s);
                    c.drawLine(16, 15, 16, 22, s);
                    c.drawLine(32, 15, 32, 22, s);
                    break;
                case 20:
                    c.drawArc(new android.graphics.RectF(10, 12, 38, 40), -60, 300, false, s);
                    c.drawLine(24, 6, 24, 24, s);
                    break;
                case 21:
                    c.drawCircle(24, 24, 17, s);
                    c.drawCircle(24, 24, 8, f);
                    break;
                case 22:
                    c.drawRoundRect(new android.graphics.RectF(9, 16, 33, 40), 3, 3, f);
                    c.drawArc(new android.graphics.RectF(27, 20, 41, 34), -90, 180, false, s);
                    c.drawLine(15, 5, 15, 11, s);
                    c.drawLine(22, 5, 22, 11, s);
                    c.drawLine(8, 43, 34, 43, s);
                    break;
                case 23:
                    c.drawArc(new android.graphics.RectF(9, 9, 39, 39), -60, 150, false, s);
                    c.drawArc(new android.graphics.RectF(9, 9, 39, 39), 120, 150, false, s);
                    c.drawLine(36, 7, 36, 17, s); c.drawLine(36, 17, 26, 17, s);
                    c.drawLine(12, 41, 12, 31, s); c.drawLine(12, 31, 22, 31, s);
                    break;
                case 24:
                    c.drawCircle(24, 24, 16, s);
                    c.drawArc(new android.graphics.RectF(8, 8, 40, 40), 90, 180, true, f);
                    break;
                case 25:
                    c.drawRoundRect(new android.graphics.RectF(6, 14, 42, 38), 4, 4, f);
                    c.drawRect(16, 9, 32, 15, f);
                    s.setColor(0xff000000);
                    c.drawCircle(24, 26, 7, s);
                    s.setColor(0xffffffff);
                    break;
            }
            c.restore();
        }

        @Override
        public int getIntrinsicWidth() {
            return size;
        }

        @Override
        public int getIntrinsicHeight() {
            return size;
        }

        @Override
        public void setAlpha(int a) {
            f.setAlpha(a);
            s.setAlpha(a);
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
            f.setColorFilter(cf);
            s.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    public static final class Glyph extends Drawable {
        final String g;
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        final int size;

        Glyph(String g, float density) {
            this.g = g;
            size = (int) (36 * density);
            p.setColor(0xffffffff);
            p.setTextAlign(Paint.Align.CENTER);
            p.setTextSize(g.length() > 1 ? size * 0.5f : size * 0.9f);
        }

        @Override
        public void draw(Canvas c) {
            Rect b = getBounds();
            c.drawText(g, b.exactCenterX(), b.exactCenterY() - (p.ascent() + p.descent()) / 2f, p);
        }

        @Override
        public int getIntrinsicWidth() {
            return size;
        }

        @Override
        public int getIntrinsicHeight() {
            return size;
        }

        @Override
        public void setAlpha(int a) {
            p.setAlpha(a);
        }

        @Override
        public void setColorFilter(ColorFilter f) {
            p.setColorFilter(f);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
