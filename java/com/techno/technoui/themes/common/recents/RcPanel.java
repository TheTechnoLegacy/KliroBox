package com.techno.technoui.themes.common.recents;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.PixelFormat;
import android.graphics.Point;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.HashMap;
import java.util.List;

/** Recents screen modelled on the Android 4.1-4.3 phone RecentsPanelView (portrait list). */
public final class RcPanel {
    static final int BG = 0x7f0203c8;
    static final int BG_PRESS = 0x7f0203c9;
    static final int BG_DRAG = 0x7f0203ca;

    static final Handler H = new Handler(Looper.getMainLooper());
    static View root;
    static WindowManager wm;
    static AccessibilityService svc;
    static LinearLayout list;
    static TextView none;
    static float density = 1f;
    static int gen;
    static int scrW, scrH, offY;
    static boolean wallOk;
    static View bgView;
    static GradientDrawable bgGrad;

    static Bitmap wallpaper(Context c) {
        try {
            Drawable d = android.app.WallpaperManager.getInstance(c).getDrawable();
            if (d == null) {
                return null;
            }
            Bitmap b;
            if (d instanceof android.graphics.drawable.BitmapDrawable) {
                b = ((android.graphics.drawable.BitmapDrawable) d).getBitmap();
            } else {
                int w = Math.max(1, d.getIntrinsicWidth());
                int h = Math.max(1, d.getIntrinsicHeight());
                b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
                android.graphics.Canvas cv = new android.graphics.Canvas(b);
                d.setBounds(0, 0, w, h);
                d.draw(cv);
            }
            wallOk = b != null;
            return b;
        } catch (Throwable t) {
            return null;
        }
    }

    static Drawable layers(final Bitmap b, GradientDrawable g) {
        Drawable w = new Drawable() {
            final android.graphics.Paint pt = new android.graphics.Paint(android.graphics.Paint.FILTER_BITMAP_FLAG);

            @Override
            public void draw(android.graphics.Canvas cv) {
                android.graphics.Rect r = getBounds();
                float sc = Math.max(scrW / (float) b.getWidth(), scrH / (float) b.getHeight());
                float dx = (scrW - b.getWidth() * sc) / 2f;
                float dy = (scrH - b.getHeight() * sc) / 2f - offY;
                cv.save();
                cv.clipRect(r);
                cv.translate(dx, dy);
                cv.scale(sc, sc);
                cv.drawBitmap(b, 0, 0, pt);
                cv.restore();
            }

            @Override
            public void setAlpha(int a) {
            }

            @Override
            public void setColorFilter(android.graphics.ColorFilter f) {
            }

            @Override
            public int getOpacity() {
                return PixelFormat.OPAQUE;
            }
        };
        return new android.graphics.drawable.LayerDrawable(new Drawable[] {w, g});
    }
    static final HashMap<String, ImageView> thumbViews = new HashMap<String, ImageView>();

    static int dp(float v) {
        return Math.round(v * density);
    }

    static android.app.Activity act;
    static boolean starting;
    static Context ui;
    static ScrollView scroller;

    public static boolean isShowing() {
        return act != null || starting;
    }

    public static void toggle(AccessibilityService s) {
        if (isShowing()) {
            hide();
        } else {
            show(s);
        }
    }

    static int dimen(Resources r, String name) {
        int id = r.getIdentifier(name, "dimen", "android");
        return id > 0 ? r.getDimensionPixelSize(id) : 0;
    }

    public static void show(final AccessibilityService s) {
        svc = s;
        starting = true;
        try {
            Intent i = new Intent();
            i.setClassName(s.getPackageName(), "com.techno.technoui.themes.common.recents.RcActivity");
            i.addFlags(0x10000000 | 0x10000 | 0x00800000);
            s.startActivity(i);
        } catch (Throwable t) {
            // handled by the fallback below
        }
        H.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (starting && act == null && Rc.root(s)) {
                    new Thread(new Runnable() {
                        @Override
                        public void run() {
                            RcStore.su("am start -n " + s.getPackageName()
                                    + "/com.techno.technoui.themes.common.recents.RcActivity -f 0x10810000");
                        }
                    }).start();
                }
            }
        }, 500);
        H.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (act == null) {
                    starting = false;
                }
            }
        }, 3000);
    }

    public static void attach(final android.app.Activity a) {
        if (svc == null) {
            a.finish();
            return;
        }
        act = a;
        ui = a;
        starting = false;
        density = a.getResources().getDisplayMetrics().density;
        gen++;
        builtOnce = false;
        firstParts = null;
        thumbViews.clear();

        FrameLayout r = new FrameLayout(a);
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,
                new int[] {0xe0000000, 0x99000000});
        wallOk = true;
        r.setBackgroundDrawable(g);
        bgView = r;
        bgGrad = g;
        r.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                hide();
            }
        });

        ScrollView sv = new ScrollView(a);
        scroller = sv;
        sv.setVerticalScrollBarEnabled(false);
        sv.setVerticalFadingEdgeEnabled(true);
        sv.setFadingEdgeLength(dp(10));
        sv.setClipToPadding(false);
        sv.setClipChildren(false);
        sv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                hide();
            }
        });
        list = new LinearLayout(a);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setClipToPadding(false);
        list.setClipChildren(false);
        sv.addView(list, new ScrollView.LayoutParams(-1, -2));
        FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(-1, -1);
        r.addView(sv, slp);

        none = new TextView(a);
        none.setText("No recent apps");
        none.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 20);
        none.setTextColor(0xff33b5e5);
        none.setGravity(Gravity.CENTER_HORIZONTAL);
        none.setVisibility(View.GONE);
        FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(-2, -2);
        nlp.gravity = Gravity.CENTER;
        r.addView(none, nlp);

        a.setContentView(r);
        root = r;

        List<RcItem> quick = RcStore.merged(svc);
        build(quick);
        android.animation.LayoutTransition lt = new android.animation.LayoutTransition();
        lt.setDuration(200);
        lt.setStartDelay(android.animation.LayoutTransition.CHANGE_DISAPPEARING, 0);
        lt.setAnimator(android.animation.LayoutTransition.DISAPPEARING, null);
        listLt = lt;
        list.setLayoutTransition(lt);
        loadAsync(quick, gen);
        animateFirst();
    }

    static void gone(android.app.Activity a) {
        if (act == a) {
            act = null;
            root = null;
            starting = false;
            gen++;
        }
    }

    public static void hide() {
        final android.app.Activity a = act;
        starting = false;
        if (a == null) {
            return;
        }
        act = null;
        root = null;
        gen++;
        a.finish();
        a.overridePendingTransition(0, 0x10a0001);
    }

    static View[] firstParts;

    static void animateFirst() {
        View[] v = firstParts;
        firstParts = null;
        if (v == null) {
            return;
        }
        DecelerateInterpolator cubic = new DecelerateInterpolator(1.5f);
        for (View x : v) {
            if (x != null) {
                x.animate().translationX(0f).translationY(0f).alpha(1f).setStartDelay(150).setDuration(250)
                        .setInterpolator(cubic);
            }
        }
    }

    static void build(List<RcItem> items) {
        if (list == null) {
            return;
        }
        list.setLayoutTransition(null);
        list.removeAllViews();
        thumbViews.clear();
        for (int i = items.size() - 1; i >= 0; i--) {
            list.addView(item(items.get(i)), new LinearLayout.LayoutParams(-1, -2));
        }
        if (none != null) {
            none.setVisibility(items.isEmpty() ? View.VISIBLE : View.GONE);
        }
        if (list.getChildCount() > 0 && !builtOnce) {
            View last = list.getChildAt(list.getChildCount() - 1);
            View[] parts = (View[]) last.getTag();
            if (parts != null) {
                for (View x : parts) {
                    if (x != null) {
                        x.setAlpha(0f);
                        x.setTranslationX(-dp(35));
                    }
                }
                firstParts = parts;
            }
        }
        builtOnce = true;
        if (scroller != null) {
            final ScrollView sc = scroller;
            sc.post(new Runnable() {
                @Override
                public void run() {
                    sc.fullScroll(View.FOCUS_DOWN);
                }
            });
        }
        if (listLt != null) {
            list.setLayoutTransition(listLt);
        }
    }
    static boolean builtOnce;
    static android.animation.LayoutTransition listLt;

    static void loadAsync(final List<RcItem> initial, final int g) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (!Rc.root(svc)) {
                        return;
                    }
                    List<RcItem> items = initial;
                    if (!wallOk) {
                        String ls = RcStore.su("ls /data/system/users/0/ 2>&1");
                        byte[] wbytes = RcStore.suBytes("cat /data/system/users/0/wallpaper_orig 2>/dev/null || cat /data/system/users/0/wallpaper 2>/dev/null");
                        Bitmap rb = null;
                        String why = "bytes=" + (wbytes == null ? -1 : wbytes.length);
                        if (wbytes != null && wbytes.length > 100) {
                            try {
                                android.graphics.BitmapFactory.Options o = new android.graphics.BitmapFactory.Options();
                                o.inSampleSize = 2;
                                rb = android.graphics.BitmapFactory.decodeByteArray(wbytes, 0, wbytes.length, o);
                            } catch (Throwable t) {
                                why += " " + t;
                            }
                        }
                        final Bitmap fb = rb;
                        if (fb != null) {
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (g == gen && bgView != null) {
                                        bgView.setBackgroundDrawable(layers(fb, bgGrad));
                                    }
                                }
                            });
                        } else {
                            final String m = "No wallpaper image (" + why + ") users/0: " + (ls == null ? "" : ls.replace('\n', ','));
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    android.widget.Toast.makeText(svc, m.length() > 250 ? m.substring(0, 250) : m,
                                            android.widget.Toast.LENGTH_LONG).show();
                                }
                            });
                        }
                    }
                    RcStore.scanSnaps();
                    int found = 0;
                    final StringBuilder ids = new StringBuilder();
                    for (final RcItem it : items) {
                        ids.append(it.taskId).append(' ');
                        if (g != gen) {
                            return;
                        }
                        final Bitmap b = RcStore.loadThumb(it);
                        if (b != null) {
                            found++;
                            RcStore.thumbs.put(it.pkg, b);
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (g == gen) {
                                        setThumb(thumbViews.get(it.pkg), b);
                                    }
                                }
                            });
                        }
                    }
                    if (found == 0) {
                        final String msg = "No thumbnails. dir=" + RcStore.snapDir + " ids=" + ids + " files="
                                + RcStore.snapNames.replace('\n', ',') + " dump=" + RcStore.lastDump;
                        H.post(new Runnable() {
                            @Override
                            public void run() {
                                android.widget.Toast.makeText(svc, msg.length() > 500 ? msg.substring(0, 500) : msg,
                                        android.widget.Toast.LENGTH_LONG).show();
                            }
                        });
                    }
                } catch (Throwable t) {
                    // keep what we have
                }
            }
        }).start();
    }

    static void setThumb(ImageView iv, Bitmap b) {
        if (iv == null || b == null) {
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

    static View item(final RcItem it) {
        final Context c = ui;
        FrameLayout outer = new FrameLayout(c);
        outer.setClipChildren(false);
        outer.setClipToPadding(false);

        RelativeLayout rl = new RelativeLayout(c);
        FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(-2, -2);
        rlp.gravity = Gravity.CENTER_HORIZONTAL;
        outer.addView(rl, rlp);

        final int labelId = View.generateViewId();
        final int thumbId = View.generateViewId();
        final int iconId = View.generateViewId();
        final int lineId = View.generateViewId();

        // app label (88dp wide, 14dp text)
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

        // thumbnail frame
        final FrameLayout thumbFrame = new FrameLayout(c);
        thumbFrame.setId(thumbId);
        Resources res = c.getResources();
        thumbFrame.setBackgroundDrawable(res.getDrawable(BG));
        StateListDrawable fg = new StateListDrawable();
        fg.addState(new int[] {android.R.attr.state_selected}, res.getDrawable(BG_PRESS));
        fg.addState(new int[] {android.R.attr.state_pressed}, res.getDrawable(BG_PRESS));
        fg.addState(new int[] {android.R.attr.state_activated}, res.getDrawable(BG_DRAG));
        fg.addState(new int[0], new ColorDrawable(Color.TRANSPARENT));
        thumbFrame.setForeground(fg);
        ImageView img = new ImageView(c);
        img.setBackgroundColor(0x88000000);
        thumbFrame.addView(img, new FrameLayout.LayoutParams(dp(164), dp(145)));
        RelativeLayout.LayoutParams tlp = new RelativeLayout.LayoutParams(-2, -2);
        tlp.addRule(RelativeLayout.ALIGN_PARENT_TOP);
        tlp.addRule(RelativeLayout.RIGHT_OF, labelId);
        tlp.leftMargin = dp(20);
        rl.addView(thumbFrame, tlp);
        thumbViews.put(it.pkg, img);
        Bitmap cached = RcStore.thumbs.get(it.pkg);
        if (cached != null && Rc.root(c)) {
            setThumb(img, cached);
        }

        // callout line
        View line = new View(c);
        line.setId(lineId);
        line.setBackgroundColor(0x99ffffff);
        RelativeLayout.LayoutParams lnp = new RelativeLayout.LayoutParams(dp(88), dp(1));
        lnp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
        lnp.addRule(RelativeLayout.LEFT_OF, thumbId);
        lnp.addRule(RelativeLayout.BELOW, labelId);
        lnp.rightMargin = dp(3);
        lnp.topMargin = dp(3);
        rl.addView(line, lnp);

        // app icon over the thumbnail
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

        // description under the line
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
        outer.setOnTouchListener(new Touch(outer, thumbFrame, it));
        return outer;
    }

    static void launch(RcItem it) {
        final AccessibilityService s = svc;
        final android.app.Activity a = act;
        View r = root;
        ImageView tv = thumbViews.get(it.pkg);
        if (s == null || a == null || !(r instanceof FrameLayout) || tv == null || tv.getWidth() == 0) {
            hide();
            startApp(s, it.pkg);
            return;
        }
        try {
            final FrameLayout fl = (FrameLayout) r;
            int[] loc = new int[2];
            int[] rl = new int[2];
            tv.getLocationOnScreen(loc);
            fl.getLocationOnScreen(rl);
            int w = tv.getWidth();
            int h = tv.getHeight();
            ImageView z = new ImageView(a);
            Bitmap b = RcStore.thumbs.get(it.pkg);
            z.setBackgroundColor(0xff000000);
            if (b != null) {
                z.setImageBitmap(b);
                z.setScaleType(ImageView.ScaleType.CENTER_CROP);
            }
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(w, h);
            lp.leftMargin = loc[0] - rl[0];
            lp.topMargin = loc[1] - rl[1];
            fl.addView(z, lp);
            int sw = fl.getWidth();
            int sh = fl.getHeight();
            float sc = Math.max((float) sw / w, (float) sh / h);
            float dx = sw / 2f - (lp.leftMargin + w / 2f);
            float dy = sh / 2f - (lp.topMargin + h / 2f);
            z.setPivotX(w / 2f);
            z.setPivotY(h / 2f);
            DecelerateInterpolator ip = new DecelerateInterpolator(1.5f);
            z.animate().scaleX(sc).scaleY(sc).translationX(dx).translationY(dy).setDuration(250).setInterpolator(ip);
            if (scroller != null) {
                scroller.animate().alpha(0f).setDuration(200).setInterpolator(ip);
            }
            final String pkg = it.pkg;
            act = null;
            root = null;
            starting = false;
            gen++;
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override
                public void run() {
                    startApp(s, pkg);
                    a.finish();
                    a.overridePendingTransition(0, 0);
                }
            }, 230);
        } catch (Throwable t) {
            hide();
            startApp(s, it.pkg);
        }
    }

    static void startApp(AccessibilityService s, String pkg) {
        if (s == null) {
            return;
        }
        try {
            Intent i = s.getPackageManager().getLaunchIntentForPackage(pkg);
            if (i != null) {
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | 0x00100000);
                s.startActivity(i, android.app.ActivityOptions.makeCustomAnimation(s, 0x10a0000, 0x10a0001).toBundle());
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    static void remove(final RcItem it) {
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

    public static final class Touch implements View.OnTouchListener {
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
                menu();
            }
        };

        Touch(View v, View thumb, RcItem it) {
            this.v = v;
            this.thumb = thumb;
            this.it = it;
        }

        void menu() {
            try {
                PopupMenu pm = new PopupMenu(new android.view.ContextThemeWrapper(ui, 0x103006b), thumb);
                pm.getMenu().add(0, 1, 0, "Remove from list");
                pm.getMenu().add(0, 2, 1, "App info");
                pm.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() {
                    @Override
                    public boolean onMenuItemClick(MenuItem m) {
                        if (m.getItemId() == 1) {
                            dismiss(1);
                        } else {
                            try {
                                Intent i = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS",
                                        android.net.Uri.fromParts("package", it.pkg, null));
                                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                                hide();
                                svc.startActivity(i);
                            } catch (Throwable t) {
                                // ignore
                            }
                        }
                        return true;
                    }
                });
                pm.show();
            } catch (Throwable t) {
                // ignore
            }
        }

        void dismiss(int dir) {
            remove(it);
            v.animate().translationX(dir * v.getWidth()).alpha(0f).setDuration(200)
                    .setInterpolator(new android.view.animation.LinearInterpolator())
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            if (list != null) {
                                list.removeView(v);
                                if (none != null) {
                                    none.setVisibility(list.getChildCount() == 0 ? View.VISIBLE : View.GONE);
                                }
                            }
                        }
                    });
        }

        @Override
        public boolean onTouch(View view, MotionEvent e) {
            float slop = ViewConfiguration.get(ui).getScaledTouchSlop();
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    downX = e.getRawX();
                    downY = e.getRawY();
                    swiping = false;
                    longFired = false;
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
                            dismiss(dx > 0 ? 1 : -1);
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
