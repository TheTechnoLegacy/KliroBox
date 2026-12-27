package com.techno.technoui.themes.jellybean.notification;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Vibrator;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.RelativeLayout;

/** Port of AOSP 4.2.2 SystemUI ExpandHelper (BLINDS / PULL / STRETCH + glow) for the JB notification pile. */
public class JbExpander {
 private static final long GLOW_DURATION = 150;
 private static final float GLOW_BASE = 0.5f;
 private static final int BLINDS = 1, PINCH = 2;
 private final JbScrollView scroll; private final Context ctx;
 private final float slop, popThreshold, spanMin, density;
 private JbNotificationRow row; private boolean expanding, watching, pinchArmed, popped;
 private int style, oldH, small, natural;
 private float downX, downY, baseY, span0, focus0, curGlow, prevGlow;
 private View topGlow, bottomGlow; private boolean glowAnimating;

 public JbExpander(JbScrollView s, Context c){
  scroll=s; ctx=c; density=c.getResources().getDisplayMetrics().density;
  slop=ViewConfiguration.get(c).getScaledTouchSlop();
  popThreshold=32*density; spanMin=25*density;
 }
 private static float focusY(MotionEvent e){ float s=0; int n=e.getPointerCount(); for(int i=0;i<n;i++) s+=e.getY(i); return s/n; }
 private static float spanX(MotionEvent e){ return Math.abs(e.getX(0)-e.getX(1)); }
 private static float spanY(MotionEvent e){ return Math.abs(e.getY(0)-e.getY(1)); }
 private static float span(MotionEvent e){ float x=spanX(e),y=spanY(e); return (float)Math.sqrt(x*x+y*y); }

 private JbNotificationRow rowAt(float y){
  if (scroll.getChildCount()==0 || !(scroll.getChildAt(0) instanceof ViewGroup)) return null;
  ViewGroup pile=(ViewGroup)scroll.getChildAt(0);
  int py=(int)(y+scroll.getScrollY()-pile.getTop());
  for(int i=0;i<pile.getChildCount();i++){
   View v=pile.getChildAt(i);
   if(v.getVisibility()==View.GONE) continue;
   if(py>=v.getTop() && py<v.getBottom()) return (v instanceof JbNotificationRow)?(JbNotificationRow)v:null;
  }
  return null;
 }
 private static boolean canExpand(JbNotificationRow r){ return r!=null && r.isExpandable() && r.getBigHeight()>r.getSmallHeight(); }

 private void reset(){ row=null; expanding=false; watching=false; pinchArmed=false; popped=false; style=0; }

 public boolean onIntercept(MotionEvent ev){
  int a=ev.getActionMasked();
  switch(a){
  case MotionEvent.ACTION_DOWN:
   if(expanding) finish(false);
   reset(); downX=ev.getX(); downY=ev.getY();
   JbNotificationRow r=rowAt(downY);
   // one-finger pull (BLINDS) is disabled: notifications only expand with two fingers (PINCH/PULL)
   return false;
  case MotionEvent.ACTION_POINTER_DOWN:
   if(!expanding && ev.getPointerCount()==2){
    JbNotificationRow p=rowAt(focusY(ev));
    if(canExpand(p)){ row=p; watching=false; pinchArmed=true; span0=span(ev); focus0=focusY(ev); }
   }
   return false;
  case MotionEvent.ACTION_MOVE:
   if(expanding) return true;
   if(pinchArmed && ev.getPointerCount()>=2){
    float ds=span(ev)-span0, df=focusY(ev)-focus0;
    // PULL needs the fingers spread horizontally (xspan > pull_span_min and > yspan)
    boolean pull = spanX(ev)>spanMin && spanX(ev)>spanY(ev);
    if(Math.abs(ds)>slop || (pull && Math.abs(df)>slop)){
     if(start(row,PINCH)){ span0=span(ev); focus0=focusY(ev); return true; }
    }
   } else if(watching && ev.getPointerCount()==1){
    float dy=ev.getY()-downY, dx=ev.getX()-downX;
    if(dy>slop && dy>Math.abs(dx)){
     watching=false;
     if(start(row,BLINDS)){ baseY=ev.getY(); popped=false; return true; }
    }
   }
   return false;
  case MotionEvent.ACTION_UP: case MotionEvent.ACTION_CANCEL:
   if(expanding){ finish(a==MotionEvent.ACTION_CANCEL); return true; }
   reset(); return false;
  }
  return expanding;
 }

 public boolean onTouch(MotionEvent ev){
  if(!expanding) return false;
  int a=ev.getActionMasked();
  if(a==MotionEvent.ACTION_MOVE){
   if(style==BLINDS){
    float y=ev.getY();
    if(!popped){
     float pull=y-baseY;
     setGlow(calculateGlow(4*Math.max(pull,0),0));
     if(pull>popThreshold){ popped=true; vibrate(); baseY=y; setGlow(GLOW_BASE); }
    } else {
     float target=y-baseY+oldH;
     int h=clamp(target);
     row.setContentHeight(h);
     setGlow(calculateGlow(target,h));
    }
   } else if(ev.getPointerCount()>=2){
    float drag=focusY(ev)-focus0, sp=span(ev)-span0;
    float pull=Math.abs(drag)+Math.abs(sp)+1;
    float hand=drag*Math.abs(drag)/pull + sp*Math.abs(sp)/pull;
    float target=hand+oldH;
    int h=clamp(target);
    row.setContentHeight(h);
    setGlow(calculateGlow(target,h));
   }
   return true;
  }
  if(a==MotionEvent.ACTION_UP||a==MotionEvent.ACTION_CANCEL){ finish(a==MotionEvent.ACTION_CANCEL); return true; }
  if(a==MotionEvent.ACTION_POINTER_UP && style==PINCH && ev.getPointerCount()<=2){ finish(false); return true; }
  return true;
 }

 private int clamp(float v){ return (int)Math.max(small, Math.min(natural, v)); }

 private boolean start(JbNotificationRow r, int st){
  if(r==null||!canExpand(r)) return false;
  row=r; style=st; small=r.getSmallHeight(); natural=r.getBigHeight();
  r.beginPinch(); oldH=r.getContentHeight(); expanding=true;
  ensureGlow(r); prevGlow=0; setGlow(GLOW_BASE);
  scroll.requestDisallowInterceptTouchEvent(true);
  return true;
 }

 private void finish(boolean cancel){
  if(!expanding||row==null){ reset(); return; }
  int cur=row.getContentHeight();
  boolean wasClosed=oldH<=small;
  int target;
  if(cancel || (style==BLINDS && !popped)) target=wasClosed?small:natural;
  else if(wasClosed) target=cur>small?natural:small;
  else target=cur<natural?small:natural;
  setGlow(0);
  boolean full=target==natural;
  JbNotificationRow r=row;
  expanding=false; row=null; style=0;
  r.endPinch(full,full);
 }

 private float calculateGlow(float target,float actual){
  float stretch=Math.abs(target-actual)/(small*2f);
  float strength=1f/(1f+(float)Math.exp(-(8*stretch-5)));
  return GLOW_BASE+strength*(1f-GLOW_BASE);
 }

 private void vibrate(){
  try{ Vibrator v=(Vibrator)ctx.getSystemService(Context.VIBRATOR_SERVICE); if(v!=null) v.vibrate(10); }catch(Throwable t){}
 }

 private View glow(JbNotificationRow r,String name,int rule){
  int id=ctx.getResources().getIdentifier(name,"drawable",ctx.getPackageName());
  View v=new View(ctx);
  if(id!=0){ Drawable d=ctx.getResources().getDrawable(id); v.setBackgroundDrawable(d); }
  RelativeLayout.LayoutParams lp=new RelativeLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,Math.round(3*density));
  lp.addRule(rule);
  v.setAlpha(0f); v.setVisibility(View.INVISIBLE);
  r.addView(v,lp);
  return v;
 }
 private final java.util.WeakHashMap<JbNotificationRow,View[]> glows=new java.util.WeakHashMap<JbNotificationRow,View[]>();
 private void ensureGlow(JbNotificationRow r){
  View[] g=glows.get(r);
  if(g==null){
   g=new View[]{glow(r,"jb_top_divider_glow",RelativeLayout.ALIGN_PARENT_TOP),glow(r,"jb_bottom_divider_glow",RelativeLayout.ALIGN_PARENT_BOTTOM)};
   glows.put(r,g);
  }
  topGlow=g[0]; bottomGlow=g[1]; curGlow=0;
  }

 private void setGlow(float g){
  if(topGlow==null) return;
  final boolean show=g>0;
  boolean anim=!glowAnimating && (g==0 || prevGlow==0);
  if(anim){
   glowAnimating=true;
   if(show){ topGlow.setVisibility(View.VISIBLE); bottomGlow.setVisibility(View.VISIBLE); }
   final View t=topGlow,b=bottomGlow;
   ObjectAnimator a1=ObjectAnimator.ofFloat(t,"alpha",t.getAlpha(),g);
   ObjectAnimator a2=ObjectAnimator.ofFloat(b,"alpha",b.getAlpha(),g);
   a1.setDuration(GLOW_DURATION); a2.setDuration(GLOW_DURATION);
   a1.addListener(new AnimatorListenerAdapter(){ public void onAnimationEnd(Animator an){
     glowAnimating=false;
     if(!show){ t.setVisibility(View.INVISIBLE); b.setVisibility(View.INVISIBLE); }
   }});
   a1.start(); a2.start();
  } else if(!glowAnimating){
   topGlow.setAlpha(g); bottomGlow.setAlpha(g);
   topGlow.setVisibility(show?View.VISIBLE:View.INVISIBLE);
   bottomGlow.setVisibility(show?View.VISIBLE:View.INVISIBLE);
  }
  prevGlow=g;
 }
}
