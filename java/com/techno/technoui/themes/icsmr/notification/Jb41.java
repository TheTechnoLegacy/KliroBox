package com.techno.technoui.themes.icsmr.notification;

import android.content.Context;
import android.content.Intent;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Method;

/** Android 4.1 (JB 4.1.2) specific notification panel layout: header = clock, date, rotation lock,
 *  settings button (opens Settings, no quick settings), spacer, clear-all. Panel is full height. */
public class Jb41 {
    static final int SETTINGS = 0x7f0203f0, CLEAR = 0x7f0203f1, ROTATE = 0x7f0203f2, HEADER_BG = 0x7f0203f3;

    static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    static boolean locked(Context c) {
        try {
            return Settings.System.getInt(c.getContentResolver(), "accelerometer_rotation", 1) == 0;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void fix(final Context c, final View panel, ImageView clear, ImageView sb, ImageView nb,
                           View handle, TextView carrier, LinearLayout content, final Object qs) {
        try {
            ViewGroup row = (ViewGroup) clear.getParent();
            ViewGroup fl = (ViewGroup) sb.getParent();
            View datetime = row.getChildAt(0);
            // 4.1 header has no button background on the clock/date block
            datetime.setBackgroundDrawable(null);
            row.setBackgroundResource(HEADER_BG);
            // settings button: opens the Settings app (no QS flip in 4.1)
            nb.setVisibility(View.GONE);
            sb.setImageResource(SETTINGS);
            sb.setBackgroundDrawable(null);
            sb.setScaleType(ImageView.ScaleType.CENTER);
            sb.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        c.startActivity(new Intent(Settings.ACTION_SETTINGS).setFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                    } catch (Throwable t) {
                    }
                    try {
                        Method m = panel.getClass().getMethod("collapse");
                        m.invoke(panel);
                    } catch (Throwable t) {
                    }
                }
            });
            ViewGroup.LayoutParams slp = sb.getLayoutParams();
            slp.width = dp(c, 48);
            slp.height = dp(c, 48);
            sb.setLayoutParams(slp);
            ViewGroup.LayoutParams flp = fl.getLayoutParams();
            flp.width = dp(c, 48);
            flp.height = dp(c, 48);
            fl.setLayoutParams(flp);
            // clear all
            clear.setImageResource(CLEAR);
            clear.setBackgroundDrawable(null);
            clear.setScaleType(ImageView.ScaleType.CENTER);
            ViewGroup.LayoutParams clp = clear.getLayoutParams();
            clp.width = dp(c, 48);
            clp.height = dp(c, 48);
            clear.setLayoutParams(clp);
            // rotation lock toggle between date and settings button
            final ImageView rot = new ImageView(c);
            rot.setImageResource(ROTATE);
            rot.setScaleType(ImageView.ScaleType.CENTER);
            rot.setClickable(true);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(dp(c, 32), dp(c, 32));
            rlp.setMargins(dp(c, 8), dp(c, 8), dp(c, 8), dp(c, 8));
            rlp.gravity = Gravity.CENTER_VERTICAL;
            rot.setSelected(locked(c));
            rot.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        Method m = qs.getClass().getMethod("onTile", int.class);
                        m.invoke(qs, 5);
                    } catch (Throwable t) {
                    }
                    rot.postDelayed(new Runnable() {
                        public void run() {
                            rot.setSelected(locked(c));
                        }
                    }, 400);
                }
            });
            row.addView(rot, 1, rlp);
            row.removeView(fl);
            row.addView(fl, 2);
            row.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                public void onViewAttachedToWindow(View v) {
                    rot.setSelected(locked(c));
                }

                public void onViewDetachedFromWindow(View v) {
                }
            });
            // handle / carrier label dimensions (same as the 4.2 handle: 36dp, underlap 32dp)
            ViewGroup.LayoutParams hlp = handle.getLayoutParams();
            hlp.height = dp(c, 36);
            handle.setLayoutParams(hlp);
            ViewGroup.LayoutParams ca = carrier.getLayoutParams();
            if (ca instanceof ViewGroup.MarginLayoutParams) {
                ((ViewGroup.MarginLayoutParams) ca).bottomMargin = dp(c, 36);
                carrier.setLayoutParams(ca);
            }
            ViewGroup.LayoutParams cl = content.getLayoutParams();
            if (cl instanceof ViewGroup.MarginLayoutParams) {
                ((ViewGroup.MarginLayoutParams) cl).bottomMargin = dp(c, 32);
                content.setLayoutParams(cl);
            }
        } catch (Throwable t) {
        }
    }
}
