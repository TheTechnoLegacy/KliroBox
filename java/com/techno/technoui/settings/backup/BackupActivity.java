package com.techno.technoui.settings.backup;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import android.widget.Toast;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

import org.json.JSONArray;
import org.json.JSONObject;

/** Others > Backup &amp; Restore: exports/imports every KliroBox setting (and the custom font) as one .zip file. */
public class BackupActivity extends PreferenceActivity {
    static final int REQ_BACKUP = 71, REQ_RESTORE = 72;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(getResources().getIdentifier("backup_preferences", "xml", getPackageName()));
    }

    @Override
    public boolean onPreferenceTreeClick(PreferenceScreen s, Preference p) {
        String k = p.getKey();
        if ("backup_now".equals(k)) {
            Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("application/zip");
            i.putExtra(Intent.EXTRA_TITLE, "KliroBox-backup.zip");
            startActivityForResult(i, REQ_BACKUP);
            return true;
        }
        if ("restore_now".equals(k)) {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("*/*");
            startActivityForResult(i, REQ_RESTORE);
            return true;
        }
        return super.onPreferenceTreeClick(s, p);
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (res != Activity.RESULT_OK || data == null || data.getData() == null) {
            return;
        }
        Uri u = data.getData();
        try {
            if (req == REQ_BACKUP) {
                OutputStream os = getContentResolver().openOutputStream(u);
                int n = backup(os);
                os.close();
                toast("Backup saved (" + n + " settings)");
            } else if (req == REQ_RESTORE) {
                InputStream is = getContentResolver().openInputStream(u);
                int n = restore(is);
                is.close();
                toast("Restored " + n + " settings" + (legacySkipped > 0 ? " from the old TechnoUI backup (" + legacySkipped + " old settings have no equivalent)" : "")
                        + ". Turn the accessibility service off and on to apply.");
            }
        } catch (Throwable t) {
            toast("Failed: " + t);
        }
    }

    void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_LONG).show();
    }

    int backup(OutputStream os) throws Exception {
        SharedPreferences sp = IcsSettings.prefs(this);
        JSONObject root = new JSONObject();
        root.put("format", 1);
        JSONObject all = new JSONObject();
        for (Map.Entry<String, ?> e : sp.getAll().entrySet()) {
            Object v = e.getValue();
            JSONObject o = new JSONObject();
            if (v instanceof Boolean) {
                o.put("t", "b");
                o.put("v", v);
            } else if (v instanceof Integer) {
                o.put("t", "i");
                o.put("v", v);
            } else if (v instanceof Long) {
                o.put("t", "l");
                o.put("v", v);
            } else if (v instanceof Float) {
                o.put("t", "f");
                o.put("v", ((Float) v).doubleValue());
            } else if (v instanceof String) {
                o.put("t", "s");
                o.put("v", v);
            } else if (v instanceof Set) {
                o.put("t", "ss");
                o.put("v", new JSONArray((Set<?>) v));
            } else {
                continue;
            }
            all.put(e.getKey(), o);
        }
        root.put("prefs", all);
        ZipOutputStream z = new ZipOutputStream(os);
        z.putNextEntry(new ZipEntry("prefs.json"));
        z.write(root.toString().getBytes("UTF-8"));
        z.closeEntry();
        File[] fs = getFilesDir().listFiles();
        if (fs != null) {
            for (File f : fs) {
                if (f.isFile() && f.length() < 16 * 1024 * 1024) {
                    z.putNextEntry(new ZipEntry("files/" + f.getName()));
                    FileInputStream in = new FileInputStream(f);
                    copy(in, z);
                    in.close();
                    z.closeEntry();
                }
            }
        }
        z.finish();
        return all.length();
    }

    int restore(InputStream raw) throws Exception {
        java.io.ByteArrayOutputStream all0 = new java.io.ByteArrayOutputStream();
        copy(raw, all0);
        byte[] data = all0.toByteArray();
        if (data.length > 1 && data[0] != 'P') {
            return restoreLegacy(new String(data, "UTF-8"));
        }
        InputStream is = new java.io.ByteArrayInputStream(data);
        ZipInputStream z = new ZipInputStream(is);
        ZipEntry e;
        JSONObject prefs = null;
        while ((e = z.getNextEntry()) != null) {
            String n = e.getName();
            if (n.equals("prefs.json")) {
                java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
                copy(z, bo);
                prefs = new JSONObject(bo.toString("UTF-8"));
            } else if (n.startsWith("files/") && n.indexOf("..") < 0 && n.indexOf('/', 6) < 0) {
                FileOutputStream out = new FileOutputStream(new File(getFilesDir(), n.substring(6)));
                copy(z, out);
                out.close();
            }
        }
        if (prefs == null) {
            throw new Exception("not a KliroBox backup");
        }
        JSONObject all = prefs.getJSONObject("prefs");
        SharedPreferences.Editor ed = IcsSettings.prefs(this).edit();
        ed.clear();
        int c = 0;
        Iterator<String> it = all.keys();
        while (it.hasNext()) {
            String k = it.next();
            JSONObject o = all.getJSONObject(k);
            String t = o.getString("t");
            if (t.equals("b")) {
                ed.putBoolean(k, o.getBoolean("v"));
            } else if (t.equals("i")) {
                ed.putInt(k, o.getInt("v"));
            } else if (t.equals("l")) {
                ed.putLong(k, o.getLong("v"));
            } else if (t.equals("f")) {
                ed.putFloat(k, (float) o.getDouble("v"));
            } else if (t.equals("s")) {
                ed.putString(k, o.getString("v"));
            } else if (t.equals("ss")) {
                JSONArray a = o.getJSONArray("v");
                Set<String> ss = new HashSet<String>();
                for (int i = 0; i < a.length(); i++) {
                    ss.add(a.getString(i));
                }
                ed.putStringSet(k, ss);
            } else {
                continue;
            }
            c++;
        }
        ed.commit();
        return c;
    }

    /**
     * Backup file written by the earlier TechnoUI/HoneycombUI v1.5 app: {"app":"TechnoUI","prefs":{key:{"t":..,"v":..}}}.
     * Its keys are translated to the current ones; settings that no longer exist are skipped, everything else is left alone.
     */
    int restoreLegacy(String text) throws Exception {
        JSONObject root = new JSONObject(text);
        if (!"TechnoUI".equals(root.optString("app"))) {
            throw new Exception("not a KliroBox / TechnoUI backup");
        }
        JSONObject o = root.getJSONObject("prefs");
        SharedPreferences.Editor ed = IcsSettings.prefs(this).edit();
        int c = 0;
        // Style (GbStyle.current order): Sooner M3, Svelte 4.4, Base 1.0-2.2, Butter 4.3, Convergence 4.0, Fallback 2.3, else Exclusive 3.0
        String theme = "android_32";
        String[][] modes = {{"sooner_mode", "android_10_22"}, {"svelte_mode", "android_44"}, {"base_mode", "android_10_22"},
                {"butter_mode", "android_41_43"}, {"convergence_mode", "android_40"}, {"fallback_mode", "android_23"}};
        for (String[] m : modes) {
            if (o.has(m[0]) && o.getJSONObject(m[0]).optBoolean("v")) {
                theme = m[1];
                break;
            }
        }
        ed.putString("theme", theme);
        c++;
        if (o.has("battery_text")) {
            ed.putBoolean("battery_text", o.getJSONObject("battery_text").getBoolean("v"));
            c++;
        }
        if (o.has("volume_beep")) {
            ed.putBoolean("use_volume_beep", o.getJSONObject("volume_beep").getBoolean("v"));
            c++;
        }
        if (o.has("ics_volume_panel")) {
            boolean v = o.getJSONObject("ics_volume_panel").getBoolean("v");
            ed.putBoolean("use_volume_panel", v);
            if (v) {
                ed.putString("volume_panel_style", "ics");
            }
            c++;
        }
        if (o.has("volume_default_stream")) {
            int v = o.getJSONObject("volume_default_stream").getInt("v");
            ed.putString("volume_default_stream", v >= 2 && v <= 5 ? String.valueOf(v) : "auto");
            c++;
        }
        if (o.has("low_battery_warning")) {
            ed.putBoolean("use_low_battery", o.getJSONObject("low_battery_warning").getBoolean("v"));
            c++;
        }
        if (o.has("notif_access")) {
            String v = o.getJSONObject("notif_access").getString("v");
            ed.putString("notif_open_mode", "tap".equals(v) ? "tap" : "drag");
            c++;
        }
        if (o.has("block_native_shade")) {
            ed.putBoolean("block_system_shade", o.getJSONObject("block_native_shade").getBoolean("v"));
            c++;
        }
        if (o.has("fullscreen_detect")) {
            boolean v = o.getJSONObject("fullscreen_detect").getBoolean("v");
            ed.putBoolean("status_bar_hide_fullscreen", v);
            ed.putBoolean("nav_bar_hide_fullscreen", v);
            c++;
        }
        if (o.has("status_bar_side_dp")) {
            ed.putInt("status_bar_side_padding", o.getJSONObject("status_bar_side_dp").getInt("v"));
            c++;
        }
        if (o.has("status_bar_extra_dp")) {
            ed.putInt("status_bar_thickness", 25 + o.getJSONObject("status_bar_extra_dp").getInt("v"));
            c++;
        }
        ed.commit();
        legacySkipped = o.length() - c;
        return c;
    }

    int legacySkipped;

    static void copy(InputStream in, OutputStream out) throws java.io.IOException {
        byte[] b = new byte[8192];
        int n;
        while ((n = in.read(b)) > 0) {
            out.write(b, 0, n);
        }
    }
}
