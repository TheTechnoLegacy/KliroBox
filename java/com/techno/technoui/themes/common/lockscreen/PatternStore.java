package com.techno.technoui.themes.common.lockscreen;
import com.techno.technoui.themes.jellybean.lockscreen.LockPatternView42;
import com.techno.technoui.themes.lollipop.lockscreen.LockPatternView51;

import android.content.Context;
import android.content.SharedPreferences;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import java.security.MessageDigest;
import java.util.List;

/** LockPatternUtils.patternToHash / checkPattern: SHA-1 of the cell indexes (row*3+col), kept in the app prefs. */
public final class PatternStore {
    static final String KEY_HASH = "lock_pattern_hash";
    static final String KEY_ENABLED = "lock_pattern_enabled";
    public static final int MIN_LENGTH = 4;

    private PatternStore() {
    }

    static int[] idx(List<LockPatternView42.Cell> p) {
        int[] r = new int[p.size()];
        for (int i = 0; i < r.length; i++) {
            r[i] = p.get(i).getRow() * 3 + p.get(i).getColumn();
        }
        return r;
    }

    static int[] idx51(List<LockPatternView51.Cell> p) {
        int[] r = new int[p.size()];
        for (int i = 0; i < r.length; i++) {
            r[i] = p.get(i).getRow() * 3 + p.get(i).getColumn();
        }
        return r;
    }

    public static byte[] hash(int[] cells) {
        try {
            byte[] b = new byte[cells.length];
            for (int i = 0; i < b.length; i++) {
                b[i] = (byte) cells[i];
            }
            return MessageDigest.getInstance("SHA-1").digest(b);
        } catch (Throwable t) {
            return null;
        }
    }

    public static void save(Context c, int[] cells) {
        IcsSettings.prefs(c).edit().putString(KEY_HASH, hex(hash(cells))).putBoolean(KEY_ENABLED, true).apply();
    }

    static boolean check(Context c, int[] cells) {
        String h = IcsSettings.prefs(c).getString(KEY_HASH, null);
        byte[] d = hash(cells);
        return h != null && d != null && h.equals(hex(d));
    }

    public static byte[] hash(List<LockPatternView42.Cell> pattern) {
        try {
            byte[] b = new byte[pattern.size()];
            for (int i = 0; i < b.length; i++) {
                LockPatternView42.Cell c = pattern.get(i);
                b[i] = (byte) (c.getRow() * 3 + c.getColumn());
            }
            return MessageDigest.getInstance("SHA-1").digest(b);
        } catch (Throwable t) {
            return null;
        }
    }

    private static String hex(byte[] d) {
        StringBuilder sb = new StringBuilder();
        for (byte x : d) {
            sb.append(String.format("%02x", x));
        }
        return sb.toString();
    }

    static boolean has(Context c) {
        return IcsSettings.prefs(c).getString(KEY_HASH, null) != null;
    }

    /** pattern lock is switched on and a pattern has been set */
    public static boolean active(Context c) {
        SharedPreferences p = IcsSettings.prefs(c);
        return p.getBoolean(KEY_ENABLED, false) && p.getString(KEY_HASH, null) != null;
    }

    public static void save(Context c, List<LockPatternView42.Cell> pattern) {
        IcsSettings.prefs(c).edit().putString(KEY_HASH, hex(hash(pattern))).putBoolean(KEY_ENABLED, true).apply();
    }

    static boolean check(Context c, List<LockPatternView42.Cell> pattern) {
        String h = IcsSettings.prefs(c).getString(KEY_HASH, null);
        byte[] d = hash(pattern);
        return h != null && d != null && h.equals(hex(d));
    }
}
