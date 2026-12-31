package com.techno.technoui.themes.keylimepie.notification;
import android.content.Context;
import android.view.MotionEvent;
/** ScrollView that lets the ExpandHelper port see touches first (like 4.2 ExpandHelper). */
public class KkScroll extends KkScrollView {
 private final KkExpander ex;
 public KkScroll(Context c){ super(c); ex = new KkExpander(this, c); }
 public boolean onInterceptTouchEvent(MotionEvent ev){
  if (ex.onIntercept(ev)) return true;
  return super.onInterceptTouchEvent(ev);
 }
 public boolean onTouchEvent(MotionEvent ev){
  if (ex.onTouch(ev)) return true;
  return super.onTouchEvent(ev);
 }
}
