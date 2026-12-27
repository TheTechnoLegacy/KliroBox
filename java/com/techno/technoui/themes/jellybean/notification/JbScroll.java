package com.techno.technoui.themes.jellybean.notification;
import android.content.Context;
import android.view.MotionEvent;
/** ScrollView that lets the ExpandHelper port see touches first (like 4.2 ExpandHelper). */
public class JbScroll extends JbScrollView {
 private final JbExpander ex;
 public JbScroll(Context c){ super(c); ex = new JbExpander(this, c); }
 public boolean onInterceptTouchEvent(MotionEvent ev){
  if (ex.onIntercept(ev)) return true;
  return super.onInterceptTouchEvent(ev);
 }
 public boolean onTouchEvent(MotionEvent ev){
  if (ex.onTouch(ev)) return true;
  return super.onTouchEvent(ev);
 }
}
