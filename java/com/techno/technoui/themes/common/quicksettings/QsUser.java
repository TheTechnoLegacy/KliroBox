package com.techno.technoui.themes.common.quicksettings;

import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.ContactsContract;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;

/** Fills the quick-settings "user" tile (FrameLayout: child 0 = ImageView, child 1 = TextView) with the system user's name and photo. */
public final class QsUser {
    static volatile Bitmap cachedPhoto;
    static volatile String cachedName;
    static volatile boolean loading;

    static final java.util.ArrayList<java.lang.ref.WeakReference<View>> TILES = new java.util.ArrayList<java.lang.ref.WeakReference<View>>();
    static boolean registered;
    static android.content.SharedPreferences.OnSharedPreferenceChangeListener prefL;

    public static void apply(final Context c, View tile) {
        if (!(tile instanceof ViewGroup) || ((ViewGroup) tile).getChildCount() < 2) {
            return;
        }
        final Context app = c.getApplicationContext() != null ? c.getApplicationContext() : c;
        ImageView iv = (ImageView) ((ViewGroup) tile).getChildAt(0);
        iv.setTag(iv.getDrawable()); // the theme's default avatar
        synchronized (TILES) {
            TILES.add(new java.lang.ref.WeakReference<View>(tile));
        }
        register(app);
        show(app, tile);
        reload(app);
    }

    static void register(final Context app) {
        if (registered) {
            return;
        }
        registered = true;
        try {
            app.getContentResolver().registerContentObserver(ContactsContract.Profile.CONTENT_URI, true,
                new android.database.ContentObserver(new Handler(Looper.getMainLooper())) {
                    @Override
                    public void onChange(boolean selfChange) {
                        reload(app);
                    }
                });
        } catch (Throwable t) {
        }
        try {
            app.registerReceiver(new android.content.BroadcastReceiver() {
                @Override
                public void onReceive(Context context, android.content.Intent intent) {
                    reload(app);
                }
            }, new android.content.IntentFilter("android.intent.action.USER_INFO_CHANGED"));
        } catch (Throwable t) {
        }
        try {
            prefL = new android.content.SharedPreferences.OnSharedPreferenceChangeListener() {
                public void onSharedPreferenceChanged(android.content.SharedPreferences sp, String key) {
                    if ("qs_default_avatar".equals(key)) {
                        refreshAll(app);
                    }
                }
            };
            QsCfg.sp(app).registerOnSharedPreferenceChangeListener(prefL);
        } catch (Throwable t) {
        }
    }

    static void reload(final Context app) {
        if (loading) {
            return;
        }
        loading = true;
        new Thread(new Runnable() {
            public void run() {
                try {
                    String n = name(app);
                    Bitmap b = photo(app);
                    if (n != null) {
                        cachedName = n;
                    }
                    if (b != null) {
                        cachedPhoto = b;
                    }
                } catch (Throwable t) {
                }
                loading = false;
                refreshAll(app);
            }
        }).start();
    }

    static void refreshAll(final Context app) {
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            public void run() {
                synchronized (TILES) {
                    for (int i = TILES.size() - 1; i >= 0; i--) {
                        View v = TILES.get(i).get();
                        if (v == null) {
                            TILES.remove(i);
                        } else {
                            show(app, v);
                        }
                    }
                }
            }
        });
    }

    static void show(Context app, View tile) {
        ImageView iv = (ImageView) ((ViewGroup) tile).getChildAt(0);
        TextView tv = (TextView) ((ViewGroup) tile).getChildAt(1);
        if (cachedName != null && cachedName.length() > 0) {
            tv.setText(cachedName);
        }
        boolean def = QsCfg.sp(app).getBoolean("qs_default_avatar", false);
        if (!def && cachedPhoto != null) {
            iv.setImageBitmap(cachedPhoto);
        } else if (iv.getTag() instanceof android.graphics.drawable.Drawable) {
            iv.setImageDrawable((android.graphics.drawable.Drawable) iv.getTag());
        }
    }

    static int myUserId() {
        try {
            return (Integer) android.os.UserHandle.class.getMethod("myUserId").invoke(null);
        } catch (Throwable t) {
            return 0;
        }
    }

    static boolean canReadContacts(Context c) {
        return c.checkSelfPermission("android.permission.READ_CONTACTS") == PackageManager.PERMISSION_GRANTED;
    }

    static String name(Context c) {
        String n = null;
        try {
            Object um = c.getSystemService(Context.USER_SERVICE);
            n = (String) um.getClass().getMethod("getUserName").invoke(um);
        } catch (Throwable t) {
        }
        // Owner/primary user: prefer the "Me" profile name when the system only has the generic default
        try {
            if (canReadContacts(c)) {
                Cursor cur = c.getContentResolver().query(ContactsContract.Profile.CONTENT_URI,
                    new String[] {ContactsContract.Profile.DISPLAY_NAME}, null, null, null);
                if (cur != null) {
                    try {
                        if (cur.moveToFirst() && cur.getString(0) != null && cur.getString(0).length() > 0) {
                            return cur.getString(0);
                        }
                    } finally {
                        cur.close();
                    }
                }
            } else {
                QsExtra.root("pm grant " + c.getPackageName() + " android.permission.READ_CONTACTS");
            }
        } catch (Throwable t) {
        }
        return n;
    }

    static Bitmap photo(Context c) {
        int uid = myUserId();
        try {
            Object um = c.getSystemService(Context.USER_SERVICE);
            Bitmap b = (Bitmap) um.getClass().getMethod("getUserIcon", int.class).invoke(um, uid);
            if (b != null) {
                return b;
            }
        } catch (Throwable t) {
        }
        try {
            // rooted phone: the system keeps the user's picture here
            Process p = Runtime.getRuntime().exec(new String[] {"su", "-c", "cat /data/system/users/" + uid + "/photo.png"});
            InputStream in = p.getInputStream();
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) > 0) {
                bo.write(buf, 0, r);
            }
            p.waitFor();
            if (bo.size() > 0) {
                Bitmap b = BitmapFactory.decodeByteArray(bo.toByteArray(), 0, bo.size());
                if (b != null) {
                    return b;
                }
            }
        } catch (Throwable t) {
        }
        try {
            if (canReadContacts(c)) {
                InputStream in = ContactsContract.Contacts.openContactPhotoInputStream(c.getContentResolver(),
                    Uri.withAppendedPath(ContactsContract.Profile.CONTENT_URI, ContactsContract.Contacts.Photo.CONTENT_DIRECTORY).buildUpon().build(), true);
                if (in == null) {
                    in = ContactsContract.Contacts.openContactPhotoInputStream(c.getContentResolver(), ContactsContract.Profile.CONTENT_URI, true);
                }
                if (in != null) {
                    return BitmapFactory.decodeStream(in);
                }
            }
        } catch (Throwable t) {
        }
        return null;
    }
}
