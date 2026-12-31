package com.techno.technoui.themes.honeycomb.recents;
import com.techno.technoui.themes.honeycomb.H32R;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** RecentAppsPanel (tablet): thumbnail list at the bottom-left, most recent at the bottom, blue glow on the status bar. */
public final class H32Recents extends FrameLayout {
    static final int LIST_W = 356, MARGIN_RIGHT = 100, ITEM_W = 156, THUMB_LEFT = 110, GLOW_PAD = 15;
    final AccessibilityService svc;
    final WindowManager wm;
    final FrameLayout container;
    final LinearLayout items;
    final ScrollView scroller;
    final float scale;
    final int barH;
    boolean added, open;
    Runnable onClosed;
    int token;
    final Handler h = new Handler(Looper.getMainLooper());

    public H32Recents(AccessibilityService s) {
        super(s);
        svc = s;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
        barH = H32R.dp(s, 48);
        float density = s.getResources().getDisplayMetrics().density;
        float wdp = s.getResources().getDisplayMetrics().widthPixels / density;
        scale = Math.min(1f, wdp / (LIST_W + MARGIN_RIGHT + 40f));
        setBackground(H32R.d(s, "recents_bg_protect_tile"));
        setPadding(0, 0, 0, barH);
        setClipChildren(false);

        container = new FrameLayout(s);
        container.setClipChildren(false);
        // recents_glow: marginBottom -49dp
        ImageView glow = new ImageView(s);
        glow.setBackground(H32R.d(s, "recents_blue_glow"));
        FrameLayout.LayoutParams gp = new FrameLayout.LayoutParams(H32R.dp(s, LIST_W + MARGIN_RIGHT), H32R.dp(s, 120), Gravity.BOTTOM | Gravity.LEFT);
        gp.bottomMargin = -H32R.dp(s, 49);
        container.addView(glow, gp);

        scroller = new ScrollView(s);
        scroller.setVerticalFadingEdgeEnabled(true);
        scroller.setFadingEdgeLength(H32R.dp(s, 20));
        scroller.setVerticalScrollBarEnabled(false);
        scroller.setFillViewport(true);
        items = new LinearLayout(s);
        items.setOrientation(LinearLayout.VERTICAL);
        items.setGravity(Gravity.BOTTOM);
        scroller.addView(items, new FrameLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(H32R.dp(s, LIST_W), -1, Gravity.LEFT);
        lp.rightMargin = H32R.dp(s, MARGIN_RIGHT);
        container.addView(scroller, lp);

        // dismiss button: 80px x status bar height, ic_sysbar_back_ime
        ImageView dismiss = new ImageView(s);
        dismiss.setImageDrawable(H32R.d(s, "ic_sysbar_back_ime"));
        dismiss.setScaleType(ImageView.ScaleType.CENTER);
        dismiss.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                hide(true);
            }
        });
        FrameLayout.LayoutParams dp = new FrameLayout.LayoutParams(80, barH, Gravity.BOTTOM | Gravity.LEFT);
        dp.bottomMargin = -barH;
        container.addView(dismiss, dp);

        FrameLayout.LayoutParams cp = new FrameLayout.LayoutParams(H32R.dp(s, LIST_W + MARGIN_RIGHT), -1, Gravity.BOTTOM | Gravity.LEFT);
        addView(container, cp);
        container.setPivotX(0);
        container.setPivotY(0);
        container.setScaleX(scale);
        container.setScaleY(scale);
    }

    public void show() {
        if (added) {
            return;
        }
        added = true;
        open = true;
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, -1, 2032, 0x1000328, -3);
        p.gravity = Gravity.TOP | Gravity.LEFT;
        p.setTitle("H32RecentsPanel");
        try {
            wm.addView(this, p);
        } catch (Throwable t) {
            added = false;
            return;
        }
        // pivot at bottom-left for the scale
        post(new Runnable() {
            @Override
            public void run() {
                container.setPivotY(container.getHeight());
            }
        });
        container.setTranslationY(200f);
        container.setAlpha(0f);
        container.animate().translationY(0).alpha(1f).setDuration(136).setInterpolator(new DecelerateInterpolator(2.5f));
        android.animation.ValueAnimator va = android.animation.ValueAnimator.ofInt(0, 255);
        va.setDuration(136);
        va.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator a) {
                if (getBackground() != null) {
                    getBackground().setAlpha((Integer) a.getAnimatedValue());
                }
            }
        });
        va.start();
        load();
    }

    public void hide(boolean animate) {
        if (!added || !open) {
            return;
        }
        open = false;
        token++;
        if (!animate) {
            finish();
            return;
        }
        container.animate().translationY(200f).alpha(0f).setDuration(250).setInterpolator(new AccelerateInterpolator(2.5f));
        android.animation.ValueAnimator va = android.animation.ValueAnimator.ofInt(255, 0);
        va.setDuration(250);
        va.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(android.animation.ValueAnimator a) {
                if (getBackground() != null) {
                    getBackground().setAlpha((Integer) a.getAnimatedValue());
                }
            }
        });
        va.start();
        h.postDelayed(new Runnable() {
            @Override
            public void run() {
                finish();
            }
        }, 260);
        if (onClosed != null) {
            onClosed.run();
        }
    }

    void finish() {
        if (added) {
            added = false;
            try {
                wm.removeView(this);
            } catch (Throwable t) {
                // ignore
            }
        }
    }

    public boolean isShowing() {
        return added && open;
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            float x = e.getX();
            float y = e.getY();
            if (x > H32R.dp(svc, LIST_W) * scale || y < 0) {
                hide(true);
                return true;
            }
        }
        return false;
    }

    // ------------------------------------------------------------------ data (RecentTasksLoader)
    void load() {
        final int my = ++token;
        items.removeAllViews();
        new Thread(new Runnable() {
            public void run() {
                final List<Object[]> out = new ArrayList<Object[]>();
                try {
                    PackageManager pm = svc.getPackageManager();
                    Class<?> store = Class.forName("com.techno.technoui.themes.common.recents.RcStore");
                    Method m = store.getDeclaredMethod("merged", Context.class);
                    m.setAccessible(true);
                    List<?> list = (List<?>) m.invoke(null, svc);
                    Class<?> ic = Class.forName("com.techno.technoui.themes.common.recents.RcItem");
                    Field fp = ic.getDeclaredField("pkg");
                    fp.setAccessible(true);
                    Field ft = ic.getDeclaredField("thumb");
                    ft.setAccessible(true);
                    ResolveInfo home = pm.resolveActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), 0);
                    String homePkg = home != null ? home.activityInfo.packageName : null;
                    for (Object it : list) {
                        if (out.size() >= 10) {
                            break;
                        }
                        String pkg = (String) fp.get(it);
                        if (pkg == null || pkg.equals(homePkg) || pkg.equals(svc.getPackageName())) {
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
                        li.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | 0x00100000 | 0x08000000); // LAUNCHED_FROM_HISTORY | TASK_ON_HOME-ish
                        Object th = null;
                        try {
                            th = ft.get(it);
                        } catch (Throwable t) {
                            // none
                        }
                        out.add(new Object[]{ri.activityInfo.loadLabel(pm), ri.activityInfo.loadIcon(pm), li, th});
                    }
                } catch (Throwable t) {
                    // no data
                }
                h.post(new Runnable() {
                    public void run() {
                        if (my == token && added) {
                            fill(out);
                        }
                    }
                });
            }
        }).start();
    }

    void fill(List<Object[]> out) {
        // the list is reversed: most recent at the bottom
        for (int i = out.size() - 1; i >= 0; i--) {
            items.addView(item(out.get(i)), new LinearLayout.LayoutParams(-2, -2));
        }
        scroller.post(new Runnable() {
            @Override
            public void run() {
                scroller.fullScroll(View.FOCUS_DOWN);
            }
        });
    }

    /** status_bar_recent_item.xml */
    View item(final Object[] o) {
        Context s = svc;
        final FrameLayout v = new FrameLayout(s);
        v.setClickable(true);
        v.setBackground(H32R.d(s, "recents_thumbnail_bg_selector"));
        int tw = H32R.dp(s, 156), th = H32R.dp(s, 110);
        ImageView thumb = new ImageView(s);
        thumb.setScaleType(ImageView.ScaleType.CENTER);
        thumb.setImageDrawable(thumbDrawable(o[3], tw, th));
        FrameLayout.LayoutParams tp = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.LEFT);
        tp.leftMargin = H32R.dp(s, THUMB_LEFT);
        v.addView(thumb, tp);
        ImageView icon = new ImageView(s);
        icon.setAdjustViewBounds(true);
        icon.setMaxWidth(H32R.dp(s, 64));
        icon.setMaxHeight(H32R.dp(s, 64));
        icon.setImageDrawable((Drawable) o[1]);
        FrameLayout.LayoutParams ip = new FrameLayout.LayoutParams(H32R.dp(s, 64), H32R.dp(s, 64), Gravity.TOP | Gravity.LEFT);
        ip.leftMargin = H32R.dp(s, 131);
        ip.topMargin = H32R.dp(s, 13);
        v.addView(icon, ip);
        View line = new View(s);
        line.setBackground(H32R.d(s, "recents_callout_line"));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(H32R.dp(s, 97), H32R.dp(s, 1), Gravity.TOP | Gravity.LEFT);
        lp.leftMargin = H32R.dp(s, 16);
        lp.topMargin = H32R.dp(s, 61);
        v.addView(line, lp);
        TextView label = new TextView(s);
        label.setText((CharSequence) o[0]);
        label.setTextSize(18);
        label.setTextColor(0xffffffff);
        label.setSingleLine(true);
        label.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        label.setHorizontallyScrolling(true);
        label.setSelected(true);
        FrameLayout.LayoutParams bp = new FrameLayout.LayoutParams(H32R.dp(s, 97), -2, Gravity.TOP | Gravity.LEFT);
        bp.leftMargin = H32R.dp(s, 16);
        bp.topMargin = H32R.dp(s, 32);
        v.addView(label, bp);
        v.setMinimumHeight(H32R.dp(s, 110));
        v.setLayoutParams(new LinearLayout.LayoutParams(H32R.dp(s, LIST_W), -2));
        v.setTag(o[2]);
        v.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View x) {
                try {
                    svc.startActivity((Intent) x.getTag());
                } catch (Throwable t) {
                    // cannot launch
                }
                hide(false);
            }
        });
        return v;
    }

    /** RecentsPanelView.compositeBitmap: thumbnail inset in recents_thumbnail_bg with a glow of GLOW_PAD. */
    Drawable thumbDrawable(Object thumb, int w, int hgt) {
        Bitmap src = thumb instanceof Bitmap ? (Bitmap) thumb : null;
        Drawable bg = H32R.d(svc, "recents_thumbnail_bg");
        int pad = H32R.dp(svc, GLOW_PAD);
        int bw = w, bh = hgt;
        Bitmap out = Bitmap.createBitmap(bw + pad, bh + pad, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        if (bg != null) {
            bg.setBounds(0, 0, bw + pad, bh + pad);
            bg.draw(c);
        }
        if (src != null) {
            Rect r = new Rect(pad, H32R.dp(svc, 8), bw + pad - H32R.dp(svc, 12), bh + pad - H32R.dp(svc, 8));
            c.drawBitmap(src, null, r, null);
        } else {
            android.graphics.Paint p = new android.graphics.Paint();
            p.setColor(0xff202020);
            c.drawRect(pad, H32R.dp(svc, 8), bw + pad - H32R.dp(svc, 12), bh + pad - H32R.dp(svc, 8), p);
        }
        return new android.graphics.drawable.BitmapDrawable(svc.getResources(), out);
    }

    public void destroy() {
        hide(false);
    }
}
