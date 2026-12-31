package com.techno.technoui.themes.keylimepie.recents;
import com.techno.technoui.themes.common.recents.RcItem;
import com.techno.technoui.themes.common.recents.RcStore;
import com.techno.technoui.themes.common.recents.RcStyle;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;

import java.util.ArrayList;
import java.util.List;

/**
 * Android 4.4 Recents: the real SystemUI RecentsPanelView / RecentsVerticalScrollView / SwipeHelper (android-4.4_r1)
 * inflated from the real status_bar_recent_panel layout. This class plays the part of RecentsActivity
 * (TouchOutsideListener, dismissAndGoHome / dismissAndGoBack, TOGGLE intent -> show) and of RecentTasksLoader
 * (task list + thumbnails come from RcStore).
 */
public final class Recents44 extends FrameLayout implements RcStyle.Panel, RecentsPanelView44.Host {
    private final RecentsPanelView44 panel;
    private final ArrayList<TaskDescription44> tasks = new ArrayList<TaskDescription44>();

    public Recents44(AccessibilityService s, List<RcItem> items) {
        super(s);
        Context themed = new ContextThemeWrapper(s, android.R.style.Theme_Holo);
        View v = LayoutInflater.from(themed).inflate(Rk.r(s, "layout", "rk44_status_bar_recent_panel"), this, false);
        panel = (RecentsPanelView44) v;
        panel.setHost(this);
        panel.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View v, MotionEvent ev) {
                final int action = ev.getAction();
                if (action == MotionEvent.ACTION_OUTSIDE
                        || (action == MotionEvent.ACTION_DOWN
                        && !panel.isInContentArea((int) ev.getX(), (int) ev.getY()))) {
                    dismissAndGoHome();
                    return true;
                }
                return false;
            }
        });
        addView(panel, new FrameLayout.LayoutParams(-1, -1));
        RecentTasksLoader44 loader = RecentTasksLoader44.getInstance(s);
        for (RcItem it : items) {
            TaskDescription44 td = new TaskDescription44(it.taskId, it.taskId, null, null, it.pkg, null);
            td.item = it;
            td.setLabel(it.label);
            td.setIcon(it.icon);
            td.setThumbnail(it.thumb != null ? new BitmapDrawable(s.getResources(), it.thumb) : loader.getDefaultThumbnail());
            tasks.add(td);
        }
    }

    // ---- RcStyle.Panel
    public void enter() {
        // TOGGLE_RECENTS_INTENT: show(true, loadedTasks, firstScreenful, waitingForWindowAnimation)
        panel.show(true, new ArrayList<TaskDescription44>(tasks), false, true);
        for (TaskDescription44 td : tasks) {
            td.setLoaded(true);
            panel.onTaskThumbnailLoaded(td);
        }
        // WINDOW_ANIMATION_START_INTENT
        panel.onWindowAnimationStart();
    }

    public void thumb(RcItem it, Bitmap b) {
        for (TaskDescription44 td : tasks) {
            if (td.item == it) {
                td.setThumbnail(new BitmapDrawable(getResources(), b));
                panel.replaceThumbnail(td);
            }
        }
    }

    // ---- RecentsPanelView44.Host (RecentsActivity / SystemUI side)
    public void dismissAndGoHome() {
        panel.show(false);
        RcStyle.hide(false);
        try {
            RcStyle.svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_HOME);
        } catch (Throwable t) {
            // ignore
        }
    }

    public void dismissAndGoBack() {
        panel.show(false);
        RcStyle.hide(false);
    }

    public void launch(TaskDescription44 td, Bundle opts) {
        try {
            Intent i = getContext().getPackageManager().getLaunchIntentForPackage(td.packageName);
            if (i != null) {
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY);
                if (opts != null) {
                    RcStyle.svc.startActivity(i, opts);
                } else {
                    RcStyle.svc.startActivity(i);
                }
            }
        } catch (Throwable t) {
            RcStyle.startApp(td.packageName);
        }
        RcStyle.hide(true);
    }

    public void remove(TaskDescription44 td) {
        tasks.remove(td);
        if (td.item != null) {
            RcStyle.remove(td.item);
        }
    }

    public void appInfo(String pkg) {
        try {
            Intent i = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.fromParts("package", pkg, null));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            RcStyle.hide(true);
            RcStyle.svc.startActivity(i);
        } catch (Throwable t) {
            // ignore
        }
    }
}
