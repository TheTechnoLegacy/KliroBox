package com.techno.technoui.themes.keylimepie.recents;
import com.techno.technoui.themes.common.recents.RcItem;
import com.techno.technoui.themes.common.recents.RcStore;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;

/**
 * RecentTasksLoader: the task list comes from RcStore (RcItem) and is handed to the panel directly,
 * so only the default thumbnail / icon and the bookkeeping calls of the original remain.
 */
public final class RecentTasksLoader44 {
    private static RecentTasksLoader44 sInstance;
    private final Drawable mDefaultIcon;
    private final Drawable mDefaultThumbnail;

    static synchronized RecentTasksLoader44 getInstance(Context context) {
        if (sInstance == null) {
            sInstance = new RecentTasksLoader44(context.getApplicationContext() != null ? context.getApplicationContext() : context);
        }
        return sInstance;
    }

    private RecentTasksLoader44(Context context) {
        // same as the original: a transparent thumbnail sized like the real one, and the default activity icon
        int w = context.getResources().getDimensionPixelSize(Rk.r(context, "dimen", "rk44_status_bar_recents_thumbnail_width"));
        int h = context.getResources().getDimensionPixelSize(Rk.r(context, "dimen", "rk44_status_bar_recents_thumbnail_height"));
        Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        b.eraseColor(0x00000000);
        mDefaultThumbnail = new BitmapDrawable(context.getResources(), b);
        mDefaultIcon = context.getPackageManager().getDefaultActivityIcon();
    }

    Drawable getDefaultThumbnail() {
        return mDefaultThumbnail;
    }

    Drawable getDefaultIcon() {
        return mDefaultIcon;
    }

    boolean isFirstScreenful() {
        return false;
    }

    void loadTasksInBackground() {
    }

    void cancelLoadingThumbnailsAndIcons(RecentsPanelView44 caller) {
    }

    void remove(TaskDescription44 td) {
    }
}
