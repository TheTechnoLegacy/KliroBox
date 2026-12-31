package com.techno.technoui.themes.keylimepie.notification;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.text.format.DateUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Chronometer;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;

import com.techno.technoui.settings.customfont.Fonts;

import java.text.NumberFormat;
import java.util.Date;

/** Android 4.4 notification card content, built from notification_template_base / big_base / big_text / inbox / big_picture. */
public final class KkTpl {
    private KkTpl() {
    }

    public interface Sink {
        void action(PendingIntent pi);
    }

    public interface Exp {
        boolean wantsExpanded();

        void userExpand(boolean e);

        void autoExpand(boolean first);
    }

    static float D;

    static int dp(float v) {
        return Math.round(v * D);
    }

    static CharSequence cs(Bundle b, String k) {
        try {
            return b.getCharSequence(k);
        } catch (Throwable t) {
            return null;
        }
    }

    /** True when the card has something more to show when expanded. */
    public static boolean canExpand(Notification n) {
        try {
            if (n.contentView != null) {
                return n.bigContentView != null;
            }
            Bundle e = n.extras;
            if (n.actions != null && n.actions.length > 0) {
                return true;
            }
            if (e == null) {
                return false;
            }
            return !TextUtils.isEmpty(cs(e, "android.bigText")) || e.getCharSequenceArray("android.textLines") != null
                    || e.get("android.picture") != null;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void setHeight(View content, boolean expanded, float density) {
        ViewGroup.LayoutParams lp = content.getLayoutParams();
        if (lp != null) {
            lp.height = expanded ? ViewGroup.LayoutParams.WRAP_CONTENT : Math.round(64f * density);
            if (lp instanceof RelativeLayout.LayoutParams) {
                ((RelativeLayout.LayoutParams) lp).bottomMargin = expanded ? Math.round(3f * density) : 0;
            }
            content.setLayoutParams(lp);
        }
    }

    static TextView tv(Context c, float sp, int color, boolean single) {
        TextView t = new TextView(c);
        t.setTextSize(TypedValue.COMPLEX_UNIT_DIP, sp);
        t.setTextColor(color);
        if (single) {
            t.setSingleLine(true);
            t.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            t.setHorizontalFadingEdgeEnabled(true);
        }
        Fonts.apply(t);
        return t;
    }

    static LinearLayout.LayoutParams lp(int w, int h) {
        return new LinearLayout.LayoutParams(w, h);
    }

    static LinearLayout.LayoutParams lpm(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(l, t, r, b);
        return p;
    }

    static CharSequence when(Context c, long w) {
        Date d = new Date(w);
        return DateUtils.isToday(w) ? DateFormat.getTimeFormat(c).format(d) : DateFormat.getDateFormat(c).format(d);
    }

    static Drawable rid(Context c, String name) {
        try {
            int id = c.getResources().getIdentifier(name, "drawable", c.getPackageName());
            return id == 0 ? null : c.getResources().getDrawable(id);
        } catch (Throwable t) {
            return null;
        }
    }

    static void background(Context c, View v, boolean low) {
        StateListDrawable s = new StateListDrawable();
        String b = low ? "kk_notification_bg_low" : "kk_notification_bg_normal";
        Drawable p = rid(c, low ? "kk_notification_bg_low_pressed" : "kk_notification_bg_normal_pressed");
        Drawable n = rid(c, low ? "kk_notification_bg_low_normal" : "kk_notification_bg_normal");
        if (p == null || n == null) {
            return;
        }
        s.addState(new int[]{android.R.attr.state_pressed}, p);
        s.addState(new int[0], n);
        s.setExitFadeDuration(c.getResources().getInteger(android.R.integer.config_mediumAnimTime));
        v.setBackgroundDrawable(s);
    }

    static View divider(Context c, int hPx) {
        View v = new View(c);
        v.setBackgroundColor(0x33ffffff);
        v.setLayoutParams(lp(ViewGroup.LayoutParams.MATCH_PARENT, hPx));
        return v;
    }

    /**
     * Fills {@code content} (its left padding already reserves the 64dp icon column). Returns true when an
     * expanded layout is available for this notification.
     */
    public static boolean build(Context svc, Context pkg, LinearLayout content, Notification n, Bundle ex,
                                Drawable rightIcon, boolean expanded, final Sink sink) {
        D = svc.getResources().getDisplayMetrics().density;
        if (ex == null) {
            ex = new Bundle();
        }
        boolean canExp = canExpand(n);
        boolean low = n.priority < Notification.PRIORITY_LOW;
        background(svc, content, low);
        content.setPadding(dp(64), 0, 0, 0);

        CharSequence title = cs(ex, "android.title");
        if (TextUtils.isEmpty(title)) {
            title = n.tickerText;
        }
        CharSequence text = cs(ex, "android.text");
        CharSequence sub = cs(ex, "android.subText");
        CharSequence info = cs(ex, "android.infoText");
        CharSequence bigText = cs(ex, "android.bigText");
        CharSequence summary = cs(ex, "android.summaryText");
        CharSequence[] lines = null;
        Bitmap pic = null;
        try {
            lines = ex.getCharSequenceArray("android.textLines");
            Object po = ex.get("android.picture");
            if (po instanceof Bitmap) {
                pic = (Bitmap) po;
            }
            CharSequence bt = cs(ex, "android.title.big");
            if (expanded && !TextUtils.isEmpty(bt)) {
                title = bt;
            }
        } catch (Throwable t) {
        }
        boolean showBigText = expanded && !TextUtils.isEmpty(bigText);
        boolean showInbox = expanded && !showBigText && lines != null && lines.length > 0;
        boolean showPic = expanded && !showBigText && !showInbox && pic != null;
        boolean big = expanded && canExp;

        boolean showLine3 = false, showLine2 = false;
        if (text != null) {
            showLine3 = true;
        }
        if (TextUtils.isEmpty(info) && n.number > 0) {
            info = n.number > 999 ? "999+" : NumberFormat.getIntegerInstance().format(n.number);
        }
        if (!TextUtils.isEmpty(info)) {
            showLine3 = true;
        }
        CharSequence line3Text = text, line2Text = null;
        int pmax = ex.getInt("android.progressMax", 0);
        boolean pind = ex.getBoolean("android.progressIndeterminate", false);
        boolean prog = false;
        if (sub != null) {
            line3Text = sub;
            showLine3 = true;
            if (text != null) {
                line2Text = text;
                showLine2 = true;
            }
        } else if (pmax != 0 || pind) {
            prog = true;
            showLine2 = true;
        }
        if (showBigText) {
            line3Text = summary;
            showLine3 = !TextUtils.isEmpty(summary) || !TextUtils.isEmpty(info);
        }
        if (showInbox && !TextUtils.isEmpty(summary)) {
            line3Text = summary;
        }

        // outer column (marginStart 64dp comes from the content padding)
        LinearLayout box = new LinearLayout(svc);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.TOP);
        box.setMinimumHeight(dp(64));
        boolean tall = big && (showBigText || showInbox);
        box.setPadding(0, dp(tall ? 0 : 2), dp(tall ? 0 : 8), dp(2));
        content.addView(box, lp(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        ViewGroup colParent = box;
        int mS = dp(8), mE = tall ? 0 : 0;
        if (tall) {
            LinearLayout inner = new LinearLayout(svc);
            inner.setOrientation(LinearLayout.VERTICAL);
            inner.setMinimumHeight(dp(64));
            box.addView(inner, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, dp(8), 0, dp(8), 0));
            colParent = inner;
            mS = 0;
        }

        // line1: title + time/chronometer
        LinearLayout line1 = new LinearLayout(svc);
        line1.setOrientation(LinearLayout.HORIZONTAL);
        line1.setPadding(0, showLine2 && !big ? 0 : dp(tall ? 8 : 6), 0, 0);
        colParent.addView(line1, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, mS, 0, big && !tall ? dp(8) - 0 : 0, 0));
        TextView t = tv(svc, 18, 0xffffffff, true);
        Typeface lt = Typeface.create("sans-serif-light", Typeface.NORMAL);
        t.setTypeface(lt);
        Fonts.apply(t);
        t.setText(title);
        line1.addView(t, lp(0, ViewGroup.LayoutParams.WRAP_CONTENT));
        ((LinearLayout.LayoutParams) t.getLayoutParams()).weight = 1;
        if (n.when > 0 && ex.getBoolean("android.showWhen", true)) {
            if (ex.getBoolean("android.showChronometer", false)) {
                Chronometer ch = new Chronometer(svc);
                ch.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 12);
                ch.setTextColor(0xff999999);
                ch.setGravity(Gravity.CENTER);
                ch.setSingleLine(true);
                ch.setPadding(dp(8), 0, 0, 0);
                ch.setBase(n.when + (SystemClock.elapsedRealtime() - System.currentTimeMillis()));
                ch.start();
                Fonts.apply(ch);
                LinearLayout.LayoutParams p = lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                p.gravity = Gravity.CENTER;
                line1.addView(ch, p);
            } else {
                TextView tm = tv(svc, 12, 0xff999999, true);
                tm.setGravity(Gravity.CENTER);
                tm.setPadding(dp(8), 0, 0, 0);
                tm.setText(when(svc, n.when));
                LinearLayout.LayoutParams p = lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                p.gravity = Gravity.CENTER;
                line1.addView(tm, p);
            }
        }

        // line 2 (content text when a sub text exists)
        if (showLine2 && line2Text != null) {
            TextView t2 = tv(svc, 12, 0xff999999, true);
            t2.setText(line2Text);
            colParent.addView(t2, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, mS, dp(-2), tall ? 0 : 0, dp(-2)));
        }
        if (prog) {
            ProgressBar pb = new ProgressBar(svc, null, android.R.attr.progressBarStyleHorizontal);
            pb.setIndeterminate(pind);
            if (!pind) {
                pb.setMax(pmax);
                pb.setProgress(ex.getInt("android.progress", 0));
            }
            colParent.addView(pb, lpm(ViewGroup.LayoutParams.MATCH_PARENT, dp(12), mS, 0, 0, big ? dp(8) : 0));
        }

        // big content
        if (showBigText) {
            TextView bt = tv(svc, 14, 0xff999999, false);
            bt.setSingleLine(false);
            bt.setMaxLines(8);
            bt.setEllipsize(TextUtils.TruncateAt.END);
            bt.setText(bigText);
            colParent.addView(bt, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 0, 0, dp(10)));
        }
        if (showInbox) {
            int cnt = Math.min(lines.length, 5);
            for (int i = 0; i < cnt; i++) {
                TextView l = tv(svc, 14, 0xff999999, false);
                l.setSingleLine(true);
                l.setEllipsize(TextUtils.TruncateAt.END);
                l.setText(lines[i]);
                colParent.addView(l, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, mS, 0, 0, 0));
            }
        }

        // actions divider + list (expanded only)
        boolean hasActions = big && n.actions != null && n.actions.length > 0;
        if (hasActions && !showPic) {
            if (tall && showLine3) {
                // text/summary row sits below the actions in big_text
            }
            box.addView(divider(svc, 1), lpm(ViewGroup.LayoutParams.MATCH_PARENT, 1, 0, 0, 0, 0));
            box.addView(actions(svc, pkg, n, sink), lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 0, 0, 0));
        }
        if (tall && showLine3) {
            box.addView(divider(svc, 1), lpm(ViewGroup.LayoutParams.MATCH_PARENT, 1, 0, 0, 0, dp(8)));
        }

        // line3: text + info + small icon
        if (showLine3) {
            LinearLayout l3 = new LinearLayout(svc);
            l3.setOrientation(LinearLayout.HORIZONTAL);
            l3.setGravity(Gravity.CENTER_VERTICAL);
            ViewGroup tgt = tall ? box : colParent;
            int ms = tall ? dp(8) : mS;
            tgt.addView(l3, lpm(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, ms, 0, tall ? dp(8) : 0, tall ? dp(8) : 0));
            TextView x = tv(svc, showLine2 && !big ? 12 : 14, 0xff999999, true);
            x.setText(line3Text);
            LinearLayout.LayoutParams xp = lp(0, ViewGroup.LayoutParams.WRAP_CONTENT);
            xp.weight = 1;
            xp.gravity = Gravity.CENTER;
            l3.addView(x, xp);
            if (!TextUtils.isEmpty(info)) {
                TextView i = tv(svc, 12, 0xff999999, true);
                i.setGravity(Gravity.CENTER);
                i.setPadding(dp(8), 0, 0, 0);
                i.setText(info);
                LinearLayout.LayoutParams p = lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                p.gravity = Gravity.CENTER;
                l3.addView(i, p);
            }
            if (rightIcon != null) {
                ImageView r = new ImageView(svc);
                r.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                r.setImageDrawable(rightIcon);
                r.setAlpha(153);
                LinearLayout.LayoutParams p = lp(dp(16), dp(16));
                p.leftMargin = dp(8);
                p.gravity = Gravity.CENTER;
                l3.addView(r, p);
            }
        } else if (rightIcon != null && false) {
            // right_icon lives in line3, which 4.4 hides when there is no text
        }

        // big picture
        if (showPic) {
            ImageView iv = new ImageView(svc);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            iv.setImageBitmap(pic);
            // the picture runs full width below the 64dp header, behind the action bar
            ViewGroup root = (ViewGroup) content;
            LinearLayout.LayoutParams p = lpm(ViewGroup.LayoutParams.MATCH_PARENT, dp(192), 0, 0, 0, 0);
            content.setPadding(0, 0, 0, 0);
            LinearLayout wrap = new LinearLayout(svc);
            wrap.setOrientation(LinearLayout.VERTICAL);
            content.removeAllViews();
            // header: re-add the 64dp column shell
            LinearLayout head = new LinearLayout(svc);
            head.setOrientation(LinearLayout.VERTICAL);
            head.setPadding(dp(64), 0, 0, 0);
            box.setPadding(0, dp(2), dp(8), dp(2));
            head.addView(box, lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(64)));
            content.addView(head, lp(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            content.addView(iv, p);
            if (hasActions) {
                LinearLayout ab = new LinearLayout(svc);
                ab.setBackgroundColor(0xcc111111);
                ab.setPadding(dp(64), 0, 0, 0);
                ab.addView(actions(svc, pkg, n, sink), lp(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                content.addView(ab, lp(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }
        return canExp;
    }

    static LinearLayout actions(Context svc, Context pkg, Notification n, final Sink sink) {
        LinearLayout row = new LinearLayout(svc);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setShowDividers(LinearLayout.SHOW_DIVIDER_MIDDLE);
        ColorDrawable cd = new ColorDrawable(0x33ffffff);
        cd.setBounds(0, 0, 1, 1);
        row.setDividerDrawable(new android.graphics.drawable.InsetDrawable(cd, 0, dp(12), 0, dp(12)) {
            @Override
            public int getIntrinsicWidth() {
                return 1;
            }
        });
        row.setPadding(0, 0, 0, dp(8));
        int cnt = Math.min(n.actions.length, 3);
        for (int i = 0; i < cnt; i++) {
            final Notification.Action a = n.actions[i];
            TextView b = new TextView(svc);
            b.setText(a.title);
            b.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 14);
            b.setTextColor(0xffcccccc);
            b.setSingleLine(true);
            b.setEllipsize(TextUtils.TruncateAt.END);
            b.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            b.setPadding(dp(8), 0, 0, 0);
            b.setMinHeight(dp(48));
            b.setCompoundDrawablePadding(dp(8));
            if (a.icon != 0) {
                try {
                    Drawable ic = pkg.getResources().getDrawable(a.icon);
                    b.setCompoundDrawablesWithIntrinsicBounds(ic, null, null, null);
                } catch (Throwable t) {
                }
            }
            StateListDrawable s = new StateListDrawable();
            s.addState(new int[]{android.R.attr.state_pressed}, new ColorDrawable(0x33ffffff));
            b.setBackgroundDrawable(s);
            Fonts.apply(b);
            if (a.actionIntent != null) {
                b.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        sink.action(a.actionIntent);
                    }
                });
            }
            LinearLayout.LayoutParams p = lp(0, dp(48));
            p.weight = 1;
            row.addView(b, p);
        }
        return row;
    }
}
