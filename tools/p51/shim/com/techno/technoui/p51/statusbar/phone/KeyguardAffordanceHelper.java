package com.techno.technoui.p51.statusbar.phone;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;
import com.techno.technoui.p51.*;
import com.techno.technoui.p51.statusbar.*;

public class KeyguardAffordanceHelper {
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
}
