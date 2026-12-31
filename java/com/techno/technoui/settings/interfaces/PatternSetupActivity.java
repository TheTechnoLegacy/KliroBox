package com.techno.technoui.settings.interfaces;
import com.techno.technoui.themes.common.lockscreen.PatternStore;
import com.techno.technoui.themes.jellybean.lockscreen.LockPatternView42;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.techno.technoui.themes.common.prefs.IcsSettings;
import java.util.ArrayList;
import java.util.List;

/** ChooseLockPattern (4.2.2): draw a pattern (at least 4 dots), then draw it again to confirm. */
public class PatternSetupActivity extends Activity implements LockPatternView42.OnPatternListener {
    private LockPatternView42 view;
    private TextView head;
    private Button cancel;
    private Button action;
    private List<LockPatternView42.Cell> first;
    private List<LockPatternView42.Cell> current;
    private int stage; // 0 draw, 1 recorded, 2 confirm, 3 confirmed

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTheme(android.R.style.Theme_Holo);
        setTitle("Pattern unlock");
        float d = getResources().getDisplayMetrics().density;
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setBackgroundColor(Color.BLACK);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        head = new TextView(this);
        head.setTextColor(Color.WHITE);
        head.setTextSize(20);
        head.setGravity(Gravity.CENTER);
        head.setPadding((int) (16 * d), (int) (24 * d), (int) (16 * d), (int) (8 * d));
        col.addView(head, new LinearLayout.LayoutParams(-1, -2));
        view = new LockPatternView42(this);
        view.setOnPatternListener(this);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, 0, 1f);
        lp.leftMargin = lp.rightMargin = (int) (16 * d);
        col.addView(view, lp);
        LinearLayout row = new LinearLayout(this);
        cancel = new Button(this);
        action = new Button(this);
        row.addView(cancel, new LinearLayout.LayoutParams(0, -2, 1f));
        row.addView(action, new LinearLayout.LayoutParams(0, -2, 1f));
        col.addView(row, new LinearLayout.LayoutParams(-1, -2));
        setContentView(col);
        cancel.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) {
                if (stage == 0 || stage == 3) {
                    finish();
                } else {
                    restart();
                }
            }
        });
        action.setOnClickListener(new android.view.View.OnClickListener() {
            public void onClick(android.view.View v) {
                if (stage == 1) {
                    first = new ArrayList<LockPatternView42.Cell>(current);
                    stage = 2;
                    view.clearPattern();
                    view.enableInput();
                    update();
                } else if (stage == 3) {
                    PatternStore.save(PatternSetupActivity.this, first);
                    Toast.makeText(PatternSetupActivity.this, "Pattern saved", Toast.LENGTH_SHORT).show();
                    finish();
                }
            }
        });
        restart();
    }

    private void restart() {
        stage = 0;
        first = null;
        view.clearPattern();
        view.enableInput();
        update();
    }

    private void update() {
        switch (stage) {
            case 0:
                head.setText("Draw an unlock pattern");
                cancel.setText("Cancel");
                action.setText("Continue");
                action.setEnabled(false);
                break;
            case 1:
                head.setText("Pattern recorded");
                cancel.setText("Retry");
                action.setText("Continue");
                action.setEnabled(true);
                break;
            case 2:
                head.setText("Draw pattern again to confirm");
                cancel.setText("Cancel");
                action.setText("Confirm");
                action.setEnabled(false);
                break;
            default:
                head.setText("Your new unlock pattern");
                cancel.setText("Cancel");
                action.setText("Confirm");
                action.setEnabled(true);
                break;
        }
    }

    public void onPatternStart() {
    }

    public void onPatternCleared() {
    }

    public void onPatternCellAdded(List<LockPatternView42.Cell> p) {
    }

    public void onPatternDetected(List<LockPatternView42.Cell> p) {
        if (stage == 0) {
            if (p.size() < PatternStore.MIN_LENGTH) {
                head.setText("Connect at least 4 dots. Try again:");
                view.setDisplayMode(LockPatternView42.DisplayMode.Wrong);
                view.postDelayed(new Runnable() {
                    public void run() {
                        view.clearPattern();
                    }
                }, 1500);
                return;
            }
            current = new ArrayList<LockPatternView42.Cell>(p);
            stage = 1;
            view.disableInput();
            update();
        } else if (stage == 2) {
            if (java.util.Arrays.equals(PatternStore.hash(first), PatternStore.hash(p))) {
                stage = 3;
                view.disableInput();
                update();
            } else {
                head.setText("Try again");
                view.setDisplayMode(LockPatternView42.DisplayMode.Wrong);
                view.postDelayed(new Runnable() {
                    public void run() {
                        view.clearPattern();
                    }
                }, 1500);
            }
        }
    }
}
