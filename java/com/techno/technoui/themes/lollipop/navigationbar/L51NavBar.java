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

import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.recents.Rc;
import com.techno.technoui.themes.keylimepie.navigationbar.KkNavigationBar;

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
        boolean land = KkNavigationBar.isLandscape(s); // rot90: a bar down the right side of a phone
        LinearLayout row = new LinearLayout(s);
        row.setOrientation(land ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
        row.setClipChildren(false);
        row.setClipToPadding(false);
        back = new Key(s, 1, land ? "ic_sysbar_back_land" : "ic_sysbar_back", "ic_sysbar_back_ime");
        home = new Key(s, 2, land ? "ic_sysbar_home_land" : "ic_sysbar_home", null);
        recent = new Key(s, 3, land ? "ic_sysbar_recent_land" : "ic_sysbar_recent", null);
        // left to right, or top to bottom in the side bar; "Swap back and recents" exchanges the ends
        boolean swap = IcsSettings.isNavSwap(s);
        Key first = land != swap ? recent : back;
        Key last = first == back ? recent : back;
        row.addView(spacer(s, side, 0f, land));
        row.addView(first, keyParams(keyW, land));
        row.addView(spacer(s, 0, 1f, land));
        row.addView(home, keyParams(keyW, land));
        row.addView(spacer(s, 0, 1f, land));
        row.addView(last, keyParams(keyW, land));
        row.addView(spacer(s, side, 0f, land));
        addView(row, new FrameLayout.LayoutParams(-1, -1));
    }

    private static LinearLayout.LayoutParams keyParams(int size, boolean land) {
        return land ? new LinearLayout.LayoutParams(-1, size, 0f) : new LinearLayout.LayoutParams(size, -1, 0f);
    }

    private static View spacer(Context c, int size, float weight, boolean land) {
        View v = new View(c);
        v.setLayoutParams(land ? new LinearLayout.LayoutParams(-1, size, weight)
                : new LinearLayout.LayoutParams(size, -1, weight));
        v.setVisibility(View.INVISIBLE);
        return v;
    }

    public void setImeVisible(boolean v) {
        back.setIme(v && IcsSettings.isImeArrowEnabled(getContext()));
    }

    public static WindowManager.LayoutParams windowParams(Context c) {
        boolean land = KkNavigationBar.isLandscape(c);
        int size = IcsSettings.navBarThicknessPx(c, land);
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(land ? size : -1, land ? -1 : size,
                2032, 0x1000328, -3);
        p.gravity = land ? 0x05 : 0x50;
        p.setTitle("L51NavigationBar");
        IcsSettings.navInset(c, p);
        return p;
    }
}
