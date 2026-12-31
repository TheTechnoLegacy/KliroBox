package com.techno.technoui.themes.common.notification;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.service.notification.StatusBarNotification;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.PopupWindow;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Jelly Bean notification long-press (PhoneStatusBar.getNotificationLongClicker): a Holo PopupMenu anchored on the
 * notification with the single item "App info" (R.menu.notification_popup_menu); it opens the application details
 * (startApplicationDetailsActivity) and collapses the panel.
 */
public final class AppInfoPopup {
    static PopupWindow open;

    static void dismissOpen() {
        if (open != null) {
            try {
                open.dismiss();
            } catch (Throwable t) {
                // ignore
            }
            open = null;
        }
    }

    /**
     * The popup is NOT focusable (the PopupMenu of the real SystemUI is modal, but here the panel is an overlay window
     * that closes when it loses focus): a Holo dark popup menu look-alike with the single item "App info".
     */
    static void show(final View anchor, StatusBarNotification sbn) {
        try {
            if (open != null) {
                open.dismiss();
                open = null;
            }
            final String pkg = sbn.getPackageName();
            if (pkg == null || anchor.getWindowToken() == null) {
                return;
            }
            final Context c = anchor.getContext();
            final float d = c.getResources().getDisplayMetrics().density;
            TextView item = new TextView(c);
            item.setText("App info");
            item.setTextColor(0xffffffff);
            item.setTextSize(18);
            item.setGravity(Gravity.CENTER_VERTICAL);
            item.setMinHeight((int) (48 * d));
            item.setMinWidth((int) (180 * d));
            item.setPadding((int) (16 * d), 0, (int) (16 * d), 0);
            StateListDrawable sl = new StateListDrawable();
            sl.addState(new int[] {android.R.attr.state_pressed}, new ColorDrawable(0x6633b5e5));
            sl.addState(new int[0], new ColorDrawable(0));
            item.setBackgroundDrawable(sl);
            final PopupWindow pw = new PopupWindow(item, ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT, false);
            Drawable bg = null;
            try {
                int id = Resources.getSystem().getIdentifier("menu_dropdown_panel_holo_dark", "drawable", "android");
                if (id != 0) {
                    bg = Resources.getSystem().getDrawable(id);
                }
            } catch (Throwable t) {
                bg = null;
            }
            if (bg == null) {
                bg = new ColorDrawable(0xff323232);
            }
            pw.setBackgroundDrawable(bg);
            pw.setOutsideTouchable(true);
            pw.setClippingEnabled(false);
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    pw.dismiss();
                    startDetails(c, pkg);
                    collapse(anchor);
                }
            });
            pw.setOnDismissListener(new PopupWindow.OnDismissListener() {
                @Override
                public void onDismiss() {
                    if (open == pw) {
                        open = null;
                    }
                }
            });
            open = pw;
            pw.showAsDropDown(anchor, 0, 0);
        } catch (Throwable t) {
            Toast.makeText(anchor.getContext(), "App info: " + t, Toast.LENGTH_LONG).show();
        }
    }

    static void startDetails(Context c, String pkg) {
        try {
            Intent it = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts("package", pkg, null));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
            c.startActivity(it);
        } catch (Throwable t) {
            Toast.makeText(c, "App info: " + t, Toast.LENGTH_LONG).show();
        }
    }

    /** animateCollapsePanels: close the theme's notification panel (the view above the notification with collapse()) */
    static void collapse(View v) {
        ViewParent p = v.getParent();
        while (p != null) {
            try {
                p.getClass().getMethod("collapse").invoke(p);
                return;
            } catch (Throwable t) {
                p = p.getParent();
            }
        }
    }
}
