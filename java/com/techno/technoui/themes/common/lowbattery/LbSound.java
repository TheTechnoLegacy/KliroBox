package com.techno.technoui.themes.common.lowbattery;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.provider.Settings;

import com.techno.technoui.themes.common.prefs.IcsSettings;

/** Low battery helpers for the 1.0-2.3 dialog styles: AOSP warning thresholds and the bundled LowBattery sounds. */
public final class LbSound {
    private LbSound() {
    }

    static int lastLevel = 0, lastPlug = 0;
    static boolean low;

    /**
     * BatteryService thresholds: warn at <=15% when unplugged (after plugging or crossing from above),
     * clear when plugged or >=20%. Returns 1 = show, 2 = dismiss, 0 = nothing.
     */
    public static int step(int level, int plug) {
        int r = 0;
        if (!low && plug == 0 && level >= 0 && level <= 15 && (lastPlug != 0 || lastLevel > 15)) {
            low = true;
            r = 1;
        } else if (low && (plug != 0 || level >= 20)) {
            low = false;
            r = 2;
        }
        lastLevel = level;
        lastPlug = plug;
        return r;
    }

    /** Plays the chosen sound. Returns true when handled here (including "silent"); false = use the system sound path. */
    public static boolean force;
    public static boolean play(Context c) {
        try {
            if (!force && Settings.Global.getInt(c.getContentResolver(), "power_sounds_enabled", 1) != 1) {
                return true;
            }
            android.content.SharedPreferences p = IcsSettings.prefs(c);
            String ch = p.getString("low_battery_sound_choice", "auto");
            if ("system".equals(ch)) {
                return false;
            }
            if ("none".equals(ch)) {
                return true;
            }
            if ("auto".equals(ch)) {
                String st = p.getString("low_battery_style", "android_4x");
                ch = "android_4x".equals(st) ? "a40" : "a22";
            }
            int id = c.getResources().getIdentifier("lb_" + ch, "raw", c.getPackageName());
            if (id == 0) {
                return false;
            }
            AssetFileDescriptor fd = c.getResources().openRawResourceFd(id);
            final MediaPlayer mp = new MediaPlayer();
            mp.setDataSource(fd.getFileDescriptor(), fd.getStartOffset(), fd.getLength());
            fd.close();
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
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
