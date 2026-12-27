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

public class KeyguardBottomAreaView extends FrameLayout {
 public KeyguardBottomAreaView(Context c,AttributeSet a){super(c,a);}
 private KeyguardAffordanceView none(){return new KeyguardAffordanceView(getContext(),null);}
 private KeyguardAffordanceView lock,phone,camera;
 public KeyguardAffordanceView getLockIcon(){ if(lock==null) lock=none(); return lock;}
 public KeyguardAffordanceView getPhoneView(){ if(phone==null) phone=none(); return phone;}
 public KeyguardAffordanceView getCameraView(){ if(camera==null) camera=none(); return camera;}
 public View getCameraPreview(){return null;} public View getPhonePreview(){return null;} public View getIndicationView(){return this;}
 public void launchPhone(){} public void startFinishDozeAnimation(){}
}
