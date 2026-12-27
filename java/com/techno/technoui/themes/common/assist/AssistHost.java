package com.techno.technoui.themes.common.assist;
import com.techno.technoui.themes.common.util.KP;
import com.techno.technoui.themes.icsmr.assist.SearchPanelView41;
import com.techno.technoui.themes.jellybean.assist.SearchPanelView42;
import com.techno.technoui.themes.keylimepie.assist.SearchPanelView44;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.PixelFormat;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.LinearLayout;

import com.techno.technoui.themes.common.prefs.IcsSettings;

/**
 * The part of BaseStatusBar / PhoneStatusBar that owns the search panel (4.1 - 4.4): updateSearchPanel(),
 * getSearchLayoutParams(), showSearchPanel / hideSearchPanel, TouchOutsideListener, and the nav bar side
 * (NavigationBarView.onInterceptTouchEvent / onTouchEvent -> DelegateViewHelper).
 */
public final class AssistHost implements AssistBar {
    private static final int MSG_OPEN_SEARCH_PANEL = 1024;
    private static final int MSG_CLOSE_SEARCH_PANEL = 1025;

    private static AssistHost sHost;

    private final AccessibilityService svc;
    private final WindowManager wm;
    private final int ver;
    private View panel;
    private DelegateViewHelper helper;
    private LinearLayout bar;
    private boolean showing;

    private final Handler mHandler = new Handler(Looper.getMainLooper()) {
        @Override
        public void handleMessage(Message m) {
            switch (m.what) {
                case MSG_OPEN_SEARCH_PANEL:
                    if (panel != null && isAssistantAvailable()) {
                        show(true);
                        onShowSearchPanel();
                    }
                    break;
                case MSG_CLOSE_SEARCH_PANEL:
                    if (panel != null && showing) {
                        show(false);
                        onHideSearchPanel();
                    }
                    break;
            }
        }
    };

    /** 41 / 42 / 44 for the Android 4.1, 4.2-4.3 and 4.4 themes, 0 for everything else */
    static int versionFor(Context c) {
        try {
            String t = IcsSettings.prefs(c).getString("theme", "android_40");
            if ("android_41".equals(t)) {
                return 41;
            }
            if ("android_41_43".equals(t)) {
                return 42;
            }
            if ("android_44".equals(t)) {
                return 44;
            }
        } catch (Throwable e) {
            // fall through
        }
        return 0;
    }

    private AssistHost(AccessibilityService s, int v) {
        svc = s;
        ver = v;
        wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
    }

    private static AssistHost get(LinearLayout bar) {
        Context c = bar.getContext();
        if (!(c instanceof AccessibilityService)) {
            return null;
        }
        int v = versionFor(c);
        if (v == 0) {
            return null;
        }
        if (sHost != null && (sHost.ver != v || sHost.svc != c)) {
            sHost.release();
            sHost = null;
        }
        if (sHost == null) {
            AssistHost h = new AssistHost((AccessibilityService) c, v);
            if (!h.updateSearchPanel()) {
                return null;
            }
            sHost = h;
        }
        if (sHost.bar != bar) {
            sHost.attach(bar);
        }
        return sHost;
    }

    private void attach(LinearLayout b) {
        bar = b;
        float th = b.getResources().getDimension(KP.r(b.getContext(), "dimen", "as" + ver + "_navbar_search_up_threshhold"));
        helper = new DelegateViewHelper(b, th);
        helper.setBar(this);
        helper.setDelegateView(panel);
    }

    /** NavigationBarView.onInterceptTouchEvent */
    public static boolean intercept(LinearLayout bar, MotionEvent ev) {
        try {
            AssistHost h = get(bar);
            return h != null && h.delegate(ev);
        } catch (Throwable t) {
            return false;
        }
    }

    private boolean delegate(MotionEvent ev) {
        final int a = ev.getAction();
        if (a == MotionEvent.ACTION_DOWN) {
            longFired = false;
            cancelLong();
            String m = mode(bar.getContext());
            swipeOn = "swipe".equals(m) || "both".equals(m);
            longOn = "long_home".equals(m) || "both".equals(m);
            helper.setDisabled(!swipeOn);
            if (longOn && isHome(ev)) {
                downX = ev.getRawX();
                downY = ev.getRawY();
                mHandler.postDelayed(longRun, android.view.ViewConfiguration.getLongPressTimeout());
            }
        } else if (a == MotionEvent.ACTION_MOVE) {
            if (Math.abs(ev.getRawX() - downX) > 24 || Math.abs(ev.getRawY() - downY) > 24) {
                cancelLong();
            }
        } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
            cancelLong();
            boolean eat = longFired;
            longFired = false;
            if (eat) {
                return true;
            }
        }
        if (a == MotionEvent.ACTION_DOWN || a == MotionEvent.ACTION_MOVE) {
            region();
        }
        if (longFired) {
            return true;
        }
        if (!swipeOn) {
            return false;
        }
        return helper.onInterceptTouchEvent(ev);
    }

    // ---- PhoneWindowManager: "long press on Home" -> launchAssistAction()
    private boolean swipeOn = true;
    private boolean longOn;
    private boolean longFired;
    private float downX, downY;

    private final Runnable longRun = new Runnable() {
        public void run() {
            longFired = true;
            try {
                bar.performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
            } catch (Throwable t) {
                // ignore
            }
            launchAssistAction();
        }
    };

    private void cancelLong() {
        mHandler.removeCallbacks(longRun);
    }

    /** the key under the finger is the Home key (its accessibility action is GLOBAL_ACTION_HOME) */
    private boolean isHome(MotionEvent ev) {
        float x = ev.getX();
        float y = ev.getY();
        for (int i = 0; i < bar.getChildCount(); i++) {
            View c = bar.getChildAt(i);
            if (x >= c.getLeft() && x < c.getRight() && y >= c.getTop() && y < c.getBottom()) {
                try {
                    java.lang.reflect.Field f = c.getClass().getDeclaredField("action");
                    f.setAccessible(true);
                    return f.getInt(c) == AccessibilityService.GLOBAL_ACTION_HOME;
                } catch (Throwable t) {
                    return false;
                }
            }
        }
        return false;
    }

    private void launchAssistAction() {
        try {
            android.content.Intent i = AssistIntent.get(svc);
            if (i == null) {
                return;
            }
            i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
            svc.startActivity(i, android.app.ActivityOptions.makeCustomAnimation(svc,
                    KP.r(svc, "anim", "as" + ver + "_search_launch_enter"),
                    KP.r(svc, "anim", "as" + ver + "_search_launch_exit")).toBundle());
        } catch (Throwable t) {
            // ignore
        }
    }

    /** nav_assist_trigger: swipe (default) | long_home | both | off */
    static String mode(Context c) {
        try {
            return IcsSettings.prefs(c).getString("nav_assist_trigger", "swipe");
        } catch (Throwable t) {
            return "swipe";
        }
    }

    /** NavigationBarSettingsActivity: the option only exists for the 4.1 - 4.4 themes */
    public static void prepPrefs(android.preference.PreferenceActivity a) {
        if (versionFor(a) == 0) {
            android.preference.Preference p = a.findPreference("nav_assist_trigger");
            if (p != null) {
                a.getPreferenceScreen().removePreference(p);
            }
        }
    }

    private void region() {
        // setInitialTouchRegion(home, back, recents): the whole bar content
        helper.setSwapXY(bar.getHeight() > bar.getWidth());
        int n = bar.getChildCount();
        View[] vs = new View[n];
        for (int i = 0; i < n; i++) {
            vs[i] = bar.getChildAt(i);
        }
        helper.setInitialTouchRegion(vs);
    }

    /** the real NavigationBarView.onTouchEvent only consumes when the helper says so */
    public static boolean touch(LinearLayout bar, MotionEvent ev) {
        return intercept(bar, ev);
    }

    public static void detached(LinearLayout bar) {
        if (sHost != null && sHost.bar == bar) {
            sHost.release();
            sHost = null;
        }
    }

    private void release() {
        try {
            if (panel != null) {
                wm.removeViewImmediate(panel);
            }
        } catch (Throwable t) {
            // ignore
        }
        panel = null;
        showing = false;
    }

    // ---- BaseStatusBar.updateSearchPanel / getSearchLayoutParams
    private boolean updateSearchPanel() {
        try {
            LinearLayout tmpRoot = new LinearLayout(svc);
            Context themed = new android.view.ContextThemeWrapper(svc, android.R.style.Theme_Holo);
            View p = LayoutInflater.from(themed).inflate(
                    KP.r(svc, "layout", "as" + ver + "_status_bar_search_panel"), tmpRoot, false);
            p.setOnTouchListener(new View.OnTouchListener() {
                public boolean onTouch(View v, MotionEvent ev) {
                    final int action = ev.getAction();
                    if (action == MotionEvent.ACTION_OUTSIDE
                            || (action == MotionEvent.ACTION_DOWN
                            && !isInContentArea((int) ev.getX(), (int) ev.getY()))) {
                        mHandler.removeMessages(MSG_CLOSE_SEARCH_PANEL);
                        mHandler.sendEmptyMessage(MSG_CLOSE_SEARCH_PANEL);
                        return true;
                    }
                    return false;
                }
            });
            p.setVisibility(View.GONE);
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                            | WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH
                            | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
                    PixelFormat.TRANSLUCENT);
            lp.gravity = Gravity.BOTTOM | Gravity.START;
            lp.setTitle("SearchPanel");
            lp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_STATE_UNCHANGED
                    | WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING;
            wm.addView(p, lp);
            panel = p;
            setBar(p);
            return true;
        } catch (Throwable t) {
            panel = null;
            return false;
        }
    }

    private void setBar(View p) {
        if (p instanceof SearchPanelView41) {
            ((SearchPanelView41) p).setBar(this);
        } else if (p instanceof SearchPanelView42) {
            ((SearchPanelView42) p).setBar(this);
        } else {
            ((SearchPanelView44) p).setBar(this);
        }
    }

    private boolean isInContentArea(int x, int y) {
        if (panel instanceof SearchPanelView41) {
            return ((SearchPanelView41) panel).isInContentArea(x, y);
        } else if (panel instanceof SearchPanelView42) {
            return ((SearchPanelView42) panel).isInContentArea(x, y);
        }
        return ((SearchPanelView44) panel).isInContentArea(x, y);
    }

    private boolean isAssistantAvailable() {
        if (panel instanceof SearchPanelView41) {
            return ((SearchPanelView41) panel).isAssistantAvailable();
        } else if (panel instanceof SearchPanelView42) {
            return ((SearchPanelView42) panel).isAssistantAvailable();
        }
        return ((SearchPanelView44) panel).isAssistantAvailable();
    }

    private void show(boolean s) {
        showing = s;
        if (panel instanceof SearchPanelView41) {
            ((SearchPanelView41) panel).show(s, true);
        } else if (panel instanceof SearchPanelView42) {
            ((SearchPanelView42) panel).show(s, true);
        } else {
            ((SearchPanelView44) panel).show(s, true);
        }
    }

    // ---- BaseStatusBar.showSearchPanel / hideSearchPanel
    void showSearchPanel() {
        mHandler.removeMessages(MSG_OPEN_SEARCH_PANEL);
        mHandler.sendEmptyMessage(MSG_OPEN_SEARCH_PANEL);
    }

    public void hideSearchPanel() {
        mHandler.removeMessages(MSG_CLOSE_SEARCH_PANEL);
        mHandler.sendEmptyMessage(MSG_CLOSE_SEARCH_PANEL);
    }

    public void animateCollapsePanels(int flags) {
        if (flags == 1) {
            hideSearchPanel();
        }
    }

    // ---- PhoneStatusBar.onShowSearchPanel / onHideSearchPanel (4.4: the nav buttons fade out)
    private void onShowSearchPanel() {
        fadeBar(0f);
    }

    private void onHideSearchPanel() {
        fadeBar(1f);
    }

    private void fadeBar(float a) {
        if (ver != 44 || bar == null) {
            return;
        }
        for (int i = 0; i < bar.getChildCount(); i++) {
            bar.getChildAt(i).animate().alpha(a).setDuration(200);
        }
    }
}
