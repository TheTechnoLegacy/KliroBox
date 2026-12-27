import os
P='/tmp/p51/shim/com/techno/technoui/p51/'
def w(name,body,imports=''):
    path=P+name+'.java'
    os.makedirs(os.path.dirname(path),exist_ok=True)
    pkg='com.techno.technoui.p51'
    d=os.path.dirname(name)
    if d: pkg+='.'+d.replace('/','.')
    open(path,'w').write('package %s;\n%s\n%s\n'%(pkg,'''import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;
'''+imports,body))
I='import com.techno.technoui.p51.*;\nimport com.techno.technoui.p51.statusbar.*;\n'
w('MathUtils','''public final class MathUtils {
 public static float constrain(float a,float lo,float hi){return a<lo?lo:(a>hi?hi:a);}
 public static int constrain(int a,int lo,int hi){return a<lo?lo:(a>hi?hi:a);}
 public static float lerp(float a,float b,float t){return a+(b-a)*t;}
}''')
w('Pools','''public final class Pools {
 public static class SynchronizedPool<T> {
  private final Object[] pool; private int n;
  public SynchronizedPool(int max){pool=new Object[max];}
  @SuppressWarnings("unchecked") public synchronized T acquire(){ if(n==0) return null; T t=(T)pool[--n]; pool[n]=null; return t;}
  public synchronized boolean release(T t){ if(n>=pool.length) return false; pool[n++]=t; return true;}
 }
}''')
w('EventLogTags','''public final class EventLogTags { public static void writeSysuiLockscreenGesture(int a,int b,int c){} }''')
w('EventLogConstants','''public final class EventLogConstants {
 public static final int SYSUI_LOCKSCREEN_GESTURE_SWIPE_UP_UNLOCK=1,SYSUI_LOCKSCREEN_GESTURE_SWIPE_DIALER=2,SYSUI_LOCKSCREEN_GESTURE_SWIPE_CAMERA=3,SYSUI_LOCKSCREEN_GESTURE_TAP_UNLOCK_HINT=4;
}''')
w('doze/DozeLog','''public final class DozeLog { public static void traceFling(boolean a,boolean b,boolean c,boolean d){} }''')
w('BitmapHelper','''public final class BitmapHelper {
 public static Bitmap createCircularClip(Bitmap input,int width,int height){
  if(input==null) return null;
  Bitmap out=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);
  Canvas c=new Canvas(out); Paint p=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
  c.drawCircle(width/2f,height/2f,width/2f,p);
  p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
  c.drawBitmap(input,null,new RectF(0,0,width,height),p);
  return out;
 }
}''')
w('NotificationColorUtil','''public final class NotificationColorUtil {
 public static NotificationColorUtil getInstance(Context c){return new NotificationColorUtil();}
 public boolean isGrayscaleIcon(Drawable d){return true;}
}''')
w('ViewInvertHelper','''public class ViewInvertHelper {
 public ViewInvertHelper(View v,long fade){}
 public void fade(boolean invert,long delay){}
 public void update(boolean invert){}
}''')
w('statusbar/phone/ActivityStarter','''public interface ActivityStarter { void startActivity(Intent intent, boolean dismissShade); }''')
w('statusbar/NotificationData','''public class NotificationData {
 public static final class Entry {
  public String key; public android.service.notification.StatusBarNotification notification; public StatusBarIconView icon; public ExpandableNotificationRow row;
  public Entry(){}
  public Entry(android.service.notification.StatusBarNotification n,StatusBarIconView iv){notification=n;icon=iv;key=n.getKey();}
 }
}''')
w('statusbar/StatusBarIconView','''public class StatusBarIconView extends ImageView {
 private android.app.Notification notification;
 public StatusBarIconView(Context c,AttributeSet a){super(c,a);}
 public StatusBarIconView(Context c,String slot,android.app.Notification n){super(c);notification=n;setScaleType(ScaleType.CENTER);}
 public android.app.Notification getNotification(){return notification;}
}''')
w('statusbar/NotificationGuts','''public class NotificationGuts extends FrameLayout {
 public NotificationGuts(Context c,AttributeSet a){super(c,a);}
 public void setClipTopAmount(int i){} public void setActualHeight(int i){}
}''')
w('statusbar/NotificationViewWrapper','''public class NotificationViewWrapper {
 public static NotificationViewWrapper wrap(Context c,View v){return new NotificationViewWrapper();}
 public void setDark(boolean dark,boolean fade,long delay){}
 public void notifyContentUpdated(){}
}''')
w('statusbar/KeyguardAffordanceView','''public class KeyguardAffordanceView extends ImageView {
 public void setImageScale(float scale,boolean animate,long duration,android.view.animation.Interpolator in){ setScaleX(scale); setScaleY(scale); }
 public KeyguardAffordanceView(Context c,AttributeSet a){super(c,a);}
 public void setImageAlpha(float alpha,boolean animate,long duration,android.view.animation.Interpolator in,Runnable end){ setAlpha(alpha); if(end!=null) post(end); }
 public void setImageAlpha(float alpha,boolean animate){ setAlpha(alpha); }
}''')
w('statusbar/phone/KeyguardAffordanceHelper','''public class KeyguardAffordanceHelper {
 public static final float SWIPE_RESTING_ALPHA_AMOUNT=0.5f;
 public static final long HINT_PHASE1_DURATION=200;
 public interface Callback {
  void onAnimationToSideStarted(boolean rightPage,float translation,float vel);
  void onAnimationToSideEnded();
  float getPageWidth();
  void onSwipingStarted();
  KeyguardAffordanceView getLeftIcon();
  KeyguardAffordanceView getCenterIcon();
  KeyguardAffordanceView getRightIcon();
  View getLeftPreview();
  View getRightPreview();
  float getAffordanceFalsingFactor();
 }
 public KeyguardAffordanceHelper(Callback c,Context x){}
 public boolean onTouchEvent(MotionEvent e){return false;}
 public void onConfigurationChanged(){} public void onRtlPropertiesChanged(){}
 public void animateHideLeftRightIcon(){} public void reset(boolean animate){} public void startHintAnimation(boolean right,Runnable end){ if(end!=null) end.run(); }
}''',I)
w('statusbar/phone/SecureCameraLaunchManager','''public class SecureCameraLaunchManager {
 public SecureCameraLaunchManager(Context c,KeyguardBottomAreaView v){}
 public void create(){} public void destroy(){} public void onSwipingStarted(){} public void startSecureCameraLaunch(){}
}''')
w('statusbar/phone/KeyguardStatusBarView','''public class KeyguardStatusBarView extends RelativeLayout {
 public KeyguardStatusBarView(Context c,AttributeSet a){super(c,a);}
 public void setListening(boolean b){}
}''')
w('statusbar/phone/KeyguardBottomAreaView','''public class KeyguardBottomAreaView extends FrameLayout {
 public KeyguardBottomAreaView(Context c,AttributeSet a){super(c,a);}
 private KeyguardAffordanceView none(){return new KeyguardAffordanceView(getContext(),null);}
 private KeyguardAffordanceView lock,phone,camera;
 public KeyguardAffordanceView getLockIcon(){ if(lock==null) lock=none(); return lock;}
 public KeyguardAffordanceView getPhoneView(){ if(phone==null) phone=none(); return phone;}
 public KeyguardAffordanceView getCameraView(){ if(camera==null) camera=none(); return camera;}
 public View getCameraPreview(){return null;} public View getPhonePreview(){return null;} public View getIndicationView(){return this;}
 public void launchPhone(){} public void startFinishDozeAnimation(){}
}''',I)
w('keyguard/KeyguardStatusView','''public class KeyguardStatusView extends LinearLayout {
 public KeyguardStatusView(Context c,AttributeSet a){super(c,a);}
 public void refreshTime(){}
 public static String formatNextAlarm(Context c,android.app.AlarmManager.AlarmClockInfo info){ if(info==null) return ""; String skel=android.text.format.DateFormat.is24HourFormat(c)?"EHm":"Ehma"; return android.text.format.DateFormat.format(android.text.format.DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(),skel),info.getTriggerTime()).toString(); }
}''')
w('statusbar/policy/KeyguardUserSwitcher','''public class KeyguardUserSwitcher { public void hideIfNotSimple(boolean animate){} }''')
w('statusbar/phone/GestureRecorder','''public class GestureRecorder { public void tag(long time,String tag,String info){} public void tag(String t){} public void tag(String t,String i){} }''')
w('statusbar/phone/PhoneStatusBar','''public class PhoneStatusBar {
 public static final android.view.animation.Interpolator ALPHA_IN=new android.view.animation.PathInterpolator(0.4f,0f,1f,1f);
 public static final android.view.animation.Interpolator ALPHA_OUT=new android.view.animation.PathInterpolator(0f,0f,0.8f,1f);
 /** Set by the overlay that hosts the panel. */
 public View window; public float density=1; public int statusBarHeight; public boolean activeNotifications;
 public Runnable onDismissPopups;
 public void dismissPopups(){ if(onDismissPopups!=null) onDismissPopups.run(); }
 public int getBarState(){return 0;}
 public int getMaxKeyguardNotifications(){return 3;}
 public boolean isScreenOnComingFromTouch(){return false;}
 public long calculateGoingToFullShadeDelay(){return 0;}
 public void setQsExpanded(boolean b){}
 public long getKeyguardFadingAwayDelay(){return 0;}
 public long getKeyguardFadingAwayDuration(){return 0;}
 public float getDisplayDensity(){return density;}
 public void startLaunchTransitionTimeout(){}
 public void onHintFinished(){} public void onPhoneHintStarted(){} public void onCameraHintStarted(){} public void onUnlockHintStarted(){}
 public boolean hasActiveNotifications(){return activeNotifications;}
 public boolean isFalsingThresholdNeeded(){return false;}
 public void userActivity(){}
 public void goToKeyguard(){}
 public View getStatusBarWindow(){return window;}
 public int getStatusBarHeight(){return statusBarHeight;}
 public GestureRecorder getGestureRecorder(){return null;}
}''')
w('statusbar/phone/PanelBar','''public class PanelBar extends FrameLayout {
 public static final boolean DEBUG=false;
 public PhoneStatusBar mBar;
 public interface Listener { void expansion(float fraction,boolean expanded); void closed(); }
 public Listener listener;
 public PanelBar(Context c){super(c);}
 public void onExpandingFinished(){} public void onTrackingStarted(PanelView p){} public void onTrackingStopped(PanelView p,boolean expand){}
 public void startOpeningPanel(PanelView p){}
 public void onClosingFinished(){ if(listener!=null) listener.closed(); }
 public void panelExpansionChanged(PanelView p,float f,boolean expanded){ if(listener!=null) listener.expansion(f,expanded); }
}''')
w('statusbar/phone/PhoneStatusBarView','''public class PhoneStatusBarView extends PanelBar { public PhoneStatusBarView(Context c){super(c);} }''')
w('statusbar/phone/IconMerger','''public class IconMerger extends LinearLayout {
 private View more;
 public IconMerger(Context c,AttributeSet a){super(c,a);}
 public void setOverflowIndicator(View v){more=v;}
}''')
w('BatteryMeterView','''public class BatteryMeterView extends FrameLayout {
 public BatteryMeterView(Context c,AttributeSet a){super(c,a);}
 public void setBatteryController(BatteryController b){}
}''','import com.techno.technoui.p51.statusbar.policy.BatteryController;\n')
w('statusbar/phone/MultiUserSwitch','''public class MultiUserSwitch extends FrameLayout {
 public MultiUserSwitch(Context c,AttributeSet a){super(c,a);}
 public void setQsPanel(com.techno.technoui.p51.qs.QSPanel p){}
}''')
w('qs/QSFooter','''public class QSFooter {
 private final View view;
 public QSFooter(QSPanel panel,Context c){view=new View(c); view.setVisibility(View.GONE);}
 public View getView(){return view;} public boolean hasFooter(){return false;}
 public void onConfigurationChanged(){} public void refreshState(){} public void setHost(com.techno.technoui.p51.statusbar.phone.QSTileHost h){} public void setListening(boolean b){}
}''')
w('statusbar/phone/QSTileHost','''public class QSTileHost implements QSTile.Host {
 private final Context context; private final Looper looper; private final java.util.ArrayList<QSTile<?>> tiles=new java.util.ArrayList<QSTile<?>>();
 private Callback callback; private final ActivityStarter starter; public Runnable collapse;
 public QSTileHost(Context c,Looper l,ActivityStarter s){context=c;looper=l;starter=s;}
 public void add(QSTile<?> t){tiles.add(t);}
 public void changed(){ if(callback!=null) callback.onTilesChanged(); }
 public void startSettingsActivity(Intent i){ starter.startActivity(i,true); }
 public void warn(String m,Throwable t){ Log.w("p51qs",m,t); }
 public void collapsePanels(){ if(collapse!=null) collapse.run(); }
 public Looper getLooper(){return looper;}
 public Context getContext(){return context;}
 public java.util.Collection<QSTile<?>> getTiles(){return tiles;}
 public void setCallback(Callback c){callback=c;}
}''','import com.techno.technoui.p51.qs.QSTile;\n')
w('settings/BrightnessController','''public class BrightnessController implements ToggleSlider.Listener {
 public interface Delegate { void init(ImageView icon,ToggleSlider slider); void listen(boolean on); void changed(boolean tracking,boolean automatic,int value); }
 public static Delegate delegate;
 private final ToggleSlider slider;
 public BrightnessController(Context c,ImageView icon,ToggleSlider control){slider=control; control.setOnChangedListener(this); if(delegate!=null) delegate.init(icon,control);}
 public void onInit(ToggleSlider control){}
 public void registerCallbacks(){ if(delegate!=null) delegate.listen(true); }
 public void unregisterCallbacks(){ if(delegate!=null) delegate.listen(false); }
 public void onChanged(ToggleSlider v,boolean tracking,boolean automatic,int value){ if(delegate!=null) delegate.changed(tracking,automatic,value); }
}''')

w('statusbar/policy/BrightnessMirrorController','public class BrightnessMirrorController { public void showMirror(){} public void hideMirror(){} public void setLocation(View v){} public View getMirror(){return null;} }')

w('statusbar/policy/UserInfoController','''public final class UserInfoController {
 public interface OnUserInfoChangedListener { void onUserInfoChanged(String name,Drawable picture); }
 private final java.util.ArrayList<OnUserInfoChangedListener> l=new java.util.ArrayList<OnUserInfoChangedListener>();
 private String name; private Drawable picture;
 public UserInfoController(Context c){}
 public void addListener(OnUserInfoChangedListener x){ l.add(x); x.onUserInfoChanged(name,picture); }
 public void set(String n,Drawable p){ name=n; picture=p; for(OnUserInfoChangedListener x:l) x.onUserInfoChanged(n,p); }
 public void reloadUserInfo(){}
}''')

w('keyguard/AlphaOptimizedImageButton','public class AlphaOptimizedImageButton extends ImageButton { public AlphaOptimizedImageButton(Context c,AttributeSet a){super(c,a);} @Override public boolean hasOverlappingRendering(){return false;} }')

w('keyguard/AlphaOptimizedLinearLayout','public class AlphaOptimizedLinearLayout extends LinearLayout { public AlphaOptimizedLinearLayout(Context c,AttributeSet a){super(c,a);} @Override public boolean hasOverlappingRendering(){return false;} }')
