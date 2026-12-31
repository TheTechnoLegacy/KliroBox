package com.techno.technoui.themes.common.sound;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.AssetFileDescriptor;
import android.database.ContentObserver;
import android.database.Cursor;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.view.accessibility.AccessibilityEvent;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.io.File;

/** Interface > Sounds: plays AOSP (or custom) system sounds for tap, lock, unlock, charger and screenshot events. */
public final class SoundFx {
    private SoundFx() {
    }

    static Context ctx;
    static BroadcastReceiver rcv;
    static ContentObserver obs;
    static long lastTap, lastShotId = -1;

    public static void start(Context c) {
        stop();
        try {
            ctx = c.getApplicationContext();
            rcv = new BroadcastReceiver() {
                @Override
                public void onReceive(Context cx, Intent i) {
                    String a = i.getAction();
                    if (Intent.ACTION_SCREEN_OFF.equals(a)) {
                        play(cx, "lock", null, false);
                    } else if (Intent.ACTION_USER_PRESENT.equals(a)) {
                        play(cx, "unlock", null, false);
                    } else if (Intent.ACTION_POWER_CONNECTED.equals(a)) {
                        play(cx, "plug", null, false);
                    } else if (Intent.ACTION_POWER_DISCONNECTED.equals(a)) {
                        play(cx, "unplug", null, false);
                    }
                }
            };
            IntentFilter f = new IntentFilter();
            f.addAction(Intent.ACTION_SCREEN_OFF);
            f.addAction(Intent.ACTION_USER_PRESENT);
            f.addAction(Intent.ACTION_POWER_CONNECTED);
            f.addAction(Intent.ACTION_POWER_DISCONNECTED);
            ctx.registerReceiver(rcv, f);
            obs = new ContentObserver(new Handler(Looper.getMainLooper())) {
                @Override
                public void onChange(boolean self) {
                    checkShot();
                }
            };
            ctx.getContentResolver().registerContentObserver(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, true, obs);
        } catch (Throwable t) {
        }
    }

    public static void stop() {
        try {
            if (ctx != null) {
                if (rcv != null) {
                    ctx.unregisterReceiver(rcv);
                }
                if (obs != null) {
                    ctx.getContentResolver().unregisterContentObserver(obs);
                }
            }
        } catch (Throwable t) {
        }
        rcv = null;
        obs = null;
    }

    /** Called from the accessibility service for every event; only clicks matter here. */
    public static void onEvent(AccessibilityEvent e) {
        try {
            if (ctx != null && e.getEventType() == AccessibilityEvent.TYPE_VIEW_CLICKED) {
                if (ctx.getPackageName().contentEquals(String.valueOf(e.getPackageName()))
                        && "android.widget.FrameLayout".contentEquals(String.valueOf(e.getClassName()))) {
                    return; // brightness-panel scrim tap
                }
                long n = System.currentTimeMillis();
                if (n - lastTap > 120) {
                    lastTap = n;
                    play(ctx, "tap", null, false);
                }
            }
        } catch (Throwable t) {
        }
    }

    static void checkShot() {
        Cursor c = null;
        try {
            if (ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != 0) {
                return;
            }
            c = ctx.getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                    new String[]{MediaStore.Images.Media._ID, MediaStore.Images.Media.DISPLAY_NAME,
                            MediaStore.Images.Media.DATE_ADDED},
                    null, null, MediaStore.Images.Media.DATE_ADDED + " DESC");
            if (c != null && c.moveToFirst()) {
                long id = c.getLong(0);
                String name = c.getString(1);
                long added = c.getLong(2);
                if (id != lastShotId && name != null && name.toLowerCase().contains("screenshot")
                        && System.currentTimeMillis() / 1000 - added < 15) {
                    lastShotId = id;
                    play(ctx, "shot", null, false);
                }
            }
        } catch (Throwable t) {
        } finally {
            if (c != null) {
                c.close();
            }
        }
    }

    /** mode == null: read from prefs (and respect the master switch); otherwise preview with the given mode. */
    public static void play(Context c, String ev, String mode, boolean preview) {
        try {
            SharedPreferences p = IcsSettings.prefs(c);
            if (!preview && !p.getBoolean("sounds_enabled", false)) {
                return;
            }
            if (mode == null) {
                mode = p.getString("snd_" + ev, "tap".equals(ev) ? "off" : "default");
            }
            if ("off".equals(mode)) {
                return;
            }
            final MediaPlayer mp = new MediaPlayer();
            File f = new File(c.getFilesDir(), "snd_" + ev);
            if ("custom".equals(mode) && f.exists()) {
                mp.setDataSource(f.getAbsolutePath());
            } else {
                String pack = p.getString("sounds_pack", "a44");
                String nm = "snd_" + pack + "_" + ev;
                int id = c.getResources().getIdentifier(nm, "raw", c.getPackageName());
                if (id == 0) {
                    mp.release();
                    return;
                }
                AssetFileDescriptor fd = c.getResources().openRawResourceFd(id);
                mp.setDataSource(fd.getFileDescriptor(), fd.getStartOffset(), fd.getLength());
                fd.close();
            }
            mp.setAudioAttributes(new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build());
            mp.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                @Override
                public void onCompletion(MediaPlayer m) {
                    m.release();
                }
            });
            mp.prepare();
            mp.start();
        } catch (Throwable t) {
        }
    }
}
