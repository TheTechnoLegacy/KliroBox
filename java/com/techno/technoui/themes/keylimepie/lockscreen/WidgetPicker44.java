package com.techno.technoui.themes.keylimepie.lockscreen;
import com.techno.technoui.themes.common.lockscreen.IcsRoot;
import com.techno.technoui.themes.common.lockscreen.LockScreen;
import com.techno.technoui.themes.common.lockscreen.LockWidgets;
import com.techno.technoui.themes.common.lockscreen.RootShell;

import android.app.Activity;
import android.appwidget.AppWidgetHost;
import android.content.Context;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * In-lock widget chooser: port of KeyguardAppWidgetPickActivity (4.2.2) - a 1-column list of cards (preview 140x80dp +
 * label). The AOSP activity cannot be used (it is a platform activity), so the same list is shown as an overlay page of
 * the lock screen; picking a widget binds it (or asks for root) and adds its page like the real picker's result.
 */
public final class WidgetPicker44 {
    final Context c;
    final LockScreen ls;
    final FrameLayout parent;
    final AppWidgetHost widgetHost;
    View picker;

    WidgetPicker44(Context c, LockScreen ls, FrameLayout parent, AppWidgetHost host) {
        this.c = c;
        this.ls = ls;
        this.parent = parent;
        this.widgetHost = host;
    }

    int dp(int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    int rid(String n, String t) {
        return c.getResources().getIdentifier(n, t, c.getPackageName());
    }

    void addView(View v, ViewGroup.LayoutParams lp) {
        parent.addView(v, lp);
    }

    void removeView(View v) {
        parent.removeView(v);
    }

    void post(Runnable r) {
        parent.post(r);
    }

    /** KeyguardAppWidgetPickActivity (4.2.2): 1-column GridView of cards (preview 140x80dp + label). */
void showPicker() {
        if (picker != null) {
            return;
        }
        final android.appwidget.AppWidgetManager am = android.appwidget.AppWidgetManager.getInstance(c);
        final android.content.pm.PackageManager pm = c.getPackageManager();
        java.util.List<android.appwidget.AppWidgetProviderInfo> all = am.getInstalledProviders();
        final java.util.List<android.appwidget.AppWidgetProviderInfo> kg = new java.util.ArrayList<android.appwidget.AppWidgetProviderInfo>();
        for (android.appwidget.AppWidgetProviderInfo i : all) {
            if ((i.widgetCategory & 2) != 0) {
                kg.add(i);
            }
        }
        final java.text.Collator col = java.text.Collator.getInstance();
        java.util.Collections.sort(kg, new java.util.Comparator<android.appwidget.AppWidgetProviderInfo>() {
            @Override
            public int compare(android.appwidget.AppWidgetProviderInfo a, android.appwidget.AppWidgetProviderInfo b) {
                return col.compare(lab(a, pm), lab(b, pm));
            }
        });
        FrameLayout fl = new FrameLayout(c);
        fl.setClickable(true);
        LinearLayout rootL = new LinearLayout(c);
        rootL.setOrientation(LinearLayout.VERTICAL);
        rootL.setPadding(dp(6), dp(2), dp(6), dp(2));
        android.widget.GridView gv = new android.widget.GridView(c);
        gv.setNumColumns(1);
        gv.setSelector(new android.graphics.drawable.ColorDrawable(0));
        gv.setAdapter(new android.widget.BaseAdapter() {
            public int getCount() {
                return kg.size();
            }
            public Object getItem(int i) {
                return kg.get(i);
            }
            public long getItemId(int i) {
                return i;
            }
            public View getView(int i, View cv, ViewGroup parent) {
                android.appwidget.AppWidgetProviderInfo info = kg.get(i);
                FrameLayout w = new FrameLayout(c);
                LinearLayout card = new LinearLayout(c);
                card.setOrientation(LinearLayout.HORIZONTAL);
                card.setBackgroundResource(rid("kgv_appwidget_item_bg", "drawable"));
                card.setPadding(dp(16), dp(16), dp(16), dp(16));
                ImageView iv = new ImageView(c);
                iv.setScaleType(ImageView.ScaleType.CENTER);
                iv.setImageDrawable(preview(info, pm));
                card.addView(iv, new LinearLayout.LayoutParams(dp(140), dp(80)));
                TextView tv = new TextView(c);
                tv.setTextSize(18);
                tv.setTextColor(0xffffffff);
                tv.setPadding(dp(24), 0, 0, dp(8));
                tv.setGravity(Gravity.LEFT | Gravity.BOTTOM);
                tv.setText(lab(info, pm));
                card.addView(tv, new LinearLayout.LayoutParams(-1, -1));
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-1, -2);
                lp.setMargins(dp(2), dp(2), dp(2), dp(2));
                w.addView(card, lp);
                return w;
            }
        });
        gv.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
            public void onItemClick(android.widget.AdapterView<?> p, View v, int pos, long id) {
                addWidget(kg.get(pos));
            }
        });
        LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(-1, 0, 1f);
        glp.gravity = Gravity.CENTER_HORIZONTAL;
        rootL.addView(gv, glp);
        // keyguard_appwidget_picker_max_width: 800dip
        int sw = c.getResources().getDisplayMetrics().widthPixels;
        FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(Math.min(sw, dp(800)), -1);
        rlp.gravity = Gravity.CENTER_HORIZONTAL;
        fl.addView(rootL, rlp);
        picker = fl;
        addView(fl, new FrameLayout.LayoutParams(-1, -1));
        fl.setAlpha(0f);
        fl.animate().alpha(1f).setDuration(200).start();
    }

    String lab(android.appwidget.AppWidgetProviderInfo i, android.content.pm.PackageManager pm) {
        try {
            String l = i.loadLabel(pm);
            return l == null ? "" : l;
        } catch (Throwable e) {
            return i.label == null ? "" : i.label;
        }
    }

    /** previewImage, else the icon at 56dp (AppWidgetLoader/WidgetPreviewLoader). */
    android.graphics.drawable.Drawable preview(android.appwidget.AppWidgetProviderInfo i, android.content.pm.PackageManager pm) {
        android.graphics.drawable.Drawable d = null;
        try {
            if (Build.VERSION.SDK_INT >= 16 && i.previewImage != 0) {
                d = pm.getDrawable(i.provider.getPackageName(), i.previewImage, null);
            }
        } catch (Throwable e) {
            d = null;
        }
        try {
            if (d == null && i.icon != 0) {
                d = pm.getDrawable(i.provider.getPackageName(), i.icon, null);
            }
        } catch (Throwable e) {
            d = null;
        }
        if (d == null) {
            return null;
        }
        int w = d.getIntrinsicWidth();
        int h = d.getIntrinsicHeight();
        int maxW = dp(140);
        int maxH = dp(80);
        if (w > 0 && h > 0 && (w > maxW || h > maxH)) {
            float sc = Math.min(maxW / (float) w, maxH / (float) h);
            android.graphics.Bitmap bm = android.graphics.Bitmap.createBitmap(Math.max(1, (int) (w * sc)), Math.max(1, (int) (h * sc)), android.graphics.Bitmap.Config.ARGB_8888);
            android.graphics.Canvas cv = new android.graphics.Canvas(bm);
            d.setBounds(0, 0, bm.getWidth(), bm.getHeight());
            d.draw(cv);
            return new android.graphics.drawable.BitmapDrawable(c.getResources(), bm);
        }
        return d;
    }

    void closePicker() {
        if (picker != null) {
            removeView(picker);
            picker = null;
        }
    }

    void addWidget(final android.appwidget.AppWidgetProviderInfo info) {
        closePicker();
        if (info.configure != null) {
            android.widget.Toast.makeText(c, "This widget needs setup: add it in Settings > Lock Screen > Choose widgets", 1).show();
            return;
        }
        final android.appwidget.AppWidgetManager am = android.appwidget.AppWidgetManager.getInstance(c);
        final int id = widgetHost.allocateAppWidgetId();
        boolean ok = false;
        try {
            ok = am.bindAppWidgetIdIfAllowed(id, info.provider);
        } catch (Throwable e) {
            // try root
        }
        if (ok) {
            added(id);
            return;
        }
        new Thread() {
            @Override
            public void run() {
                final boolean r = IcsRoot.enabled(c) && RootShell.bindWidget(c, id, info.provider);
                post(new Runnable() {
                    @Override
                    public void run() {
                        if (r) {
                            added(id);
                        } else {
                            widgetHost.deleteAppWidgetId(id);
                            android.widget.Toast.makeText(c, "Could not add the widget (needs root or permission)", 1).show();
                        }
                    }
                });
            }
        }.start();
    }

    void added(int id) {
        java.util.List<Integer> l = LockWidgets.ids(c);
        int st = LockWidgets.statusIndex(c);
        l.add(0, Integer.valueOf(id));
        LockWidgets.save(c, l);
        if (st >= 0) {
            LockWidgets.setStatusIndex(c, st + 1);
        }
        ls.focusWidget = id;
        if (c instanceof Activity) {
            ((Activity) c).recreate();
        }
    }

}
