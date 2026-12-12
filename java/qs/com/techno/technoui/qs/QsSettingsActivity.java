package com.techno.technoui.qs;

import android.app.ActionBar;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;

/** Quick settings editor shown as a live preview of the panel: tap a tile to move/remove, "+" to add. */
public class QsSettingsActivity extends Activity {
    static final String[] PREVIEW = {"jb_qs_default_user", "jb_qs_brightness_auto_off", "jb_qs_settings",
        "jb_qs_wifi_full_4", "jb_qs_signal_full_4", "jb_qs_auto_rotate", "jb_qs_battery_100",
        "jb_qs_airplane_off", "jb_qs_bluetooth_on", "jb_qs_alarm_on", "kk_qs_location_on"};

    final ArrayList<Integer> order = new ArrayList<Integer>();
    LinearLayout grid;
    float dp;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTitle("Quick settings");
        dp = getResources().getDisplayMetrics().density;
        ActionBar ab = getActionBar();
        if (ab != null) {
            ab.setDisplayHomeAsUpEnabled(true);
        }
        for (int v : QsCfg.ids(this)) {
            order.add(v);
        }
        ScrollView sv = new ScrollView(this);
        sv.setBackgroundColor(Color.BLACK);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        TextView hint = new TextView(this);
        hint.setText("Preview of the panel. Tap a tile to move or remove it, tap + to add tiles.");
        hint.setTextColor(0xffaaaaaa);
        hint.setTextSize(13);
        hint.setPadding(d(16), d(12), d(16), d(8));
        root.addView(hint);
        grid = new LinearLayout(this);
        grid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams gp = new LinearLayout.LayoutParams(-1, -2);
        gp.setMargins(d(-2), d(-2), d(-2), d(16));
        root.addView(grid, gp);
        sv.addView(root);
        setContentView(sv);
        rebuild();
    }

    int d(float v) {
        return (int) (v * dp + 0.5f);
    }

    void rebuild() {
        grid.removeAllViews();
        int per = QsCfg.perRow(this);
        ArrayList<Object> cells = new ArrayList<Object>(order);
        if (order.size() < QsCfg.COUNT) {
            cells.add("+");
        }
        for (int i = 0; i < cells.size(); i += per) {
            LinearLayout row = new LinearLayout(this);
            for (int j = 0; j < per; j++) {
                int k = i + j;
                if (k < cells.size()) {
                    row.addView(tile(cells.get(k), k), cp());
                } else {
                    row.addView(new View(this), cp());
                }
            }
            grid.addView(row, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    LinearLayout.LayoutParams cp() {
        int h = 110;
        android.content.res.Configuration cf = getResources().getConfiguration();
        if (cf.orientation == android.content.res.Configuration.ORIENTATION_LANDSCAPE) {
            h = 100;
        }
        if (cf.smallestScreenWidthDp >= 380) {
            h = 124;
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, d(h), 1f);
        lp.setMargins(d(2), d(2), d(2), d(2));
        return lp;
    }

    Drawable bg() {
        StateListDrawable s = new StateListDrawable();
        s.addState(new int[] {android.R.attr.state_pressed}, new ColorDrawable(0xff212121));
        s.addState(new int[0], new ColorDrawable(0xff161616));
        return s;
    }

    View tile(Object o, final int pos) {
        View res;
        if (o instanceof String) {
            TextView tv = new TextView(this);
            tv.setText("+");
            tv.setTextSize(40);
            tv.setTextColor(0xff777777);
            tv.setGravity(Gravity.CENTER);
            tv.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    add();
                }
            });
            res = tv;
        } else {
            final int id = (Integer) o;
            String name = QsCfg.NAMES[id];
            if (id == 0) {
                FrameLayout f = new FrameLayout(this);
                ImageView av = new ImageView(this);
                try {
                    av.setImageResource(getResources().getIdentifier("jb_qs_default_user", "drawable", getPackageName()));
                } catch (Throwable t) {
                }
                av.setScaleType(ImageView.ScaleType.CENTER_CROP);
                f.addView(av, new FrameLayout.LayoutParams(-1, -1));
                TextView tv = new TextView(this);
                tv.setText(name);
                tv.setSingleLine(true);
                tv.setTextSize(12);
                tv.setTextColor(0xffcccccc);
                tv.setBackgroundColor(0xcc000000);
                tv.setGravity(Gravity.CENTER);
                tv.setPadding(d(4), d(4), d(4), d(4));
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-1, -2);
                lp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
                f.addView(tv, lp);
                res = f;
            } else {
                LinearLayout l = new LinearLayout(this);
                l.setOrientation(LinearLayout.VERTICAL);
                ImageView iv = new ImageView(this);
                iv.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(d(32), d(32));
                ip.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
                ip.topMargin = d(27);
                ip.bottomMargin = d(17);
                l.addView(iv, ip);
                TextView tv = new TextView(this);
                tv.setText(name);
                tv.setAllCaps(true);
                tv.setTextSize(12);
                tv.setTextColor(0xffcccccc);
                tv.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
                tv.setPadding(d(6), 0, d(6), 0);
                l.addView(tv, new LinearLayout.LayoutParams(-1, -2));
                icon(id, iv, tv);
                res = l;
            }
            res.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    menu(pos);
                }
            });
        }
        res.setBackgroundDrawable(bg());
        return res;
    }

    void icon(int id, ImageView iv, TextView tv) {
        if (id >= 11) {
            QsExtra.apply(this, id, iv, tv);
            iv.setAlpha(1f);
            return;
        }
        try {
            int rid = getResources().getIdentifier(PREVIEW[id], "drawable", getPackageName());
            if (rid != 0) {
                iv.setImageResource(rid);
            }
        } catch (Throwable t) {
        }
    }

    void menu(final int pos) {
        new AlertDialog.Builder(this).setTitle(QsCfg.NAMES[order.get(pos)])
            .setItems(new String[] {"Move earlier", "Move later", "Remove"}, new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dlg, int which) {
                    if (which == 2) {
                        if (order.size() > 1) {
                            order.remove(pos);
                        }
                    } else {
                        int to = pos + (which == 0 ? -1 : 1);
                        if (to >= 0 && to < order.size()) {
                            Integer x = order.remove(pos);
                            order.add(to, x);
                        }
                    }
                    save();
                    rebuild();
                }
            }).show();
    }

    void add() {
        final ArrayList<Integer> rest = new ArrayList<Integer>();
        ArrayList<String> names = new ArrayList<String>();
        for (int i = 0; i < QsCfg.COUNT; i++) {
            if (!order.contains(i)) {
                rest.add(i);
                names.add(QsCfg.NAMES[i]);
            }
        }
        new AlertDialog.Builder(this).setTitle("Add tile")
            .setItems(names.toArray(new String[0]), new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dlg, int which) {
                    order.add(rest.get(which));
                    save();
                    rebuild();
                }
            }).show();
    }

    void save() {
        StringBuilder sb = new StringBuilder();
        for (int id : order) {
            if (sb.length() > 0) {
                sb.append(',');
            }
            sb.append(id);
        }
        QsCfg.sp(this).edit().putString(QsCfg.KEY, sb.toString()).commit();
    }

    @Override
    public boolean onCreateOptionsMenu(Menu m) {
        m.add(0, 1, 0, "Reset to default");
        return true;
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem i) {
        if (i.getItemId() == android.R.id.home) {
            finish();
            return true;
        }
        if (i.getItemId() == 1) {
            QsCfg.sp(this).edit().remove(QsCfg.KEY).commit();
            order.clear();
            for (int v : QsCfg.ids(this)) {
                order.add(v);
            }
            rebuild();
            return true;
        }
        return super.onOptionsItemSelected(i);
    }
}
