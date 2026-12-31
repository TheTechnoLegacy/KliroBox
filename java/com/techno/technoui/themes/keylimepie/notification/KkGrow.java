package com.techno.technoui.themes.keylimepie.notification;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.service.notification.StatusBarNotification;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

/** Row height handling of 4.2 ExpandableNotificationRow (small + expanded view) for the KitKat rows. */
public class KkGrow {
    final KkNotificationRow row;
    private final float density;
    private final int smallH, maxH;
    private View small, big;
    private int bigH, curH, auto = -1;
    private boolean expanded, userExpanded, userLocked;
    private ObjectAnimator anim;

    public KkGrow(KkNotificationRow r) {
        row = r;
        density = r.getResources().getDisplayMetrics().density;
        smallH = Math.round(64 * density);
        maxH = Math.round(256 * density);
        curH = smallH;
    }

    private LinearLayout take() {
        LinearLayout c = row.content;
        LinearLayout w = new LinearLayout(row.getContext());
        w.setOrientation(c.getOrientation());
        w.setGravity(c.getGravity());
        while (c.getChildCount() > 0) {
            View v = c.getChildAt(0);
            c.removeViewAt(0);
            w.addView(v);
        }
        return w;
    }

    public void bind(StatusBarNotification n) {
        boolean can = KkTpl.canExpand(n.getNotification());
        small = null;
        big = null;
        if (can) {
            row.expanded = true;
            row.bindOne(n);
            View b = take();
            row.expanded = false;
            row.bindOne(n);
            small = take();
            big = b;
            row.content.addView(small, new LinearLayout.LayoutParams(-1, smallH));
            row.content.addView(big, new LinearLayout.LayoutParams(-1, -2));
        } else {
            row.expanded = false;
            row.bindOne(n);
            curH = smallH;
        }
        apply();
        row.requestLayout();
    }

    /** called from the row's onMeasure */
    public void measure(int widthSpec) {
        if (big == null) {
            return;
        }
        int w = View.MeasureSpec.getSize(widthSpec) - smallH; // the 64dp icon tile
        if (w > 0) {
            ViewGroup.LayoutParams lp = big.getLayoutParams();
            lp.height = -2;
            big.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            bigH = Math.max(smallH, Math.min(maxH, big.getMeasuredHeight()));
            lp.height = bigH;
        }
        if (!userLocked && anim == null && bigH > 0) {
            curH = expanded ? bigH : smallH;
        }
        apply();
    }

    private void apply() {
        ViewGroup.MarginLayoutParams lp = (ViewGroup.MarginLayoutParams) row.content.getLayoutParams();
        if (lp == null) {
            return;
        }
        if (big == null) {
            lp.height = smallH;
            lp.bottomMargin = Math.round(3 * density);
            return;
        }
        boolean open = curH > smallH;
        lp.height = curH;
        lp.bottomMargin = open ? 0 : Math.round(3 * density);
        small.setVisibility(open ? View.GONE : View.VISIBLE);
        big.setVisibility(open ? View.VISIBLE : View.GONE);
        float a = 1f;
        if (open && bigH > smallH) {
            a = Math.min(1f, (curH - smallH) / (float) (bigH - smallH) * 2.5f + 0.5f);
        }
        big.setAlpha(a);
    }

    public boolean wants() {
        return big != null && (expanded || userLocked || curH > smallH);
    }

    public void autoExpand(boolean first) {
        int v = first ? 1 : 0;
        if (v == auto) {
            return; // only when the row becomes or stops being the top one, so a pinch can close it
        }
        auto = v;
        if (userLocked || (!first && userExpanded)) {
            return;
        }
        setExpanded(first);
    }

    public void userExpand(boolean e) {
        userExpanded = e;
        setExpanded(e);
    }

    private void setExpanded(boolean e) {
        if (expanded == e) {
            return;
        }
        expanded = e;
        if (big != null && bigH > 0 && row.isShown()) {
            animateTo(e ? bigH : smallH);
        }
    }

    private void animateTo(int h) {
        cancel();
        if (curH == h) {
            return;
        }
        final ObjectAnimator a = ObjectAnimator.ofInt(this, "contentHeight", curH, h);
        a.setDuration(250);
        a.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator an) {
                if (anim == a) {
                    anim = null;
                    row.requestLayout();
                }
            }
        });
        anim = a;
        row.post(new Runnable() {
            @Override
            public void run() {
                if (anim == a) {
                    a.start();
                }
            }
        });
    }

    private void cancel() {
        ObjectAnimator a = anim;
        anim = null;
        if (a != null) {
            a.cancel();
        }
    }

    public boolean isExpandable() {
        return big != null;
    }

    public int getSmallHeight() {
        return smallH;
    }

    public int getBigHeight() {
        return bigH;
    }

    public int getContentHeight() {
        return curH;
    }

    public void setContentHeight(int h) {
        curH = h;
        row.requestLayout();
    }

    public void beginPinch() {
        userLocked = true;
        cancel();
    }

    public void endPinch(boolean full, boolean user) {
        userLocked = false;
        expanded = full;
        userExpanded = user;
        animateTo(full ? bigH : smallH);
        row.requestLayout();
    }
}
