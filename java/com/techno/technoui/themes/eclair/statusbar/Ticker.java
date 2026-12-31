package com.techno.technoui.themes.eclair.statusbar;

import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.text.Layout.Alignment;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.widget.ImageSwitcher;
import android.widget.TextSwitcher;
import android.widget.TextView;
import java.util.ArrayList;

/** Port of com.android.server.status.Ticker (Android 2.2). */
abstract class Ticker {
    private static final int TICKER_SEGMENT_DELAY = 3000;

    private final class Segment {
        final String key;
        final Drawable icon;
        final CharSequence text;
        int current;
        int next;
        boolean first;

        StaticLayout getLayout(CharSequence substr) {
            int w = textSwitcher.getWidth() - textSwitcher.getPaddingLeft() - textSwitcher.getPaddingRight();
            return new StaticLayout(substr, paint, Math.max(w, 1), Alignment.ALIGN_NORMAL, 1, 0, true);
        }

        CharSequence rtrim(CharSequence substr, int start, int end) {
            while (end > start && !TextUtils.isGraphic(substr.charAt(end - 1))) {
                end--;
            }
            if (end > start) {
                return substr.subSequence(start, end);
            }
            return null;
        }

        /** returns null if there is no more text */
        CharSequence getText() {
            if (current > text.length()) {
                return null;
            }
            CharSequence substr = text.subSequence(current, text.length());
            StaticLayout l = getLayout(substr);
            if (l.getLineCount() > 0) {
                int start = l.getLineStart(0);
                int end = l.getLineEnd(0);
                next = current + end;
                return rtrim(substr, start, end);
            }
            return null;
        }

        /** returns null if there is no more text */
        CharSequence advance() {
            first = false;
            int index = next;
            final int len = text.length();
            while (index < len && !TextUtils.isGraphic(text.charAt(index))) {
                index++;
            }
            if (index >= len) {
                return null;
            }

            CharSequence substr = text.subSequence(index, text.length());
            StaticLayout l = getLayout(substr);
            final int lineCount = l.getLineCount();
            for (int i = 0; i < lineCount; i++) {
                int start = l.getLineStart(i);
                int end = l.getLineEnd(i);
                if (i == lineCount - 1) {
                    next = len;
                } else {
                    next = index + l.getLineStart(i + 1);
                }
                CharSequence result = rtrim(substr, start, end);
                if (result != null) {
                    current = index + start;
                    return result;
                }
            }
            current = len;
            return null;
        }

        Segment(String key, Drawable icon, CharSequence text) {
            this.key = key;
            this.icon = icon;
            this.text = text;
            int index = 0;
            final int len = text.length();
            while (index < len && !TextUtils.isGraphic(text.charAt(index))) {
                index++;
            }
            current = index;
            next = index;
            first = true;
        }
    }

    private final Handler handler = new Handler();
    private final ArrayList<Segment> segments = new ArrayList<Segment>();
    private final TextPaint paint;
    private final ImageSwitcher iconSwitcher;
    private final TextSwitcher textSwitcher;

    Ticker(ImageSwitcher icons, TextSwitcher text) {
        iconSwitcher = icons;
        textSwitcher = text;
        paint = ((TextView) text.getChildAt(0)).getPaint();
    }

    void addEntry(String key, Drawable icon, CharSequence text) {
        int initialCount = segments.size();

        Segment newSegment = new Segment(key, icon, text);

        // prune out any preexisting ones for this notification, but not the current one.
        // let that finish, even if it's the same id
        for (int i = 1; i < initialCount; i++) {
            if (key.equals(segments.get(i).key)) {
                segments.set(i, newSegment);
                return;
            }
        }

        segments.add(newSegment);

        if (initialCount == 0 && segments.size() > 0) {
            Segment seg = segments.get(0);
            seg.first = false;

            iconSwitcher.setAnimateFirstView(false);
            iconSwitcher.reset();
            iconSwitcher.setImageDrawable(seg.icon);

            textSwitcher.setAnimateFirstView(false);
            textSwitcher.reset();
            textSwitcher.setText(seg.getText());

            tickerStarting();
            scheduleAdvance();
        }
    }

    void removeEntry(String key) {
        for (int i = segments.size() - 1; i >= 1; i--) {
            if (key.equals(segments.get(i).key)) {
                segments.remove(i);
            }
        }
    }

    void cancel() {
        handler.removeCallbacks(advanceTicker);
        segments.clear();
    }

    void halt() {
        cancel();
        tickerHalting();
    }

    void reflowText() {
        if (segments.size() > 0) {
            CharSequence text = segments.get(0).getText();
            textSwitcher.setCurrentText(text);
        }
    }

    private final Runnable advanceTicker = new Runnable() {
        @Override
        public void run() {
            while (segments.size() > 0) {
                Segment seg = segments.get(0);

                if (seg.first) {
                    // this makes the icon slide in for the first one for a given
                    // notification even if there are two notifications with the
                    // same icon in a row
                    iconSwitcher.setImageDrawable(seg.icon);
                }
                CharSequence text = seg.advance();
                if (text == null) {
                    segments.remove(0);
                    continue;
                }
                textSwitcher.setText(text);

                scheduleAdvance();
                break;
            }
            if (segments.size() == 0) {
                tickerDone();
            }
        }
    };

    private void scheduleAdvance() {
        handler.postDelayed(advanceTicker, TICKER_SEGMENT_DELAY);
    }

    abstract void tickerStarting();

    abstract void tickerDone();

    abstract void tickerHalting();
}
