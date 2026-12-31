package com.techno.technoui.themes.common.recents;
import com.techno.technoui.themes.keylimepie.recents.Recents44;

import android.accessibilityservice.AccessibilityService;
import android.animation.ValueAnimator;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.techno.technoui.themes.gingerbread.statusbar.G23StatusBar;
import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/**
 * Recents screens for the Android 4.0 / 4.4 / 5.1 themes, shown in an accessibility overlay dialog.
 * 4.0 + 4.4: SystemUI RecentsPanelView (status_bar_recent_panel / status_bar_recent_item, android-4.0.4_r2.1 and 4.4_r1).
 * 5.1: SystemUI recents.views (TaskStackView + TaskStackViewLayoutAlgorithm curve, TaskView header), android-5.1.1_r38.
 */
public final class RcStyle {
    static final Handler H = new Handler(Looper.getMainLooper());
    public static AccessibilityService svc;
    static Context ui;
    static Dialog dialog;
    static View root;
    static int style;
    static int gen;
    static boolean rcvOn;
    static float density = 1f;

    static final android.content.BroadcastReceiver closeRcv = new android.content.BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            if (!"recentapps".equals(i.getStringExtra("reason"))) {
                hide(false);
            }
        }
    };

    public static boolean isShowing() {
        return root != null;
    }

    static int styleOf(Context c) {
        try {
            String t = IcsSettings.prefs(c).getString("theme", "");
            if ("android_40".equals(t)) {
                return 40;
            }
            if ("android_44".equals(t)) {
                return 44;
            }
            if ("android_51".equals(t)) {
                return 51;
            }
        } catch (Throwable t) {
            // ignore
        }
        return 0;
    }

    /** Hook at the top of Rc.perform. @return true when handled here. */
    public static boolean perform(AccessibilityService s, int action) {
        try {
            if (isShowing()) {
                hide(false);
                return action == 3 || action == 1;
            }
            if (action == 3 && Rc.enabled(s) && styleOf(s) != 0) {
                show(s);
                return true;
            }
        } catch (Throwable t) {
            hide(true);
        }
        return false;
    }

    static int dp(float v) {
        return Math.round(v * density);
    }

    static Drawable art(String name) {
        try {
            Resources r = ui.getResources();
            return r.getDrawable(r.getIdentifier(name, "drawable", ui.getPackageName()));
        } catch (Throwable t) {
            return new ColorDrawable(0);
        }
    }

    // ------------------------------------------------------------------------------------ show / hide
    public static void show(final AccessibilityService s) {
        if (root != null) {
            return;
        }
        svc = s;
        style = styleOf(s);
        density = s.getResources().getDisplayMetrics().density;
        gen++;
        final int g = gen;
        Context themed = new android.view.ContextThemeWrapper(s, android.R.style.Theme_DeviceDefault);
        ui = s;
        final WindowManager wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        DisplayMetrics dm = new DisplayMetrics();
        wm.getDefaultDisplay().getRealMetrics(dm);
        int top = 0;
        try {
            top = G23StatusBar.heightPx(s);
        } catch (Throwable t) {
            top = dp(24);
        }
        boolean port = s.getResources().getConfiguration().orientation != Configuration.ORIENTATION_LANDSCAPE;
        int bottom = 0;
        try {
            if (IcsSettings.isNavBarEnabled(s) && port) {
                bottom = IcsSettings.navBarThicknessPx(s, true);
            }
        } catch (Throwable t) {
            // no nav bar
        }
        final int w = dm.widthPixels;
        final int h = dm.heightPixels - top - bottom;

        List<RcItem> quick = RcStore.merged(s);
        FrameLayout r;
        if (style == 51) {
            r = new Stack51(s, w, h, quick);
        } else if (style == 44) {
            r = new Recents44(s, quick);
        } else {
            r = new ListPanel(s, quick);
        }
        root = r;
        final Dialog d = new Dialog(themed) {
            @Override
            public void onBackPressed() {
                RcStyle.hide(false);
            }
        };
        dialog = d;
        Window win = d.getWindow();
        win.requestFeature(Window.FEATURE_NO_TITLE);
        win.setBackgroundDrawable(new ColorDrawable(0));
        win.setType(2032);
        win.setFlags(0x20000, 0x20000); // ALT_FOCUSABLE_IM
        win.setTitle("Recents");
        d.setContentView(r);
        WindowManager.LayoutParams p = win.getAttributes();
        p.width = w;
        p.height = h;
        p.gravity = Gravity.TOP | Gravity.LEFT;
        p.y = top;
        win.setAttributes(p);
        win.setFlags(0, WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        win.setFlags(0x100 | 0x200, 0x100 | 0x200);
        win.setWindowAnimations(0);
        d.show();
        try {
            s.registerReceiver(closeRcv, new android.content.IntentFilter(Intent.ACTION_CLOSE_SYSTEM_DIALOGS));
            rcvOn = true;
        } catch (Throwable x) {
            rcvOn = false;
        }
        ((Panel) r).enter();
        loadThumbs(quick, g, (Panel) r);
    }

    public static void hide(boolean now) {
        final View v = root;
        if (v == null) {
            return;
        }
        root = null;
        gen++;
        if (rcvOn) {
            rcvOn = false;
            try {
                svc.unregisterReceiver(closeRcv);
            } catch (Throwable x) {
                // ignore
            }
        }
        final Dialog d = dialog;
        dialog = null;
        final Runnable remove = new Runnable() {
            public void run() {
                try {
                    if (d != null) {
                        d.dismiss();
                    }
                } catch (Throwable t) {
                    // gone
                }
            }
        };
        if (now) {
            remove.run();
            return;
        }
        Animation a = new AlphaAnimation(1f, 0f);
        a.setInterpolator(new AccelerateInterpolator());
        a.setDuration(style == 51 ? 150 : 200);
        v.startAnimation(a);
        H.postDelayed(remove, a.getDuration() + 20);
    }

    // ------------------------------------------------------------------------------------ data
    public interface Panel {
        void enter();

        void thumb(RcItem it, Bitmap b);
    }

    static void loadThumbs(final List<RcItem> items, final int g, final Panel panel) {
        if (!Rc.root(svc)) {
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    List<RcItem> rt = RcStore.fromRoot(svc);
                    HashMap<String, Integer> ids = new HashMap<String, Integer>();
                    for (RcItem x : rt) {
                        ids.put(x.pkg, x.taskId);
                    }
                    for (RcItem it : items) {
                        Integer id = ids.get(it.pkg);
                        if (id != null) {
                            it.taskId = id;
                        }
                    }
                    RcStore.scanSnaps();
                    for (final RcItem it : items) {
                        if (g != gen) {
                            return;
                        }
                        Bitmap b = RcStore.thumbs.get(it.pkg);
                        if (b == null) {
                            b = RcStore.loadThumb(it);
                        }
                        if (b != null) {
                            RcStore.thumbs.put(it.pkg, b);
                            final Bitmap fb = b;
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (g == gen) {
                                        panel.thumb(it, fb);
                                    }
                                }
                            });
                        }
                    }
                } catch (Throwable t) {
                    // keep what we have
                }
            }
        }).start();
    }

    public static void startApp(String pkg) {
        try {
            Intent i = svc.getPackageManager().getLaunchIntentForPackage(pkg);
            if (i != null) {
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | 0x00100000);
                svc.startActivity(i, android.app.ActivityOptions.makeCustomAnimation(svc, 0x10a0000, 0x10a0001).toBundle());
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    static void launch(RcItem it) {
        startApp(it.pkg);
        hide(true);
    }

    public static void remove(final RcItem it) {
        final AccessibilityService sv = svc;
        final boolean rt = Rc.root(sv);
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (rt) {
                        String rm = "";
                        if (it.taskId > 0) {
                            rm = "am task remove " + it.taskId + " 2>/dev/null; cmd activity task remove " + it.taskId
                                    + " 2>/dev/null; am stack remove " + it.taskId + " 2>/dev/null; ";
                        }
                        RcStore.su(rm + "am force-stop " + it.pkg + "; am kill " + it.pkg);
                    } else {
                        ((android.app.ActivityManager) sv.getSystemService(Context.ACTIVITY_SERVICE))
                                .killBackgroundProcesses(it.pkg);
                    }
                } catch (Throwable t) {
                    // ignore
                }
            }
        }).start();
        synchronized (RcStore.dismissed) {
            RcStore.dismissed.add(it.pkg);
        }
        try {
            List<String> l = RcStore.mru(svc);
            l.remove(it.pkg);
            RcStore.saveMru(svc, l);
        } catch (Throwable t) {
            // ignore
        }
    }

    static void appInfo(RcItem it) {
        try {
            Intent i = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS",
                    android.net.Uri.fromParts("package", it.pkg, null));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            hide(true);
            svc.startActivity(i);
        } catch (Throwable t) {
            // ignore
        }
    }

    static void menu(View anchor, final RcItem it, final Runnable dismiss) {
        try {
            PopupMenu pm = new PopupMenu(new android.view.ContextThemeWrapper(svc,
                    style == 51 ? android.R.style.Theme_Material : android.R.style.Theme_DeviceDefault), anchor);
            pm.getMenu().add(0, 1, 0, "Remove from list");
            pm.getMenu().add(0, 2, 1, "App info");
            pm.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() {
                @Override
                public boolean onMenuItemClick(android.view.MenuItem m) {
                    if (m.getItemId() == 1) {
                        dismiss.run();
                    } else {
                        appInfo(it);
                    }
                    return true;
                }
            });
            pm.show();
        } catch (Throwable t) {
            // ignore
        }
    }

    // ------------------------------------------------------------------------------------ 4.0 / 4.4 list
    public static final class ListPanel extends FrameLayout implements Panel {
        final LinearLayout list;
        final ScrollView scroller;
        final TextView none;
        final HashMap<String, ImageView> thumbs = new HashMap<String, ImageView>();
        final ArrayList<RcItem> items = new ArrayList<RcItem>();
        View[] firstParts;
        final String pre;

        ListPanel(Context c, List<RcItem> its) {
            super(c);
            pre = style == 44 ? "kk_" : "ics_";
            items.addAll(its);
            // recents_bg_protect: status_bar_recents_background gradient (angle 90 = bottom -> top)
            GradientDrawable gd = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,
                    style == 44 ? new int[] {0xe0000000, 0x99000000} : new int[] {0xe6000000, 0xc0000000});
            setBackgroundDrawable(gd);
            scroller = new ScrollView(c);
            scroller.setFillViewport(true);
            scroller.setVerticalScrollBarEnabled(false);
            scroller.setVerticalFadingEdgeEnabled(true);
            scroller.setFadingEdgeLength(style == 44 ? dp(10) : dp(24));
            scroller.setOverScrollMode(View.OVER_SCROLL_NEVER);
            scroller.setClipChildren(false);
            scroller.setClipToPadding(false);
            list = new LinearLayout(c);
            list.setOrientation(LinearLayout.VERTICAL);
            list.setGravity(Gravity.BOTTOM);
            list.setClipChildren(false);
            list.setClipToPadding(false);
            scroller.addView(list, new ViewGroup.LayoutParams(-1, -1));
            addView(scroller, new FrameLayout.LayoutParams(-1, -1));
            none = new TextView(c);
            none.setText("No recent apps");
            none.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 20);
            none.setTextColor(0xff33b5e5); // holo_blue_light
            none.setGravity(Gravity.CENTER_HORIZONTAL);
            none.setVisibility(View.GONE);
            FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(-2, -2);
            nlp.gravity = Gravity.CENTER;
            addView(none, nlp);
            build();
            setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    hide(false);
                }
            });
        }

        void build() {
            list.removeAllViews();
            thumbs.clear();
            // stackFromBottom: oldest at the top, most recent at the bottom
            for (int i = items.size() - 1; i >= 0; i--) {
                list.addView(item(items.get(i)), new LinearLayout.LayoutParams(-1, -2));
            }
            none.setVisibility(items.isEmpty() ? View.VISIBLE : View.GONE);
            if (list.getChildCount() > 0) {
                View last = list.getChildAt(list.getChildCount() - 1);
                firstParts = (View[]) last.getTag();
            }
            scroller.post(new Runnable() {
                @Override
                public void run() {
                    scroller.fullScroll(View.FOCUS_DOWN);
                }
            });
        }

        @Override
        public void enter() {
            Animation a = new AlphaAnimation(0f, 1f);
            a.setInterpolator(new DecelerateInterpolator());
            a.setDuration(style == 44 ? 250 : 200);
            startAnimation(a);
            // RecentsPanelView.show: icon + label of the primary activity slide in (status_bar_recents_app_icon_translate_distance 35dip)
            if (firstParts != null) {
                for (View x : firstParts) {
                    if (x != null) {
                        x.setAlpha(0f);
                        x.setTranslationX(-dp(35));
                        x.animate().alpha(1f).translationX(0f).setDuration(250)
                                .setInterpolator(new DecelerateInterpolator()).setStartDelay(100);
                    }
                }
            }
        }

        @Override
        public void thumb(RcItem it, Bitmap b) {
            ImageView iv = thumbs.get(it.pkg);
            if (iv == null) {
                return;
            }
            iv.setBackgroundDrawable(null);
            iv.setScaleType(ImageView.ScaleType.MATRIX);
            iv.setImageBitmap(b);
            int w = dp(164);
            int h = dp(145);
            float sc = Math.max(w / (float) b.getWidth(), h / (float) b.getHeight());
            Matrix m = new Matrix();
            m.setScale(sc, sc);
            m.postTranslate((w - b.getWidth() * sc) / 2f, 0f);
            iv.setImageMatrix(m);
        }

        View item(final RcItem it) {
            final Context c = getContext();
            FrameLayout outer = new FrameLayout(c);
            outer.setClipChildren(false);
            outer.setClipToPadding(false);
            RelativeLayout rl = new RelativeLayout(c);
            rl.setClipChildren(false);
            FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(-2, -2);
            rlp.gravity = Gravity.CENTER_HORIZONTAL;
            outer.addView(rl, rlp);
            final int labelId = View.generateViewId();
            final int thumbId = View.generateViewId();
            final int iconId = View.generateViewId();
            final int lineId = View.generateViewId();

            TextView label = new TextView(c);
            label.setId(labelId);
            label.setText(it.label);
            label.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 14);
            label.setTextColor(0xffffffff);
            label.setSingleLine(true);
            label.setEllipsize(android.text.TextUtils.TruncateAt.END);
            label.setPadding(0, dp(2), 0, 0);
            RelativeLayout.LayoutParams llp = new RelativeLayout.LayoutParams(dp(88), -2);
            llp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
            llp.addRule(RelativeLayout.ALIGN_TOP, iconId);
            rl.addView(label, llp);

            final FrameLayout thumbFrame = new FrameLayout(c);
            thumbFrame.setId(thumbId);
            thumbFrame.setBackgroundDrawable(art(pre + "recents_thumbnail_bg"));
            StateListDrawable fg = new StateListDrawable();
            fg.addState(new int[] {android.R.attr.state_selected}, art(pre + "recents_thumbnail_bg_press"));
            fg.addState(new int[] {android.R.attr.state_pressed}, art(pre + "recents_thumbnail_bg_press"));
            fg.addState(new int[0], new ColorDrawable(0));
            thumbFrame.setForeground(fg);
            ImageView img = new ImageView(c);
            img.setBackgroundColor(0x88000000); // status_bar_recents_app_thumbnail_background
            thumbFrame.addView(img, new FrameLayout.LayoutParams(dp(164), dp(145)));
            RelativeLayout.LayoutParams tlp = new RelativeLayout.LayoutParams(-2, -2);
            tlp.addRule(RelativeLayout.ALIGN_PARENT_TOP);
            tlp.addRule(RelativeLayout.RIGHT_OF, labelId);
            tlp.leftMargin = dp(20);
            rl.addView(thumbFrame, tlp);
            thumbs.put(it.pkg, img);
            Bitmap cached = RcStore.thumbs.get(it.pkg);
            if (cached != null && Rc.root(c)) {
                thumb(it, cached);
            }

            View line = new View(c);
            line.setId(lineId);
            line.setBackgroundColor(0x99ffffff); // recents_callout_line
            RelativeLayout.LayoutParams lnp = new RelativeLayout.LayoutParams(dp(88), dp(1));
            lnp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
            lnp.addRule(RelativeLayout.LEFT_OF, thumbId);
            lnp.addRule(RelativeLayout.BELOW, labelId);
            lnp.rightMargin = dp(3);
            lnp.topMargin = dp(3);
            rl.addView(line, lnp);

            ImageView icon = new ImageView(c);
            icon.setId(iconId);
            icon.setImageDrawable(it.icon);
            icon.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            icon.setAdjustViewBounds(true);
            icon.setMaxWidth(dp(48));
            icon.setMaxHeight(dp(48));
            RelativeLayout.LayoutParams ilp = new RelativeLayout.LayoutParams(-2, -2);
            ilp.addRule(RelativeLayout.RIGHT_OF, labelId);
            ilp.topMargin = dp(8);
            rl.addView(icon, ilp);

            TextView desc = new TextView(c);
            desc.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 14);
            desc.setTextColor(0xffffffff);
            desc.setSingleLine(true);
            RelativeLayout.LayoutParams dlp = new RelativeLayout.LayoutParams(dp(88), -2);
            dlp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
            dlp.addRule(RelativeLayout.BELOW, lineId);
            dlp.topMargin = dp(3);
            rl.addView(desc, dlp);

            outer.setTag(new View[] {icon, label, line});
            outer.setOnTouchListener(new ItemTouch(outer, thumbFrame, it));
            return outer;
        }

        public final class ItemTouch implements View.OnTouchListener {
            final View v;
            final View thumb;
            final RcItem it;
            float downX, downY;
            boolean swiping, longFired;
            final Runnable lp = new Runnable() {
                @Override
                public void run() {
                    longFired = true;
                    thumb.setPressed(false);
                    menu(thumb, it, new Runnable() {
                        public void run() {
                            dismissItem(1);
                        }
                    });
                }
            };

            ItemTouch(View v, View thumb, RcItem it) {
                this.v = v;
                this.thumb = thumb;
                this.it = it;
            }

            void dismissItem(int dir) {
                remove(it);
                items.remove(it);
                v.animate().translationX(dir * v.getWidth()).alpha(0f).setDuration(200)
                        .setInterpolator(new android.view.animation.LinearInterpolator())
                        .withEndAction(new Runnable() {
                            @Override
                            public void run() {
                                list.removeView(v);
                                none.setVisibility(list.getChildCount() == 0 ? View.VISIBLE : View.GONE);
                            }
                        });
            }

            @Override
            public boolean onTouch(View view, MotionEvent e) {
                float slop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downX = e.getRawX();
                        downY = e.getRawY();
                        swiping = false;
                        longFired = false;
                        // only the thumbnail / header area reacts (RecentsPanelView), the rest closes the panel on tap
                        thumb.setPressed(true);
                        H.postDelayed(lp, ViewConfiguration.getLongPressTimeout());
                        return true;
                    case MotionEvent.ACTION_MOVE: {
                        float dx = e.getRawX() - downX;
                        float dy = e.getRawY() - downY;
                        if (!swiping && Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy)) {
                            swiping = true;
                            H.removeCallbacks(lp);
                            thumb.setPressed(false);
                            if (v.getParent() != null) {
                                v.getParent().requestDisallowInterceptTouchEvent(true);
                            }
                        } else if (!swiping && Math.abs(dy) > slop) {
                            H.removeCallbacks(lp);
                            thumb.setPressed(false);
                            return false; // let the ScrollView take over
                        }
                        if (swiping) {
                            v.setTranslationX(dx);
                            v.setAlpha(Math.max(0f, 1f - Math.abs(dx) / Math.max(1f, 0.5f * v.getWidth())));
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_UP: {
                        H.removeCallbacks(lp);
                        thumb.setPressed(false);
                        float dx = e.getRawX() - downX;
                        if (swiping) {
                            if (Math.abs(dx) > 0.4f * v.getWidth()) {
                                dismissItem(dx > 0 ? 1 : -1);
                            } else {
                                v.animate().translationX(0f).alpha(1f).setDuration(150);
                            }
                        } else if (!longFired) {
                            launch(it);
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_CANCEL:
                        H.removeCallbacks(lp);
                        thumb.setPressed(false);
                        v.animate().translationX(0f).alpha(1f).setDuration(150);
                        return true;
                    default:
                        return true;
                }
            }
        }
    }

    // ------------------------------------------------------------------------------------ 5.1 overview
    static final int STACK_PRECISION = 250;
    static final float STACK_XSCALE = 1.75f;
    static final float STACK_LOGBASE = 3000f;
    static final float PEEK_MIN_SCALE = 0.8f;
    static float[] xp;
    static float[] px;

    static void initCurve() {
        if (xp != null) {
            return;
        }
        float[] xpl = new float[STACK_PRECISION + 1];
        float[] pxl = new float[STACK_PRECISION + 1];
        float[] fx = new float[STACK_PRECISION + 1];
        float step = 1f / STACK_PRECISION;
        float x = 0;
        for (int i = 0; i <= STACK_PRECISION; i++) {
            fx[i] = logFunc(x);
            x += step;
        }
        float pLength = 0;
        float[] dx = new float[STACK_PRECISION + 1];
        dx[0] = 0;
        for (int i = 1; i < STACK_PRECISION; i++) {
            dx[i] = (float) Math.sqrt(Math.pow(fx[i] - fx[i - 1], 2) + Math.pow(step, 2));
            pLength += dx[i];
        }
        float p = 0;
        pxl[0] = 0f;
        pxl[STACK_PRECISION] = 1f;
        for (int i = 1; i <= STACK_PRECISION; i++) {
            p += Math.abs(dx[i] / pLength);
            pxl[i] = p;
        }
        int xStep = 0;
        p = 0;
        xpl[0] = 0f;
        xpl[STACK_PRECISION] = 1f;
        for (int pStep = 0; pStep < STACK_PRECISION; pStep++) {
            while (xStep < STACK_PRECISION) {
                if (pxl[xStep] > p) {
                    break;
                }
                xStep++;
            }
            if (xStep == 0) {
                xpl[pStep] = 0;
            } else {
                float fraction = (p - pxl[xStep - 1]) / (pxl[xStep] - pxl[xStep - 1]);
                x = (xStep - 1 + fraction) * step;
                xpl[pStep] = x;
            }
            p += step;
        }
        px = pxl;
        xp = xpl;
    }

    static float reverse(float x) {
        return (-x * STACK_XSCALE) + 1;
    }

    static float logFunc(float x) {
        return 1f - (float) (Math.pow(STACK_LOGBASE, reverse(x))) / STACK_LOGBASE;
    }

    public static final class Card extends FrameLayout {
        RcItem item;
        ImageView thumb;
        View header;
        TextView title;
        ImageView iconV;
        ImageView dismissV;
        float p;
        boolean vis;
        float tScale, tY;

        Card(Context c) {
            super(c);
        }
    }

    public static final class XDraw extends Drawable {
        final Paint pt = new Paint(Paint.ANTI_ALIAS_FLAG);

        XDraw(int color) {
            pt.setColor(color);
            pt.setStyle(Paint.Style.STROKE);
            pt.setStrokeWidth(2f * density);
            pt.setStrokeCap(Paint.Cap.SQUARE);
        }

        @Override
        public void draw(Canvas cv) {
            Rect b = getBounds();
            float s = Math.min(b.width(), b.height());
            float m = s * (6f / 24f);
            cv.drawLine(b.left + m, b.top + m, b.right - m, b.bottom - m, pt);
            cv.drawLine(b.right - m, b.top + m, b.left + m, b.bottom - m, pt);
        }

        @Override
        public void setAlpha(int a) {
            pt.setAlpha(a);
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
            pt.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    static int primaryColor(Context c, String pkg) {
        try {
            PackageManager pm = c.getPackageManager();
            Intent li = pm.getLaunchIntentForPackage(pkg);
            ResolveInfo ri = li == null ? null : pm.resolveActivity(li, 0);
            Context pc = c.createPackageContext(pkg, 0);
            Resources.Theme t = pc.getResources().newTheme();
            int th = 0;
            if (ri != null) {
                th = ri.activityInfo.getThemeResource();
                if (th == 0) {
                    th = ri.activityInfo.applicationInfo.theme;
                }
            }
            if (th != 0) {
                t.applyStyle(th, true);
                TypedValue tv = new TypedValue();
                if (t.resolveAttribute(android.R.attr.colorPrimary, tv, true)
                        && tv.type >= TypedValue.TYPE_FIRST_COLOR_INT && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return 0xff000000 | tv.data;
                }
            }
        } catch (Throwable x) {
            // fall through
        }
        return 0xffe6e6e6; // recents_task_bar_default_background_color
    }

    static boolean lightText(int bg) {
        float r = Color.red(bg) / 255f, g = Color.green(bg) / 255f, b = Color.blue(bg) / 255f;
        r = r <= 0.03928f ? r / 12.92f : (float) Math.pow((r + 0.055f) / 1.055f, 2.4);
        g = g <= 0.03928f ? g / 12.92f : (float) Math.pow((g + 0.055f) / 1.055f, 2.4);
        b = b <= 0.03928f ? b / 12.92f : (float) Math.pow((b + 0.055f) / 1.055f, 2.4);
        float l = 0.2126f * r + 0.7152f * g + 0.0722f * b;
        return 1.05f / (l + 0.05f) >= 3f; // contrast against white
    }

    public static final class Stack51 extends FrameLayout implements Panel {
        final int W, H;
        final Rect visible = new Rect();
        final Rect stackRect = new Rect();
        final Rect taskRect = new Rect();
        final ArrayList<Card> cards = new ArrayList<Card>(); // 0 = back-most, last = front-most
        final TextView empty;
        float minP, maxP, scroll;
        float betweenOff;
        final int barH;
        VelocityTracker vt;
        float lastY, downX, downY;
        boolean dragging;
        Card downCard;
        ValueAnimator flingAnim;

        Stack51(Context c, int w, int h, List<RcItem> its) {
            super(c);
            W = w;
            H = h;
            initCurve();
            barH = dp(56);
            setBackgroundColor(0x99000000);
            setClipChildren(false);
            setClipToPadding(false);
            empty = new TextView(c);
            empty.setText("Your recent screens appear here");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            empty.setTextColor(0xffffffff);
            empty.setGravity(Gravity.CENTER);
            empty.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
            empty.setBackgroundColor(0x80000000);
            empty.setVisibility(View.GONE);
            visible.set(0, 0, W, H);
            stackRect.set(visible);
            int widthPad = (int) (0.03333f * stackRect.width());
            stackRect.inset(widthPad, dp(16));
            int size = stackRect.width();
            taskRect.set(stackRect.left, stackRect.top, stackRect.left + size, stackRect.top + size);
            betweenOff = 0.5f * taskRect.height();
            // task list: front-most = most recent = last
            for (int i = its.size() - 1; i >= 0; i--) {
                cards.add(makeCard(c, its.get(i)));
            }
            for (Card cd : cards) {
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(taskRect.width(), taskRect.height());
                lp.leftMargin = taskRect.left;
                lp.topMargin = taskRect.top;
                addView(cd, lp);
            }
            addView(empty, new FrameLayout.LayoutParams(-1, -1));
            computeRange();
            scroll = initialScroll();
            update(false);
        }

        // ---- layout algorithm (TaskStackViewLayoutAlgorithm)
        int curveY(float p) {
            if (p < 0 || p > 1) {
                return visible.top + (int) (p * visible.height());
            }
            float pIndex = p * STACK_PRECISION;
            int fl = (int) Math.floor(pIndex);
            int ce = (int) Math.ceil(pIndex);
            float xf = 0;
            if (fl < STACK_PRECISION && ce != fl) {
                float pf = (pIndex - fl) / (ce - fl);
                xf = (xp[ce] - xp[fl]) * pf;
            }
            return visible.top + (int) ((xp[fl] + xf) * visible.height());
        }

        float yToP(int y) {
            float x = (float) (y - visible.top) / visible.height();
            if (x < 0 || x > 1) {
                return x;
            }
            float xi = x * STACK_PRECISION;
            int fl = (int) Math.floor(xi);
            int ce = (int) Math.ceil(xi);
            float pf = 0;
            if (fl < STACK_PRECISION && ce != fl) {
                pf = (px[ce] - px[fl]) * ((xi - fl) / (ce - fl));
            }
            return px[fl] + pf;
        }

        float scaleAt(float p) {
            if (p < 0) {
                return PEEK_MIN_SCALE;
            }
            if (p > 1) {
                return 1f;
            }
            return PEEK_MIN_SCALE + p * (1f - PEEK_MIN_SCALE);
        }

        void computeRange() {
            int n = cards.size();
            if (n == 0) {
                minP = maxP = 0;
                return;
            }
            int taskH = taskRect.height();
            float pAtBottom = yToP(visible.bottom);
            float pBetween = pAtBottom - yToP(visible.bottom - (int) betweenOff);
            float pTaskH = pAtBottom - yToP(visible.bottom - taskH);
            float pNav = pAtBottom - yToP(visible.bottom - (visible.bottom - stackRect.bottom));
            float pFront = 0.5f;
            for (int i = 0; i < n; i++) {
                cards.get(i).p = pFront;
                if (i < n - 1) {
                    pFront += pBetween;
                }
            }
            maxP = pFront - ((1f - pTaskH - pNav));
            minP = n == 1 ? Math.max(maxP, 0f) : 0f;
            frontP = pFront;
        }

        float frontP;

        float initialScroll() {
            float s = frontP - 0.825f;
            return Math.min(maxP, Math.max(0, s));
        }

        void update(boolean animate) {
            int n = cards.size();
            float[] prevP = {Float.NaN};
            boolean prevHas = false;
            for (int i = n - 1; i >= 0; i--) {
                Card cd = cards.get(i);
                float pRel = cd.p - scroll;
                float pB = Math.max(0, Math.min(pRel, 1f));
                boolean visibleNow = true;
                if (pRel > 1f) {
                    visibleNow = false;
                } else if (pRel < 0f && prevHas && prevP[0] <= 0f) {
                    visibleNow = false;
                }
                prevP[0] = pRel;
                prevHas = true;
                float sc = scaleAt(pB);
                int scaleYOffset = (int) (((1f - sc) * taskRect.height()) / 2);
                float ty = curveY(pB) - visible.top - scaleYOffset;
                float tz = Math.max(dp(20), dp(20) + pB * (dp(80) - dp(20)));
                cd.tScale = sc;
                cd.tY = ty;
                cd.vis = visibleNow;
                if (!visibleNow) {
                    cd.setVisibility(View.INVISIBLE);
                    continue;
                }
                cd.setVisibility(View.VISIBLE);
                if (animate) {
                    cd.animate().translationY(ty).scaleX(sc).scaleY(sc).setDuration(250)
                            .setInterpolator(new DecelerateInterpolator(1.5f));
                } else {
                    cd.setTranslationY(ty);
                    cd.setScaleX(sc);
                    cd.setScaleY(sc);
                }
                cd.setTranslationZ(tz);
            }
            empty.setVisibility(n == 0 ? View.VISIBLE : View.GONE);
        }

        Card makeCard(Context c, final RcItem it) {
            final Card cd = new Card(c);
            cd.item = it;
            cd.setBackgroundColor(0xffffffff);
            cd.setClipChildren(true);
            final int r = dp(2);
            cd.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View v, Outline o) {
                    o.setRoundRect(0, 0, v.getWidth(), v.getHeight(), r);
                }
            });
            cd.setClipToOutline(true);
            ImageView th = new ImageView(c);
            th.setScaleType(ImageView.ScaleType.MATRIX);
            cd.addView(th, new FrameLayout.LayoutParams(-1, -1));
            cd.thumb = th;
            int bg = primaryColor(c, it.pkg);
            boolean light = lightText(bg);
            int fg = light ? 0xffeeeeee : 0xcc000000;
            FrameLayout hd = new FrameLayout(c);
            hd.setBackgroundColor(bg);
            ImageView ic = new ImageView(c);
            ic.setImageDrawable(it.icon);
            ic.setPadding(dp(8), dp(8), dp(8), dp(8));
            ic.setScaleType(ImageView.ScaleType.FIT_CENTER);
            FrameLayout.LayoutParams ilp = new FrameLayout.LayoutParams(dp(48), dp(48));
            ilp.gravity = Gravity.CENTER_VERTICAL | Gravity.LEFT;
            ilp.leftMargin = dp(8);
            hd.addView(ic, ilp);
            TextView tt = new TextView(c);
            tt.setText(it.label);
            tt.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            tt.setTextColor(fg);
            tt.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            tt.setSingleLine(true);
            tt.setEllipsize(android.text.TextUtils.TruncateAt.END);
            FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(-1, -2);
            tlp.gravity = Gravity.CENTER_VERTICAL | Gravity.LEFT;
            tlp.leftMargin = dp(64);
            tlp.rightMargin = dp(64);
            hd.addView(tt, tlp);
            ImageView dm = new ImageView(c);
            dm.setPadding(dp(12), dp(12), dp(12), dp(12));
            dm.setImageDrawable(new XDraw(light ? 0xffeeeeee : 0x99000000));
            FrameLayout.LayoutParams dlp = new FrameLayout.LayoutParams(dp(48), dp(48));
            dlp.gravity = Gravity.CENTER_VERTICAL | Gravity.RIGHT;
            dlp.rightMargin = dp(4);
            hd.addView(dm, dlp);
            dm.setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    removeCard(cd, 1);
                }
            });
            FrameLayout.LayoutParams hlp = new FrameLayout.LayoutParams(-1, barH);
            hlp.gravity = Gravity.TOP;
            cd.addView(hd, hlp);
            cd.header = hd;
            cd.title = tt;
            cd.iconV = ic;
            cd.dismissV = dm;
            Bitmap cached = RcStore.thumbs.get(it.pkg);
            if (cached != null && Rc.root(c)) {
                setThumb(cd, cached);
            }
            return cd;
        }

        void setThumb(Card cd, Bitmap b) {
            cd.thumb.setImageBitmap(b);
            int w = taskRect.width();
            float sc = w / (float) b.getWidth(); // fit width, top aligned (config_recents_thumbnail_image_fits_to_xy = false)
            Matrix m = new Matrix();
            m.setScale(sc, sc);
            cd.thumb.setImageMatrix(m);
        }

        @Override
        public void thumb(RcItem it, Bitmap b) {
            for (Card cd : cards) {
                if (cd.item == it) {
                    setThumb(cd, b);
                }
            }
        }

        @Override
        public void enter() {
            // task_enter_from_app: cards rise in from below, staggered
            int k = 0;
            for (int i = cards.size() - 1; i >= 0; i--) {
                final Card cd = cards.get(i);
                if (!cd.vis) {
                    continue;
                }
                float ty = cd.tY;
                cd.setTranslationY(ty + dp(96));
                cd.setAlpha(0f);
                cd.animate().translationY(ty).alpha(1f).setDuration(225).setStartDelay(k * 12)
                        .setInterpolator(new DecelerateInterpolator(1.5f));
                k++;
            }
            empty.setAlpha(0f);
            empty.animate().alpha(1f).setDuration(225);
        }

        void removeCard(final Card cd, int dir) {
            if (!cards.contains(cd)) {
                return;
            }
            remove(cd.item);
            int idx = cards.indexOf(cd);
            cards.remove(cd);
            cd.animate().translationX(dir * dp(100)).alpha(0f).setDuration(250)
                    .setInterpolator(new AccelerateInterpolator())
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            removeView(cd);
                        }
                    });
            computeRange();
            scroll = Math.max(minP, Math.min(scroll, maxP));
            update(true);
        }

        Card cardAt(float x, float y) {
            for (int i = cards.size() - 1; i >= 0; i--) {
                Card cd = cards.get(i);
                if (!cd.vis || cd.getAlpha() < 0.5f) {
                    continue;
                }
                float cx = cd.getLeft() + cd.getWidth() / 2f + cd.getTranslationX();
                float cy = cd.getTop() + cd.getHeight() / 2f + cd.getTranslationY();
                float hw = cd.getWidth() * cd.getScaleX() / 2f;
                float hh = cd.getHeight() * cd.getScaleY() / 2f;
                if (x >= cx - hw && x <= cx + hw && y >= cy - hh && y <= cy + hh) {
                    return cd;
                }
            }
            return null;
        }

        boolean swipeCard;
        float swipeStartTx;

        @Override
        public boolean onInterceptTouchEvent(MotionEvent e) {
            return false;
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            float slop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
            if (vt == null) {
                vt = VelocityTracker.obtain();
            }
            vt.addMovement(e);
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    if (flingAnim != null) {
                        flingAnim.cancel();
                    }
                    downX = e.getX();
                    downY = e.getY();
                    lastY = downY;
                    dragging = false;
                    swipeCard = false;
                    downCard = cardAt(downX, downY);
                    if (downCard != null && downY - (downCard.getTop() + downCard.tY) < 0) {
                        // fine, tap on card
                    }
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    float dx = e.getX() - downX;
                    float dy = e.getY() - downY;
                    if (!dragging && !swipeCard) {
                        if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) && downCard != null) {
                            swipeCard = true;
                        } else if (Math.abs(dy) > slop) {
                            dragging = true;
                            lastY = e.getY();
                        }
                    }
                    if (swipeCard && downCard != null) {
                        downCard.setTranslationX(dx);
                        downCard.setAlpha(Math.max(0f, 1f - Math.abs(dx) / (0.7f * downCard.getWidth())));
                    } else if (dragging) {
                        float dP = yToP((int) lastY) - yToP((int) e.getY());
                        lastY = e.getY();
                        float ns = scroll + dP;
                        if (ns < minP || ns > maxP) {
                            ns = scroll + dP / 3f; // overscroll resistance
                        }
                        scroll = ns;
                        update(false);
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL: {
                    vt.computeCurrentVelocity(1000, ViewConfiguration.get(getContext()).getScaledMaximumFlingVelocity());
                    float vy = vt.getYVelocity();
                    float vx = vt.getXVelocity();
                    vt.recycle();
                    vt = null;
                    boolean up = e.getActionMasked() == MotionEvent.ACTION_UP;
                    if (swipeCard && downCard != null) {
                        float dx = downCard.getTranslationX();
                        boolean far = Math.abs(dx) > 0.5f * downCard.getWidth()
                                || (Math.abs(vx) > ViewConfiguration.get(getContext()).getScaledMinimumFlingVelocity() * 4
                                && Math.signum(vx) == Math.signum(dx));
                        if (up && far) {
                            removeCardSwiped(downCard, dx > 0 ? 1 : -1);
                        } else {
                            downCard.animate().translationX(0f).alpha(1f).setDuration(150);
                        }
                    } else if (dragging) {
                        float target = scroll;
                        if (up) {
                            int y0 = H / 2;
                            target = scroll + (yToP(y0) - yToP(y0 + (int) (vy * 0.25f)));
                        }
                        target = Math.max(minP, Math.min(target, maxP));
                        animateScroll(target);
                    } else if (up) {
                        if (downCard != null) {
                            launch(downCard.item);
                        } else {
                            hide(false);
                        }
                    }
                    downCard = null;
                    return true;
                }
                default:
                    return true;
            }
        }

        void removeCardSwiped(final Card cd, int dir) {
            if (!cards.contains(cd)) {
                return;
            }
            remove(cd.item);
            cards.remove(cd);
            cd.animate().translationX(dir * cd.getWidth()).alpha(0f).setDuration(200)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            removeView(cd);
                        }
                    });
            computeRange();
            scroll = Math.max(minP, Math.min(scroll, maxP));
            update(true);
        }

        void animateScroll(float target) {
            final float from = scroll;
            final float to = target;
            if (Math.abs(to - from) < 0.0005f) {
                scroll = to;
                update(false);
                return;
            }
            flingAnim = ValueAnimator.ofFloat(0f, 1f);
            flingAnim.setDuration(225);
            flingAnim.setInterpolator(new DecelerateInterpolator(1.5f));
            flingAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    scroll = from + (to - from) * (Float) a.getAnimatedValue();
                    update(false);
                }
            });
            flingAnim.start();
        }
    }
}
