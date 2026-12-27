package com.techno.technoui.p51.statusbar.phone;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class PanelBar extends FrameLayout {
 public static final boolean DEBUG=false;
 public PhoneStatusBar mBar;
 public interface Listener { void expansion(float fraction,boolean expanded); void closed(); }
 public Listener listener;
 public PanelBar(Context c){super(c);}
 public void onExpandingFinished(){} public void onTrackingStarted(PanelView p){} public void onTrackingStopped(PanelView p,boolean expand){}
 public void startOpeningPanel(PanelView p){}
 public void onClosingFinished(){ if(listener!=null) listener.closed(); }
 public void panelExpansionChanged(PanelView p,float f,boolean expanded){ if(listener!=null) listener.expansion(f,expanded); }
}
