package com.techno.technoui.settings.interfaces;
import com.techno.technoui.themes.common.quicksettings.QsCfg;
import com.techno.technoui.themes.common.quicksettings.QsExtra;
import com.techno.technoui.themes.common.quicksettings.QsUser;

import android.app.ActionBar;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.AdapterView.OnItemClickListener;
import android.widget.ArrayAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;

/**
 * Port of CyanogenMod 10.2 Settings QuickSettingsTiles (Settings > Notification drawer > Quick settings >
 * Tiles and layout): a draggable grid, a trailing Add tile that turns into Delete while dragging, a
 * "Choose a tile" dialog and a Reset menu item with confirmation.
 */
public class QsSettingsActivity extends Activity {
    private static final int MENU_RESET = Menu.FIRST;
    static final String[] PREVIEW = {"jb_qs_default_user", "jb_qs_brightness_auto_off", "jb_qs_settings",
        "jb_qs_wifi_full_4", "jb_qs_signal_full_4", "jb_qs_auto_rotate", "jb_qs_battery_100",
        "jb_qs_airplane_off", "jb_qs_bluetooth_on", "jb_qs_alarm_on", "kk_qs_location_on"};


    private QsDragGrid mDragView;
    private FrameLayout mContainer;
    private TileAdapter mTileAdapter;
    float dp;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTitle("Tiles and layout");
        dp = getResources().getDisplayMetrics().density;
        ActionBar ab = getActionBar();
        if (ab != null) {
            ab.setDisplayHomeAsUpEnabled(true);
        }
        mContainer = new FrameLayout(this);
        mContainer.setClipChildren(false);
        mContainer.setClipToPadding(false);
        mDragView = new QsDragGrid(this);
        mDragView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER_HORIZONTAL));
        int h = 110;
        Configuration cf = getResources().getConfiguration();
        if (cf.orientation == Configuration.ORIENTATION_LANDSCAPE) {
            h = 100;
        }
        if (cf.smallestScreenWidthDp >= 380) {
            h = 124;
        }
        mDragView.setCellHeight(d(h));
        mDragView.setCellGap(d(4));
        mDragView.setColumnCount(QsCfg.perRow(this));
        mContainer.addView(mDragView);
        mContainer.setPadding(20, 0, 20, 0);
        setContentView(mContainer);
        mTileAdapter = new TileAdapter(this);
        genTiles();
        mDragView.setOnRearrangeListener(new QsDragGrid.OnRearrangeListener() {
            public void onRearrange(int oldIndex, int newIndex) {
                ArrayList<Integer> tiles = current();
                if (oldIndex < 0 || oldIndex >= tiles.size()) {
                    return;
                }
                Integer oldTile = tiles.remove(oldIndex);
                tiles.add(Math.min(newIndex, tiles.size()), oldTile);
                save(tiles);
            }

            public void onDelete(int index) {
                ArrayList<Integer> tiles = current();
                if (index >= 0 && index < tiles.size()) {
                    tiles.remove(index);
                }
                save(tiles);
                if (tiles.isEmpty()) {
                    // the panel falls back to the defaults when no tile is left
                    mDragView.post(new Runnable() {
                        public void run() {
                            genTiles();
                        }
                    });
                }
            }
        });
        mDragView.setOnItemClickListener(new OnItemClickListener() {
            public void onItemClick(AdapterView<?> arg0, View arg1, int arg2, long arg3) {
                if (arg2 != mDragView.getChildCount() - 1) {
                    return;
                }
                AlertDialog.Builder builder = new AlertDialog.Builder(QsSettingsActivity.this);
                builder.setTitle("Choose a tile").setAdapter(mTileAdapter, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, final int position) {
                        ArrayList<Integer> curr = current();
                        int id = mTileAdapter.getTileId(position);
                        if (!curr.contains(id)) {
                            curr.add(id);
                            save(curr);
                            addTile(id, true);
                        }
                    }
                });
                builder.create().show();
            }
        });
    }

    int d(float v) {
        return (int) (v * dp + 0.5f);
    }

    ArrayList<Integer> current() {
        ArrayList<Integer> l = new ArrayList<Integer>();
        for (int v : QsCfg.ids(this)) {
            l.add(v);
        }
        return l;
    }

    void save(ArrayList<Integer> tiles) {
        StringBuilder sb = new StringBuilder();
        for (int id : tiles) {
            if (sb.length() > 0) {
                sb.append(',');
            }
            sb.append(id);
        }
        QsCfg.sp(this).edit().putString(QsCfg.KEY, sb.toString()).commit();
    }

    void genTiles() {
        mDragView.removeAllViews();
        for (int id : QsCfg.ids(this)) {
            addTile(id, false);
        }
        addAddTile();
    }

    int drawableId(String name) {
        return getResources().getIdentifier(name, "drawable", getPackageName());
    }

    /** quick_settings_tile_generic.xml */
    View generic(String title, Drawable top, int topRes) {
        FrameLayout tileView = new FrameLayout(this);
        tileView.setBackgroundColor(0xAA222222);
        TextView name = new TextView(this);
        name.setTag("tile_textview");
        name.setTextSize(12);
        name.setAllCaps(true);
        name.setGravity(Gravity.CENTER);
        name.setPaddingRelative(d(6), 0, d(6), d(2));
        name.setCompoundDrawablePadding(d(12));
        name.setTextColor(0xFFCCCCCC);
        name.setSingleLine(false);
        name.setMaxLines(2);
        name.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        name.setHorizontalFadingEdgeEnabled(true);
        name.setText(title);
        if (top != null) {
            name.setCompoundDrawablesRelativeWithIntrinsicBounds(null, top, null, null);
        } else {
            name.setCompoundDrawablesRelativeWithIntrinsicBounds(0, topRes, 0, 0);
        }
        tileView.addView(name, new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER));
        return tileView;
    }

    /** quick_settings_tile_user.xml */
    View user(String title, Drawable d) {
        FrameLayout f = new FrameLayout(this);
        f.setBackgroundColor(0xAA222222);
        ImageView iv = new ImageView(this);
        iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
        iv.setImageDrawable(d);
        f.addView(iv, new FrameLayout.LayoutParams(-1, -1));
        TextView tv = new TextView(this);
        tv.setTag("tile_textview");
        tv.setTextSize(12);
        tv.setAllCaps(true);
        tv.setGravity(Gravity.CENTER);
        tv.setBackgroundColor(0x55000000);
        tv.setTextColor(0xFFCCCCCC);
        tv.setText(title);
        f.addView(tv, new FrameLayout.LayoutParams(-1, -2, Gravity.CENTER_HORIZONTAL | Gravity.BOTTOM));
        return f;
    }

    void addAddTile() {
        mDragView.addView(generic("Add", null, drawableId("qs_cm_menu_add")), mDragView.getChildCount());
    }

    void addTile(int id, boolean newTile) {
        View tileView;
        String title = QsCfg.NAMES[id];
        if (id == 0) {
            Drawable d = null;
            try {
                d = getResources().getDrawable(drawableId("jb_qs_default_user"));
            } catch (Throwable t) {
            }
            tileView = user(title, d);
            QsUser.apply(this, tileView);
        } else {
            ImageView tmp = new ImageView(this);
            TextView tt = new TextView(this);
            icon(id, tmp, tt);
            tileView = generic(title, tmp.getDrawable(), 0);
        }
        mDragView.addView(tileView, newTile ? mDragView.getChildCount() - 1 : mDragView.getChildCount());
    }

    void icon(int id, ImageView iv, TextView tv) {
        if (id >= 11) {
            QsExtra.apply(this, id, iv, tv);
            return;
        }
        try {
            int rid = drawableId(PREVIEW[id]);
            if (rid != 0) {
                iv.setImageResource(rid);
            }
        } catch (Throwable t) {
        }
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        menu.add(0, MENU_RESET, 0, "Reset")
            .setIcon(drawableId("qs_cm_settings_backup"))
            .setAlphabeticShortcut('r')
            .setShowAsAction(MenuItem.SHOW_AS_ACTION_IF_ROOM | MenuItem.SHOW_AS_ACTION_WITH_TEXT);
        return true;
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem item) {
        if (item.getItemId() == android.R.id.home) {
            finish();
            return true;
        }
        if (item.getItemId() == MENU_RESET) {
            resetTiles();
            return true;
        }
        return super.onOptionsItemSelected(item);
    }

    private void resetTiles() {
        AlertDialog.Builder alert = new AlertDialog.Builder(this);
        alert.setTitle("Reset");
        alert.setMessage("Restore the default displayed tiles and layout?");
        alert.setPositiveButton("OK", new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialog, int id) {
                QsCfg.sp(QsSettingsActivity.this).edit().remove(QsCfg.KEY).commit();
                genTiles();
            }
        });
        alert.setNegativeButton("Cancel", null);
        alert.create().show();
    }

    private static class TileAdapter extends ArrayAdapter<String> {
        private final int[] ids = new int[QsCfg.COUNT];
        private final String[] titles = new String[QsCfg.COUNT];

        public TileAdapter(Context context) {
            super(context, android.R.layout.simple_list_item_1);
            Integer[] idx = new Integer[QsCfg.COUNT];
            for (int i = 0; i < idx.length; i++) {
                idx[i] = i;
            }
            final Collator collator = Collator.getInstance();
            collator.setDecomposition(Collator.CANONICAL_DECOMPOSITION);
            collator.setStrength(Collator.PRIMARY);
            Arrays.sort(idx, new Comparator<Integer>() {
                public int compare(Integer a, Integer b) {
                    return collator.compare(QsCfg.NAMES[a], QsCfg.NAMES[b]);
                }
            });
            for (int i = 0; i < idx.length; i++) {
                ids[i] = idx[i];
                titles[i] = QsCfg.NAMES[idx[i]];
            }
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            View v = super.getView(position, convertView, parent);
            v.setEnabled(isEnabled(position));
            return v;
        }

        @Override
        public int getCount() {
            return QsCfg.COUNT;
        }

        @Override
        public String getItem(int position) {
            return titles[position];
        }

        public int getTileId(int position) {
            return ids[position];
        }

        @Override
        public boolean isEnabled(int position) {
            for (int v : QsCfg.ids(getContext())) {
                if (v == ids[position]) {
                    return false;
                }
            }
            return true;
        }
    }
}
