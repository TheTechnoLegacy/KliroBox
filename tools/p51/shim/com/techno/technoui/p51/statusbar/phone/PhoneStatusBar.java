package com.techno.technoui.p51.statusbar.phone;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class PhoneStatusBar {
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
}
