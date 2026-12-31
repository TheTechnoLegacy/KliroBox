package com.techno.technoui.themes.common.navigationbar;

import com.techno.technoui.themes.common.prefs.IcsSettings;
import com.techno.technoui.themes.common.recents.Rc;

import android.accessibilityservice.AccessibilityService;
import android.app.SearchManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.net.Uri;
import android.os.Build;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;

import java.util.List;

/**
 * The hardware keys of the old phones, drawn where the navigation bar is: HTC Dream (Android 1.0 - 1.6), Nexus One
 * (2.0 - 2.2) and Nexus S (2.3). Everything is laid out for portrait; on a side bar the drawing is turned like the phone.
 */
public final class CapacitiveKeys extends View {
    public static final String KEY = "nav_bar_capacitive";
    public static final int NONE = 0, DREAM = 1, ONE = 2, S = 3;

    private static final int BACK = 0, MENU = 1, HOME = 2, SEARCH = 3, CALL = 4, END = 5, BALL = 6;

    /** which phone belongs to the current theme */
    public static int model(Context c) {
        SharedPreferences p = IcsSettings.prefs(c);
        String theme = p.getString("theme", "android_40");
        if ("android_23".equals(theme)) {
            return S;
        }
        if ("android_10_11".equals(theme) || "android_15_16".equals(theme)) {
            return DREAM;
        }
        if ("android_10_22".equals(theme)) {
            return "20".equals(p.getString("classic_era", "20")) ? ONE : DREAM;
        }
        return NONE;
    }

    /** the model when the option is on, else NONE */
    public static int active(Context c) {
        return IcsSettings.prefs(c).getBoolean(KEY, false) ? model(c) : NONE;
    }

    public static String name(int model) {
        return model == DREAM ? "Dream" : model == ONE ? "One" : "S";
    }

    /** NavigationBarSettingsActivity: the option only exists for the 1.0 - 2.3 themes and names that theme's phone */
    public static void prepPrefs(android.preference.PreferenceActivity a) {
        android.preference.Preference p = a.findPreference(KEY);
        if (p == null) {
            return;
        }
        int m = model(a);
        if (m == NONE) {
            a.getPreferenceScreen().removePreference(p);
        } else {
            p.setTitle("Capacitive Keys (" + name(m) + ")");
            p.setSummary("Replace the navigation bar with the keys of the " + name(m));
        }
    }

    public static int thicknessDp(int model) {
        return 52;
    }

    private final AccessibilityService svc;
    private final Object interceptor;
    private final int model;
    private final float d;
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
    /** the key strip, drawn in tools/keys/*.svg */
    private final Bitmap art;
    private final int[] ids;
    /** key areas in the pixels of the strip */
    private final RectF[] keys;
    private final RectF dst = new RectF();
    private float scale = 1;
    private int down = -1;
    private boolean longDone;
    private float ballX, ballY;
    private boolean ballMoved;

    public CapacitiveKeys(AccessibilityService s, Object keyInterceptor) {
        super(s);
        svc = s;
        interceptor = keyInterceptor;
        model = model(s);
        d = getResources().getDisplayMetrics().density;
        art = load(s, model == DREAM ? "dream" : model == ONE ? "one" : "s");
        if (model == DREAM) {
            // MENU on top, then call, home, trackball, back, end
            ids = new int[] { MENU, CALL, HOME, BALL, BACK, END };
            keys = new RectF[] { new RectF(76, 0, 141, 29), new RectF(0, 29, 40, 68), new RectF(40, 29, 85, 68),
                    new RectF(85, 29, 132, 68), new RectF(132, 29, 177, 68), new RectF(177, 29, 216, 68) };
        } else if (model == ONE) {
            // back, menu, home, search
            ids = new int[] { BACK, MENU, HOME, SEARCH };
            keys = columns(42, 0, 83, 176, 270, 350);
        } else {
            // back, menu, search, home
            ids = new int[] { BACK, MENU, SEARCH, HOME };
            keys = columns(92, 0, 134, 328, 521, 660);
        }
        // the areas above are given on a grid 216 (Dream), 350 (One) or 660 (S) wide
        float k = art.getWidth() / (model == DREAM ? 216f : model == ONE ? 350f : 660f);
        for (RectF r : keys) {
            r.set(r.left * k, r.top * k, r.right * k, r.bottom * k);
        }
        setHapticFeedbackEnabled(true);
    }

    private static Bitmap load(Context c, String name) {
        try {
            java.io.InputStream in = c.getAssets().open("keys/" + name + ".png");
            Bitmap b = BitmapFactory.decodeStream(in);
            in.close();
            return b;
        } catch (java.io.IOException e) {
            throw new RuntimeException(e);
        }
    }

    private static RectF[] columns(int height, int... edges) {
        RectF[] r = new RectF[edges.length - 1];
        for (int i = 0; i < r.length; i++) {
            r[i] = new RectF(edges[i], 0, edges[i + 1], height);
        }
        return r;
    }

    private boolean side() {
        return getHeight() > getWidth();
    }

    /** the picture keeps its proportions, centred in the bar */
    private void layoutArt() {
        float w = side() ? getHeight() : getWidth();
        float h = side() ? getWidth() : getHeight();
        scale = Math.min(h / art.getHeight(), w / art.getWidth());
        float aw = art.getWidth() * scale, ah = art.getHeight() * scale;
        dst.set((w - aw) / 2, (h - ah) / 2, (w + aw) / 2, (h + ah) / 2);
    }

    @Override
    protected void onDraw(Canvas c) {
        layoutArt();
        float w = side() ? getHeight() : getWidth();
        float h = side() ? getWidth() : getHeight();
        int bw = art.getWidth(), bh = art.getHeight();
        c.drawColor(art.getPixel(0, 0));
        c.save();
        if (side()) {
            // the phone turned to landscape: its bottom edge is on the right
            c.translate(0, getHeight());
            c.rotate(-90);
        }
        if (dst.left > 0) {
            // the phone's body goes on to the screen edges: the picture's outermost columns are stretched
            c.drawBitmap(art, new Rect(0, 0, 1, bh), new RectF(0, 0, dst.left + 1, h), paint);
            c.drawBitmap(art, new Rect(bw - 1, 0, bw, bh), new RectF(dst.right - 1, 0, w, h), paint);
        }
        c.drawBitmap(art, null, dst, paint);
        c.restore();
    }

    private final Runnable longPress = new Runnable() {
        @Override
        public void run() {
            if (down >= 0) {
                longDone = true;
                performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                longKey(ids[down]);
            }
        }
    };

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        layoutArt();
        float x = ((side() ? getHeight() - e.getY() : e.getX()) - dst.left) / scale;
        float y = ((side() ? e.getX() : e.getY()) - dst.top) / scale;
        int action = e.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            down = -1;
            for (int i = 0; i < keys.length; i++) {
                if (keys[i].contains(x, y)) {
                    down = i;
                }
            }
            if (down >= 0) {
                longDone = false;
                ballMoved = false;
                ballX = x;
                ballY = y;
                performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);
                int id = ids[down];
                if (id == HOME || id == SEARCH || id == END || id == CALL) {
                    postDelayed(longPress, 500);
                }
            }
        } else if (down < 0) {
            return true;
        } else if (action == MotionEvent.ACTION_MOVE) {
            if (ids[down] == BALL) {
                // rolling the trackball: one D-pad step per 18dp of travel
                float dx = x - ballX, dy = y - ballY, step = 18 * d / scale;
                if (Math.abs(dx) >= step || Math.abs(dy) >= step) {
                    dpad(Math.abs(dx) > Math.abs(dy) ? (dx > 0 ? 22 : 21) : (dy > 0 ? 20 : 19));
                    ballX = x;
                    ballY = y;
                    ballMoved = true;
                }
            } else if (!keys[down].contains(x, y)) {
                removeCallbacks(longPress);
                down = -1;
            }
        } else if (action == MotionEvent.ACTION_UP) {
            removeCallbacks(longPress);
            if (!longDone && !(ids[down] == BALL && ballMoved)) {
                key(ids[down]);
            }
            down = -1;
        } else if (action == MotionEvent.ACTION_CANCEL) {
            removeCallbacks(longPress);
            down = -1;
        }
        return true;
    }

    /** the notification panel may take the key first (Back closes it) */
    private boolean intercepted(int action) {
        if (interceptor == null) {
            return false;
        }
        try {
            java.lang.reflect.Method m = interceptor.getClass().getMethod("onKeyAction", int.class);
            m.setAccessible(true);
            return (Boolean) m.invoke(interceptor, action);
        } catch (Throwable t) {
            return false;
        }
    }

    private void global(int action) {
        if (!intercepted(action)) {
            Rc.perform(svc, action);
        }
    }

    private void key(int id) {
        if (id == BACK) {
            global(AccessibilityService.GLOBAL_ACTION_BACK);
        } else if (id == HOME) {
            global(AccessibilityService.GLOBAL_ACTION_HOME);
        } else if (locked()) {
            return;
        } else if (id == MENU) {
            // Android 16+ has a Menu action of its own (GLOBAL_ACTION_MENU)
            if (Build.VERSION.SDK_INT >= 36 && svc.performGlobalAction(21)) {
                return;
            }
            shell(82, new Runnable() {
                @Override
                public void run() {
                    overflow();
                }
            });
        } else if (id == SEARCH) {
            if (!start(new Intent(SearchManager.INTENT_ACTION_GLOBAL_SEARCH))) {
                start(new Intent(Intent.ACTION_ASSIST));
            }
        } else if (id == CALL) {
            start(new Intent(Intent.ACTION_DIAL, Uri.parse("tel:")));
        } else if (id == END) {
            // End turns the screen off
            if (Build.VERSION.SDK_INT >= 28) {
                svc.performGlobalAction(8); // GLOBAL_ACTION_LOCK_SCREEN
            } else {
                shell(26, null);
            }
        } else if (id == BALL) {
            dpad(23);
        }
    }

    /**
     * The trackball's D-pad keys (KEYCODE_DPAD_UP 19 .. CENTER 23). Android 13+ lets an accessibility service press them
     * (GLOBAL_ACTION_DPAD_UP 16 .. CENTER 20); older versions need the shell.
     */
    private void dpad(int keycode) {
        if (locked()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && svc.performGlobalAction(keycode - 3)) {
            return;
        }
        shell(keycode, null);
    }

    private void longKey(int id) {
        if (id == HOME) {
            global(AccessibilityService.GLOBAL_ACTION_RECENTS); // holding Home showed the recent apps
        } else if (id == END) {
            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_POWER_DIALOG);
        } else if (!locked()) {
            start(new Intent(Intent.ACTION_VOICE_COMMAND)); // hold Search or Call: voice
        }
    }

    private boolean locked() {
        return com.techno.technoui.themes.common.lockscreen.LockScreen.holding();
    }

    private boolean start(Intent i) {
        try {
            svc.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** a real key event needs the shell (root); without it the fallback runs */
    private void shell(final int keycode, final Runnable fallback) {
        if (locked()) {
            return;
        }
        final boolean root = Rc.root(svc);
        new Thread(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                if (root) {
                    try {
                        ok = Runtime.getRuntime().exec(new String[] { "su", "-c", "input keyevent " + keycode }).waitFor() == 0;
                    } catch (Throwable t) {
                        // no root
                    }
                }
                if (!ok && fallback != null) {
                    post(fallback);
                }
            }
        }).start();
    }

    /** Menu without root: press the app's own "More options" button */
    private void overflow() {
        try {
            AccessibilityNodeInfo top = svc.getRootInActiveWindow();
            if (top == null) {
                return;
            }
            List<AccessibilityNodeInfo> found = top.findAccessibilityNodeInfosByText("More options");
            for (AccessibilityNodeInfo n : found) {
                if (n.performAction(AccessibilityNodeInfo.ACTION_CLICK)) {
                    return;
                }
            }
        } catch (Throwable t) {
            // nothing to press
        }
    }
}
