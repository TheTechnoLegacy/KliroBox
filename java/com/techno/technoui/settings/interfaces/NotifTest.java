package com.techno.technoui.settings.interfaces;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.widget.Toast;

/** "Test notification" in Notification settings: posts a high-priority notification so the active theme can show it. */
public final class NotifTest {
    static final String CHANNEL = "techno_test_notification";
    static final int ID = 7101;

    public static void post(Context c) {
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (Build.VERSION.SDK_INT >= 24 && !nm.areNotificationsEnabled()) {
                Toast.makeText(c, "Notifications are blocked for this app in Android settings", Toast.LENGTH_LONG).show();
                return;
            }
            Notification.Builder b;
            if (Build.VERSION.SDK_INT >= 26) {
                // NotificationChannel (API 26) through reflection: the compile-only SDK jar predates it
                Class<?> cc = Class.forName("android.app.NotificationChannel");
                Object ch = cc.getConstructor(String.class, CharSequence.class, int.class)
                        .newInstance(CHANNEL, "Test notification", 4); // IMPORTANCE_HIGH
                cc.getMethod("enableVibration", boolean.class).invoke(ch, true);
                NotificationManager.class.getMethod("createNotificationChannel", cc).invoke(nm, ch);
                b = Notification.Builder.class.getConstructor(Context.class, String.class).newInstance(c, CHANNEL);
            } else {
                b = new Notification.Builder(c);
                b.setPriority(Notification.PRIORITY_HIGH);
                b.setDefaults(Notification.DEFAULT_ALL);
            }
            Intent open = new Intent(c, NotificationSettingsActivity.class);
            open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            int fl = Build.VERSION.SDK_INT >= 23 ? PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
                    : PendingIntent.FLAG_UPDATE_CURRENT;
            PendingIntent pi = PendingIntent.getActivity(c, 0, open, fl);
            String text = "This is a test notification. Swipe it away or tap it to open the notification settings.";
            b.setSmallIcon(c.getResources().getIdentifier("ic_launcher", "drawable", c.getPackageName()));
            b.setContentTitle("Test notification");
            b.setContentText("This is a test notification.");
            b.setTicker("Test notification");
            b.setStyle(new Notification.BigTextStyle().bigText(text));
            b.setContentIntent(pi);
            b.setAutoCancel(true);
            b.setWhen(System.currentTimeMillis());
            b.addAction(android.R.drawable.ic_menu_preferences, "Settings", pi);
            nm.notify(ID, b.build());
        } catch (Throwable t) {
            Toast.makeText(c, "Could not post the test notification", Toast.LENGTH_LONG).show();
        }
    }
}
