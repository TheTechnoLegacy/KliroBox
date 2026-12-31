package com.techno.technoui.settings.interfaces;
import com.techno.technoui.themes.common.lockscreen.IcsRoot;
import com.techno.technoui.themes.common.lockscreen.LockWidgets;
import com.techno.technoui.themes.common.lockscreen.RootShell;

import android.app.Activity;
import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/** Settings: choose the app widgets shown on the lock screen's widget pages (the real keyguard picker only runs on the locked screen). */
public class LockWidgetsActivity extends Activity {
    static final int REQ_BIND = 1;
    static final int REQ_CONFIG = 2;
    AppWidgetHost host;
    AppWidgetManager mgr;
    LinearLayout list;
    int pendingId = -1;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTitle("Lock screen widgets");
        host = LockWidgets.host(this);
        mgr = AppWidgetManager.getInstance(this);
        ScrollView sv = new ScrollView(this);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        int p = Math.round(16 * getResources().getDisplayMetrics().density);
        list.setPadding(p, p, p, p);
        sv.addView(list);
        setContentView(sv);
        fill();
    }

    TextView header(String s) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(14);
        t.setTextColor(0xff33b5e5);
        t.setPadding(0, 24, 0, 8);
        return t;
    }

    void fill() {
        list.removeAllViews();
        list.addView(header("ON THE LOCK SCREEN (swipe right from the clock)"));
        final List<Integer> ids = LockWidgets.ids(this);
        if (ids.isEmpty()) {
            TextView t = new TextView(this);
            t.setText("No widgets yet.");
            list.addView(t);
        }
        for (final Integer id : ids) {
            AppWidgetProviderInfo info = mgr.getAppWidgetInfo(id.intValue());
            LinearLayout row = new LinearLayout(this);
            row.setGravity(Gravity.CENTER_VERTICAL);
            TextView t = new TextView(this);
            t.setText(info != null ? info.label : "Widget " + id + " (missing)");
            t.setTextSize(18);
            row.addView(t, new LinearLayout.LayoutParams(0, -2, 1f));
            Button rm = new Button(this);
            rm.setText("Remove");
            rm.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    host.deleteAppWidgetId(id.intValue());
                    List<Integer> l = LockWidgets.ids(LockWidgetsActivity.this);
                    l.remove(id);
                    LockWidgets.save(LockWidgetsActivity.this, l);
                    fill();
                }
            });
            row.addView(rm);
            list.addView(row);
        }
        if (ids.size() >= LockWidgets.MAX) {
            return;
        }
        List<AppWidgetProviderInfo> all = mgr.getInstalledProviders();
        List<AppWidgetProviderInfo> kg = new ArrayList<AppWidgetProviderInfo>();
        List<AppWidgetProviderInfo> other = new ArrayList<AppWidgetProviderInfo>();
        for (AppWidgetProviderInfo i : all) {
            if ((i.widgetCategory & 2) != 0) {
                kg.add(i);
            } else {
                other.add(i);
            }
        }
        if (!kg.isEmpty()) {
            list.addView(header("ADD WIDGET"));
            for (AppWidgetProviderInfo i : kg) {
                addItem(i);
            }
        }
        list.addView(header(kg.isEmpty() ? "ADD WIDGET" : "OTHER WIDGETS (not made for the lock screen)"));
        for (AppWidgetProviderInfo i : other) {
            addItem(i);
        }
    }

    void addItem(final AppWidgetProviderInfo info) {
        TextView t = new TextView(this);
        t.setText(info.label);
        t.setTextSize(18);
        t.setPadding(0, 18, 0, 18);
        t.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                start(info.provider);
            }
        });
        list.addView(t);
    }

    void start(ComponentName provider) {
        pendingId = host.allocateAppWidgetId();
        boolean ok = false;
        try {
            ok = mgr.bindAppWidgetIdIfAllowed(pendingId, provider);
        } catch (Throwable t) {
            // ask below
        }
        if (!ok) {
            final int id = pendingId;
            final ComponentName prov = provider;
            new Thread() {
                @Override
                public void run() {
                    final boolean r = IcsRoot.enabled(LockWidgetsActivity.this) && RootShell.bindWidget(LockWidgetsActivity.this, id, prov);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            if (r) {
                                afterBind();
                            } else {
                                askBind(prov);
                            }
                        }
                    });
                }
            }.start();
            return;
        }
        if (ok) {
            afterBind();
        } else {
            Intent i = new Intent(AppWidgetManager.ACTION_APPWIDGET_BIND);
            i.putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, pendingId);
            i.putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER, provider);
            try {
                startActivityForResult(i, REQ_BIND);
            } catch (Throwable t) {
                host.deleteAppWidgetId(pendingId);
                pendingId = -1;
            }
        }
    }

    void askBind(ComponentName provider) {
        Intent i = new Intent(AppWidgetManager.ACTION_APPWIDGET_BIND);
        i.putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, pendingId);
        i.putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER, provider);
        try {
            startActivityForResult(i, REQ_BIND);
        } catch (Throwable t) {
            host.deleteAppWidgetId(pendingId);
            pendingId = -1;
        }
    }

    void afterBind() {
        AppWidgetProviderInfo info = mgr.getAppWidgetInfo(pendingId);
        if (info != null && info.configure != null) {
            try {
                host.startAppWidgetConfigureActivityForResult(this, pendingId, 0, REQ_CONFIG, null);
                return;
            } catch (Throwable t) {
                // add without configuring
            }
        }
        done(true);
    }

    void done(boolean ok) {
        if (pendingId >= 0) {
            if (ok) {
                List<Integer> l = LockWidgets.ids(this);
                l.add(Integer.valueOf(pendingId));
                LockWidgets.save(this, l);
            } else {
                host.deleteAppWidgetId(pendingId);
            }
        }
        pendingId = -1;
        fill();
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        if (req == REQ_BIND) {
            if (res == RESULT_OK) {
                afterBind();
            } else {
                done(false);
            }
        } else if (req == REQ_CONFIG) {
            done(res == RESULT_OK);
        }
    }
}
