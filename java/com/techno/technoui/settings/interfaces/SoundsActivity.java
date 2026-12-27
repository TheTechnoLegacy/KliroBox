package com.techno.technoui.settings.interfaces;
import com.techno.technoui.themes.common.sound.SoundFx;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceActivity;
import android.preference.PreferenceScreen;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/** Interface > Sounds. */
public class SoundsActivity extends PreferenceActivity {
    static final String[] EV = {"tap", "lock", "unlock", "plug", "unplug", "shot"};
    String pending;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        addPreferencesFromResource(getResources().getIdentifier("sounds_preferences", "xml", getPackageName()));
        for (int i = 0; i < EV.length; i++) {
            final String ev = EV[i];
            Preference p = findPreference("snd_" + ev);
            if (p != null) {
                p.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
                    @Override
                    public boolean onPreferenceChange(Preference pr, Object v) {
                        String m = String.valueOf(v);
                        if ("custom".equals(m)) {
                            pending = ev;
                            Intent in = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                            in.addCategory(Intent.CATEGORY_OPENABLE);
                            in.setType("audio/*");
                            startActivityForResult(in, 91);
                            return false;
                        }
                        SoundFx.play(SoundsActivity.this, ev, m, true);
                        return true;
                    }
                });
            }
        }
        Preference pk = findPreference("sounds_pack");
        if (pk != null) {
            pk.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
                @Override
                public boolean onPreferenceChange(Preference pr, Object v) {
                    // Persist first so the preview uses the new pack.
                    getPreferenceManager().getSharedPreferences().edit().putString("sounds_pack", String.valueOf(v)).commit();
                    SoundFx.play(SoundsActivity.this, "unlock", "default", true);
                    return true;
                }
            });
        }
    }

    @Override
    public boolean onPreferenceTreeClick(PreferenceScreen s, Preference p) {
        if ("snd_perm".equals(p.getKey())) {
            requestPermissions(new String[]{"android.permission.READ_EXTERNAL_STORAGE"}, 92);
            return true;
        }
        return super.onPreferenceTreeClick(s, p);
    }

    @Override
    protected void onActivityResult(int req, int res, Intent d) {
        if (req != 91 || pending == null) {
            return;
        }
        String ev = pending;
        pending = null;
        if (res != Activity.RESULT_OK || d == null || d.getData() == null) {
            return;
        }
        try {
            Uri u = d.getData();
            InputStream in = getContentResolver().openInputStream(u);
            File f = new File(getFilesDir(), "snd_" + ev);
            OutputStream out = new FileOutputStream(f);
            byte[] buf = new byte[8192];
            int n;
            long tot = 0;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                tot += n;
                if (tot > 4 * 1024 * 1024) {
                    break;
                }
            }
            out.close();
            in.close();
            ListPreference lp = (ListPreference) findPreference("snd_" + ev);
            lp.setValue("custom");
            SoundFx.play(this, ev, "custom", true);
        } catch (Throwable t) {
            Toast.makeText(this, "Couldn't read that file", Toast.LENGTH_SHORT).show();
        }
    }
}
