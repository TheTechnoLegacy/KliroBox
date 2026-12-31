package com.techno.technoui.p51.statusbar;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class KeyguardAffordanceView extends ImageView {
 public void setImageScale(float scale,boolean animate,long duration,android.view.animation.Interpolator in){ setScaleX(scale); setScaleY(scale); }
 public KeyguardAffordanceView(Context c,AttributeSet a){super(c,a);}
 public void setImageAlpha(float alpha,boolean animate,long duration,android.view.animation.Interpolator in,Runnable end){ setAlpha(alpha); if(end!=null) post(end); }
 public void setImageAlpha(float alpha,boolean animate){ setAlpha(alpha); }
}
