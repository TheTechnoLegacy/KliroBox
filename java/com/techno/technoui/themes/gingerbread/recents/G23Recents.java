package com.techno.technoui.themes.gingerbread.recents;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.techno.technoui.themes.common.prefs.IcsSettings;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * Android 2.3 recent applications dialog (policy.impl.RecentApplicationsDialog / RecentApplicationsBackground /
 * IconUtilities + recent_apps_dialog.xml / recent_apps_icon.xml), hosted in an accessibility overlay window.
 */
public final class G23Recents {
    static final int NUM_BUTTONS = 8;
    static int limit = NUM_BUTTONS;
    static boolean old;
    static View root;
    static AccessibilityService svc;
    static final Handler H = new Handler();
    static int token;
    static boolean rcvOn;

    /** ACTION_CLOSE_SYSTEM_DIALOGS: close unless it was sent for the recent-apps key itself. */
    static final android.content.BroadcastReceiver closeRcv = new android.content.BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            String reason = i.getStringExtra("reason");
            if (!"recentapps".equals(reason)) {
                hide();
            }
        }
    };

    public static boolean isShowing() {
        return root != null;
    }

    /** Interface screen: the Recents entry is shown for the Jelly Bean-era themes and for Android 2.3. */
    public static boolean showRecents(String theme, boolean jb) {
        return jb || "android_23".equals(theme) || "android_10_22".equals(theme) || "android_40".equals(theme) || "android_44".equals(theme) || "android_51".equals(theme);
    }

    static boolean themeIs23(Context c) {
        try {
            String th = IcsSettings.prefs(c).getString("theme", "");
            return "android_23".equals(th) || "android_10_22".equals(th); // Froyo (2.2) uses the same dialog as Gingerbread
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean enabled(Context c) {
        try {
            return IcsSettings.prefs(c).getBoolean("recents_use", false);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Hook at the top of Rc.perform. @return true when handled here. */
    public static boolean perform(AccessibilityService s, int action) {
        try {
            if (isShowing()) {
                hide();
                return action == 3 || action == 1; // recents toggles, back just closes; home etc. fall through
            }
            if (action == 3 && enabled(s) && themeIs23(s)) {
                show(s);
                return true;
            }
        } catch (Throwable t) {
            hide();
        }
        return false;
    }

    static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    // ------------------------------------------------------------------ show / hide
    static android.app.Dialog dialog;

    static boolean oldStyle(Context c) {
        try {
            return "android_10_22".equals(IcsSettings.prefs(c).getString("theme", ""))
                    && "21".equals(IcsSettings.prefs(c).getString("recents_style", "22"));
        } catch (Throwable t) {
            return false;
        }
    }

    public static void show(final AccessibilityService s) {
        if (root != null) {
            return;
        }
        svc = s;
        old = oldStyle(s);
        limit = old ? 6 : NUM_BUTTONS;
        if (old) {
            showOld(s);
            return;
        }
        final WindowManager wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        // Theme.Dialog.RecentApplications: transparent window, no frame, no title, no dim
        Context themed = new android.view.ContextThemeWrapper(s, android.R.style.Theme_Dialog);
        final Background bg = new Background(s);
        root = bg;
        build(s, bg);
        final android.app.Dialog d = new android.app.Dialog(themed) {
            @Override
            public void onBackPressed() {
                hide();
            }
        };
        dialog = d;
        android.view.Window w = d.getWindow();
        w.requestFeature(android.view.Window.FEATURE_NO_TITLE);
        w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
        w.setType(2032);
        w.setFlags(0x20000, 0x20000); // FLAG_ALT_FOCUSABLE_IM
        w.setTitle("Recents");
        d.setContentView(bg);
        DisplayMetrics dm = new DisplayMetrics();
        wm.getDefaultDisplay().getRealMetrics(dm);
        int top = com.techno.technoui.themes.gingerbread.statusbar.G23StatusBar.heightPx(s);
        boolean port = s.getResources().getConfiguration().orientation != Configuration.ORIENTATION_LANDSCAPE;
        int bottom = 0;
        try {
            if (IcsSettings.isNavBarEnabled(s) && port) {
                bottom = IcsSettings.navBarThicknessPx(s, true);
            }
        } catch (Throwable t) {
            // no nav bar
        }
        WindowManager.LayoutParams p = w.getAttributes();
        p.width = dm.widthPixels;
        p.height = dm.heightPixels - top - bottom;
        p.gravity = Gravity.TOP | Gravity.LEFT;
        p.y = top;
        w.setAttributes(p);
        w.setFlags(0, WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        w.setFlags(0x100 | 0x200, 0x100 | 0x200); // keep the bars outside the dialog
        w.setWindowAnimations(0);
        d.show();
        Animation a = new AlphaAnimation(0f, 1f);
        a.setInterpolator(new DecelerateInterpolator());
        a.setDuration(500);
        bg.startAnimation(a);
        try {
            s.registerReceiver(closeRcv, new android.content.IntentFilter(Intent.ACTION_CLOSE_SYSTEM_DIALOGS));
            rcvOn = true;
        } catch (Throwable x) {
            rcvOn = false;
        }
        loadAsync(s, bg);
    }

    static Drawable e20(Context c, String name) {
        try {
            return c.getResources().getDrawable(c.getResources().getIdentifier("e20_" + name, "drawable", c.getPackageName()));
        } catch (Throwable t) {
            return null;
        }
    }

    /** Android 1.0-2.1 RecentApplicationsDialog: 6 buttons (3 + 3) in a floating panel_background dialog. */
    static void showOld(final AccessibilityService s) {
        final LinearLayout box = new LinearLayout(s);
        root = box;
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(s, 3), dp(s, 3), dp(s, 3), dp(s, 3));
        noApps = new TextView(s);
        noApps.setGravity(Gravity.CENTER);
        noApps.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f);
        noApps.setTextColor(0xffffffff);
        noApps.setText("No recent applications.");
        LinearLayout.LayoutParams np = new LinearLayout.LayoutParams(dp(s, 285), -2);
        np.topMargin = dp(s, 15);
        np.bottomMargin = dp(s, 15);
        box.addView(noApps, np);
        for (int r = 0; r < 2; r++) {
            LinearLayout row = new LinearLayout(s);
            row.setOrientation(LinearLayout.HORIZONTAL);
            box.addView(row, new LinearLayout.LayoutParams(r == 0 ? dp(s, 285) : -2, -2));
            for (int i = 0; i < 3; i++) {
                TextView b = new TextView(s); // recent_apps_icon.xml (Eclair)
                b.setBackground(e20(s, "btn_application_selector"));
                b.setFocusable(true);
                b.setClickable(true);
                b.setTextColor(new android.content.res.ColorStateList(
                        new int[][]{{android.R.attr.state_focused}, {android.R.attr.state_pressed}, {}},
                        new int[]{0xff000000, 0xff000000, 0xffffffff}));
                b.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13f);
                b.setMaxLines(2);
                b.setEllipsize(android.text.TextUtils.TruncateAt.MARQUEE);
                b.setHorizontalFadingEdgeEnabled(true);
                b.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
                b.setPadding(0, dp(s, 5), 0, dp(s, 2));
                b.setCompoundDrawablePadding(0);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(s, 87), dp(s, 88));
                lp.setMargins(dp(s, 3), dp(s, 3), dp(s, 3), dp(s, 3));
                row.addView(b, lp);
                b.setVisibility(View.GONE);
                b.setOnClickListener(CLICK);
                icons[r * 3 + i] = b;
            }
        }
        noApps.setVisibility(View.GONE);
        Context themed = new android.view.ContextThemeWrapper(s, android.R.style.Theme_Dialog);
        final android.app.Dialog d = new android.app.Dialog(themed) {
            @Override
            public void onBackPressed() {
                hide();
            }
        };
        dialog = d;
        android.view.Window w = d.getWindow();
        w.requestFeature(android.view.Window.FEATURE_NO_TITLE);
        w.setBackgroundDrawable(e20(s, "panel_background"));
        w.setType(2032);
        w.setFlags(0x20000 | WindowManager.LayoutParams.FLAG_DIM_BEHIND, 0x20000 | WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        WindowManager.LayoutParams wp = w.getAttributes();
        wp.dimAmount = 0.5f;
        w.setAttributes(wp);
        w.setTitle("Recents");
        w.setWindowAnimations(0);
        d.setContentView(box);
        d.show();
        popAnim(w.getDecorView(), true);
        try {
            s.registerReceiver(closeRcv, new android.content.IntentFilter(Intent.ACTION_CLOSE_SYSTEM_DIALOGS));
            rcvOn = true;
        } catch (Throwable x) {
            rcvOn = false;
        }
        loadAsync(s, box);
    }

    /** recent_enter / recent_exit: scale 0.9<->1.0 + alpha, short anim time, decelerate / accelerate. */
    static void popAnim(View v, boolean in) {
        android.view.animation.AnimationSet set = new android.view.animation.AnimationSet(true);
        set.addAnimation(in ? new android.view.animation.ScaleAnimation(0.9f, 1f, 0.9f, 1f, 1, 0.5f, 1, 0.5f)
                : new android.view.animation.ScaleAnimation(1f, 0.9f, 1f, 0.9f, 1, 0.5f, 1, 0.5f));
        set.addAnimation(in ? new AlphaAnimation(0f, 1f) : new AlphaAnimation(1f, 0f));
        set.setInterpolator(in ? new DecelerateInterpolator() : new AccelerateInterpolator());
        set.setDuration(200);
        v.startAnimation(set);
    }

    public static void hide() {
        hide(false);
    }

    /** @param now dismiss immediately (an app was picked: the fade would never run once the app takes over). */
    public static void hide(boolean now) {
        final View v = root;
        if (v == null) {
            return;
        }
        root = null;
        token++;
        if (rcvOn) {
            rcvOn = false;
            try {
                v.getContext().unregisterReceiver(closeRcv);
            } catch (Throwable x) {
                // ignore
            }
        }
        final android.app.Dialog d = dialog;
        dialog = null;
        final Runnable remove = new Runnable() {
            public void run() {
                try {
                    if (d != null) {
                        d.dismiss();
                    }
                } catch (Throwable t) {
                    // already gone
                }
            }
        };
        if (now) {
            remove.run();
            return;
        }
        if (old && d != null) {
            popAnim(d.getWindow().getDecorView(), false);
            H.postDelayed(remove, 220);
            return;
        }
        Animation a = new AlphaAnimation(1f, 0f);
        a.setInterpolator(new AccelerateInterpolator());
        a.setDuration(400);
        v.startAnimation(a);
        H.postDelayed(remove, 420);
    }

    // ------------------------------------------------------------------ layout (recent_apps_dialog.xml)
    static final TextView[] icons = new TextView[NUM_BUTTONS];
    static TextView noApps;

    static void build(Context c, LinearLayout bg) {
        bg.setOrientation(LinearLayout.VERTICAL);
        TextView title = new TextView(c);
        title.setGravity(Gravity.CENTER);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        title.setTextColor(0x80FFFFFF);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        title.setSingleLine(true);
        title.setText("Recent");
        bg.addView(title, new LinearLayout.LayoutParams(-2, dp(c, 40)));

        noApps = new TextView(c);
        noApps.setGravity(Gravity.CENTER);
        noApps.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        noApps.setTextColor(0xffbebebe);
        noApps.setText("No recent applications.");
        bg.addView(noApps, new LinearLayout.LayoutParams(dp(c, 320), dp(c, 80)));

        for (int r = 0; r < 2; r++) {
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(LinearLayout.HORIZONTAL);
            bg.addView(row, new LinearLayout.LayoutParams(dp(c, 320), -2));
            for (int i = 0; i < 4; i++) {
                TextView b = new TextView(c); // recent_apps_icon.xml
                b.setBackgroundColor(0);
                b.setFocusable(true);
                b.setClickable(true);
                b.setTextColor(0xffffffff);
                b.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13f);
                b.setMaxLines(2);
                b.setEllipsize(android.text.TextUtils.TruncateAt.MARQUEE);
                b.setHorizontalFadingEdgeEnabled(true);
                b.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
                b.setPadding(0, dp(c, 5), 0, dp(c, 2));
                b.setCompoundDrawablePadding(0);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(c, 80), -2);
                lp.topMargin = dp(c, 3);
                lp.bottomMargin = dp(c, 3);
                row.addView(b, lp);
                b.setVisibility(View.GONE);
                b.setOnClickListener(CLICK);
                icons[r * 4 + i] = b;
            }
        }
        android.widget.FrameLayout spacer = new android.widget.FrameLayout(c);
        bg.addView(spacer, new LinearLayout.LayoutParams(-1, dp(c, 40)));
        noApps.setVisibility(View.GONE);
    }

    static final View.OnClickListener CLICK = new View.OnClickListener() {
        @Override
        public void onClick(View v) {
            Object tag = v.getTag();
            if (tag instanceof Intent && svc != null) {
                try {
                    svc.startActivity((Intent) tag);
                } catch (Throwable t) {
                    // unable to launch
                }
            }
            hide(true);
        }
    };

    // ------------------------------------------------------------------ data (reloadButtons)
    static void loadAsync(final AccessibilityService s, final View bg) {
        final int my = ++token;
        new Thread(new Runnable() {
            public void run() {
                final List<Object[]> out = new ArrayList<Object[]>();
                try {
                    PackageManager pm = s.getPackageManager();
                    Class<?> store = Class.forName("com.techno.technoui.themes.common.recents.RcStore");
                    Method m = store.getDeclaredMethod("merged", Context.class);
                    m.setAccessible(true);
                    List<?> items = (List<?>) m.invoke(null, s);
                    Class<?> itemC = Class.forName("com.techno.technoui.themes.common.recents.RcItem");
                    Field fp = itemC.getDeclaredField("pkg");
                    fp.setAccessible(true);
                    ResolveInfo home = pm.resolveActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), 0);
                    String homePkg = home != null ? home.activityInfo.packageName : null;
                    for (Object it : items) {
                        if (out.size() >= limit) {
                            break;
                        }
                        String pkg = (String) fp.get(it);
                        if (pkg == null || pkg.equals(homePkg) || pkg.equals(s.getPackageName())) {
                            continue;
                        }
                        Intent li = pm.getLaunchIntentForPackage(pkg);
                        if (li == null) {
                            continue;
                        }
                        ResolveInfo ri = pm.resolveActivity(li, 0);
                        if (ri == null) {
                            continue;
                        }
                        CharSequence label = ri.activityInfo.loadLabel(pm);
                        Drawable icon = ri.activityInfo.loadIcon(pm);
                        if (label == null || label.length() == 0 || icon == null) {
                            continue;
                        }
                        li.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | 0x00100000); // NEW_TASK | LAUNCHED_FROM_HISTORY
                        out.add(new Object[]{label.toString(), icon, li});
                    }
                } catch (Throwable t) {
                    // no data source: shows "No recent applications."
                }
                H.post(new Runnable() {
                    public void run() {
                        if (my != token || root == null) {
                            return;
                        }
                        fill(s, out);
                    }
                });
            }
        }).start();
    }

    static void fill(Context c, List<Object[]> list) {
        IconUtils iu = old ? null : new IconUtils(c);
        int index = 0;
        for (Object[] o : list) {
            TextView tv = icons[index++];
            tv.setText((String) o[0]);
            Drawable d;
            if (old) {
                d = (Drawable) o[1]; // setButtonAppearance: bounds 0,0,app_icon_size
                d.setBounds(0, 0, dp(c, 48), dp(c, 48));
            } else {
                d = iu.createIconDrawable((Drawable) o[1]);
            }
            tv.setCompoundDrawables(null, d, null, null);
            tv.setTag(o[2]);
            tv.setVisibility(View.VISIBLE);
            tv.setPressed(false);
            tv.clearFocus();
        }
        noApps.setVisibility(index == 0 ? View.VISIBLE : View.GONE);
        for (; index < limit; index++) {
            icons[index].setVisibility(View.GONE);
        }
    }

    // ------------------------------------------------------------------ RecentApplicationsBackground
    public static class Background extends LinearLayout {
        boolean sizeChanged;
        Drawable bgd;
        final Rect t0 = new Rect(), t1 = new Rect();

        Background(Context c) {
            super(c);
            try {
                int id = c.getResources().getIdentifier("g23_recent_dialog_background", "drawable", c.getPackageName());
                bgd = c.getResources().getDrawable(id);
            } catch (Throwable t) {
                bgd = null;
            }
            setPadding(0, 0, 0, 0);
            setGravity(Gravity.CENTER);
            setWillNotDraw(false);
        }

        @Override
        protected boolean verifyDrawable(Drawable who) {
            return who == bgd || super.verifyDrawable(who);
        }

        @Override
        public void draw(Canvas canvas) {
            if (bgd != null) {
                if (sizeChanged) {
                    sizeChanged = false;
                    bgd.getPadding(t1);
                    childBounds(t0);
                    int top = t0.top - t1.top;
                    int bottom = t0.bottom + t1.bottom;
                    bgd.setBounds(0, top, getRight(), bottom);
                }
                bgd.draw(canvas);
            }
            canvas.drawARGB((int) (0.75 * 0xff), 0, 0, 0);
            super.draw(canvas);
        }

        void childBounds(Rect r) {
            r.left = r.top = Integer.MAX_VALUE;
            r.bottom = r.right = Integer.MIN_VALUE;
            for (int i = 0; i < getChildCount(); i++) {
                View v = getChildAt(i);
                if (v.getVisibility() == View.VISIBLE) {
                    r.left = Math.min(r.left, v.getLeft());
                    r.top = Math.min(r.top, v.getTop());
                    r.right = Math.max(r.right, v.getRight());
                    r.bottom = Math.max(r.bottom, v.getBottom());
                }
            }
        }

        @Override
        public boolean dispatchKeyEvent(android.view.KeyEvent e) {
            if (e.getKeyCode() == android.view.KeyEvent.KEYCODE_BACK && e.getAction() == android.view.KeyEvent.ACTION_UP) {
                hide();
                return true;
            }
            return super.dispatchKeyEvent(e);
        }

        @Override
        protected void onLayout(boolean ch, int l, int t, int r, int b) {
            sizeChanged = true;
            super.onLayout(ch, l, t, r, b);
        }
    }

    // ------------------------------------------------------------------ IconUtilities
    public static class IconUtils {
        final int w, tex;
        final Paint paint = new Paint(), blur = new Paint(), pressedP = new Paint(), focusedP = new Paint();
        final Rect old = new Rect();
        final Canvas canvas = new Canvas();
        final DisplayMetrics dm;

        IconUtils(Context c) {
            dm = c.getResources().getDisplayMetrics();
            float blurPx = 5 * dm.density;
            w = Math.round(48 * dm.density); // app_icon_size
            tex = w + (int) (blurPx * 2);
            blur.setMaskFilter(new BlurMaskFilter(blurPx, BlurMaskFilter.Blur.NORMAL));
            pressedP.setColor(0xffffc300);
            focusedP.setColor(0xffff8e00);
            try {
                Class<?> k = Class.forName("android.graphics.TableMaskFilter");
                Method m = k.getMethod("CreateClipTable", int.class, int.class);
                android.graphics.MaskFilter f1 = (android.graphics.MaskFilter) m.invoke(null, 0, 30);
                android.graphics.MaskFilter f2 = (android.graphics.MaskFilter) m.invoke(null, 0, 30);
                pressedP.setMaskFilter(f1);
                focusedP.setMaskFilter(f2);
            } catch (Throwable t) {
                // hidden API unavailable: plain glow
            }
            canvas.setDrawFilter(new PaintFlagsDrawFilter(Paint.DITHER_FLAG, Paint.FILTER_BITMAP_FLAG));
        }

        Drawable createIconDrawable(Drawable src) {
            Bitmap scaled = createIconBitmap(src);
            StateListDrawable r = new StateListDrawable();
            r.addState(new int[]{android.R.attr.state_focused}, new BitmapDrawable(selected(scaled, false)));
            r.addState(new int[]{android.R.attr.state_pressed}, new BitmapDrawable(selected(scaled, true)));
            r.addState(new int[0], new BitmapDrawable(scaled));
            r.setBounds(0, 0, tex, tex);
            return r;
        }

        Bitmap createIconBitmap(Drawable icon) {
            int width = w, height = w;
            int sw = icon.getIntrinsicWidth(), sh = icon.getIntrinsicHeight();
            if (sw > 0 && sh > 0) {
                if (width < sw || height < sh) {
                    float ratio = (float) sw / sh;
                    if (sw > sh) {
                        height = (int) (width / ratio);
                    } else if (sh > sw) {
                        width = (int) (height * ratio);
                    }
                } else if (sw < width && sh < height) {
                    width = sw;
                    height = sh;
                }
            }
            Bitmap bmp = Bitmap.createBitmap(tex, tex, Bitmap.Config.ARGB_8888);
            canvas.setBitmap(bmp);
            int left = (tex - width) / 2, top = (tex - height) / 2;
            old.set(icon.getBounds());
            icon.setBounds(left, top, left + width, top + height);
            icon.draw(canvas);
            icon.setBounds(old);
            return bmp;
        }

        Bitmap selected(Bitmap src, boolean pressed) {
            Bitmap result = Bitmap.createBitmap(tex, tex, Bitmap.Config.ARGB_8888);
            Canvas dest = new Canvas(result);
            dest.drawColor(0, PorterDuff.Mode.CLEAR);
            int[] xy = new int[2];
            Bitmap mask = src.extractAlpha(blur, xy);
            dest.drawBitmap(mask, xy[0], xy[1], pressed ? pressedP : focusedP);
            mask.recycle();
            dest.drawBitmap(src, 0, 0, paint);
            return result;
        }
    }
}
