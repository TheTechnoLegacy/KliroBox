package com.techno.technoui.themes.lollipop.navigationbar;
import com.techno.technoui.themes.lollipop.L51Res;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.techno.technoui.themes.common.recents.Rc;

/** Android 5.1 navigation bar (layout/navigation_bar.xml, rot0): back / home / recents, 48dp. */
public class L51NavBar extends FrameLayout {
    public interface Hook {
        boolean onKeyAction(int action);
    }

    public final class Key extends ImageView {
        final int action;
        final int normal, ime;

        Key(Context c, int action, String icon, String imeIcon) {
            super(c);
            this.action = action;
            normal = L51Res.id(c, icon);
            ime = imeIcon == null ? normal : L51Res.id(c, imeIcon);
            setImageResource(normal);
            setScaleType(ScaleType.CENTER);
            setClickable(true);
            setBackground(new L51Ripple(L51Res.dp(c, 95)));
        }

        void setIme(boolean v) {
            setImageResource(v ? ime : normal);
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            switch (e.getAction()) {
                case MotionEvent.ACTION_DOWN:
                    setPressed(true);
                    performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);
                    return true;
                case MotionEvent.ACTION_MOVE:
                    setPressed(e.getX() >= 0 && e.getX() <= getWidth() && e.getY() >= 0 && e.getY() <= getHeight());
                    return true;
                case MotionEvent.ACTION_UP:
                    boolean was = isPressed();
                    setPressed(false);
                    if (was) {
                        if (hook != null && hook.onKeyAction(action)) {
                            return true;
                        }
                        Rc.perform(svc, action);
                    }
                    return true;
                case MotionEvent.ACTION_CANCEL:
                    setPressed(false);
                    return true;
                default:
                    return super.onTouchEvent(e);
            }
        }
    }

    final AccessibilityService svc;
    final Hook hook;
    final Key back, home, recent;

    public L51NavBar(AccessibilityService s, Hook hook) {
        super(s);
        svc = s;
        this.hook = hook;
        int sw = s.getResources().getConfiguration().smallestScreenWidthDp;
        // values / values-sw360dp / values-sw400dp navigation_key_width and navigation_side_padding
        int keyW = L51Res.dp(s, sw >= 360 ? 80 : 70);
        int side = L51Res.dp(s, sw >= 400 ? 50 : sw >= 360 ? 40 : 36);
        setBackgroundColor(0xff000000); // system_bar_background
        LinearLayout row = new LinearLayout(s);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setClipChildren(false);
        row.setClipToPadding(false);
        back = new Key(s, 1, "ic_sysbar_back", "ic_sysbar_back_ime");
        home = new Key(s, 2, "ic_sysbar_home", null);
        recent = new Key(s, 3, "ic_sysbar_recent", null);
        row.addView(spacer(s, side, 0f));
        row.addView(back, new LinearLayout.LayoutParams(keyW, -1, 0f));
        row.addView(spacer(s, 0, 1f));
        row.addView(home, new LinearLayout.LayoutParams(keyW, -1, 0f));
        row.addView(spacer(s, 0, 1f));
        row.addView(recent, new LinearLayout.LayoutParams(keyW, -1, 0f));
        row.addView(spacer(s, side, 0f));
        addView(row, new FrameLayout.LayoutParams(-1, -1));
    }

    private static View spacer(Context c, int w, float weight) {
        View v = new View(c);
        v.setLayoutParams(new LinearLayout.LayoutParams(w, -1, weight));
        v.setVisibility(View.INVISIBLE);
        return v;
    }

    public void setImeVisible(boolean v) {
        back.setIme(v);
    }

    public static WindowManager.LayoutParams windowParams(Context c) {
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, L51Res.dp(c, 48), 2032, 0x1000328, -3);
        p.gravity = 0x50;
        p.setTitle("L51NavigationBar");
        return p;
    }
}
