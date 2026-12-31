package com.techno.technoui.settings.about;

import android.app.Activity;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Typeface;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Random;

/** Android 4.1-4.3 PlatLogoActivity easter egg (tap = toast + new picture), using the app icon tinted in random colours. */
public class EggActivity extends Activity {
    Toast mToast;
    ImageView mContent;
    final Random rnd = new Random();
    float hue;

    private View makeView() {
        DisplayMetrics metrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metrics);

        LinearLayout view = new LinearLayout(this);
        view.setOrientation(LinearLayout.VERTICAL);
        view.setLayoutParams(new ViewGroup.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        final int p = (int) (8 * metrics.density);
        view.setPadding(p, p, p, p);

        Typeface light = Typeface.create("sans-serif-light", Typeface.NORMAL);
        Typeface normal = Typeface.create("sans-serif", Typeface.BOLD);

        final float size = 14 * metrics.density;
        final LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.gravity = Gravity.CENTER_HORIZONTAL;
        lp.bottomMargin = (int) (-4 * metrics.density);

        TextView tv = new TextView(this);
        if (light != null) tv.setTypeface(light);
        tv.setTextSize(1.25f * size);
        tv.setTextColor(0xFFFFFFFF);
        tv.setShadowLayer(4 * metrics.density, 0, 2 * metrics.density, 0x66000000);
        tv.setText("KliroBox 2.0");
        view.addView(tv, lp);

        tv = new TextView(this);
        if (normal != null) tv.setTypeface(normal);
        tv.setTextSize(size);
        tv.setTextColor(0xFFFFFFFF);
        tv.setShadowLayer(4 * metrics.density, 0, 2 * metrics.density, 0x66000000);
        tv.setText("Banana Bread");
        view.addView(tv, lp);

        return view;
    }

    static ColorMatrixColorFilter hueFilter(float deg) {
        double a = Math.toRadians(deg);
        float cos = (float) Math.cos(a), sin = (float) Math.sin(a);
        float lr = 0.213f, lg = 0.715f, lb = 0.072f;
        float[] m = {
            lr + cos * (1 - lr) + sin * (-lr), lg + cos * (-lg) + sin * (-lg), lb + cos * (-lb) + sin * (1 - lb), 0, 0,
            lr + cos * (-lr) + sin * 0.143f, lg + cos * (1 - lg) + sin * 0.140f, lb + cos * (-lb) + sin * (-0.283f), 0, 0,
            lr + cos * (-lr) + sin * (-(1 - lr)), lg + cos * (-lg) + sin * lg, lb + cos * (1 - lb) + sin * lb, 0, 0,
            0, 0, 0, 1, 0};
        return new ColorMatrixColorFilter(new ColorMatrix(m));
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        mToast = Toast.makeText(this, "", Toast.LENGTH_LONG);
        mToast.setView(makeView());

        DisplayMetrics metrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(metrics);

        mContent = new ImageView(this);
        mContent.setImageResource(getResources().getIdentifier("ic_launcher", "drawable", getPackageName()));
        mContent.setScaleType(ImageView.ScaleType.FIT_CENTER);
        final int p = (int) (32 * metrics.density);
        mContent.setPadding(p, p, p, p);
        hue = rnd.nextFloat() * 360f;
        mContent.setColorFilter(hueFilter(hue));

        mContent.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                mToast.show();
                hue = (hue + 40f + rnd.nextFloat() * 280f) % 360f;
                mContent.setColorFilter(hueFilter(hue));
                mContent.animate().cancel();
                mContent.setScaleX(0.9f);
                mContent.setScaleY(0.9f);
                mContent.animate().scaleX(1f).scaleY(1f).setDuration(180).start();
            }
        });
        setContentView(mContent);
    }
}
