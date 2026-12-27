package com.techno.technoui.p51.settings;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class BrightnessController implements ToggleSlider.Listener {
 public interface Delegate { void init(ImageView icon,ToggleSlider slider); void listen(boolean on); void changed(boolean tracking,boolean automatic,int value); }
 public static Delegate delegate;
 private final ToggleSlider slider;
 public BrightnessController(Context c,ImageView icon,ToggleSlider control){slider=control; control.setOnChangedListener(this); if(delegate!=null) delegate.init(icon,control);}
 public void onInit(ToggleSlider control){}
 public void registerCallbacks(){ if(delegate!=null) delegate.listen(true); }
 public void unregisterCallbacks(){ if(delegate!=null) delegate.listen(false); }
 public void onChanged(ToggleSlider v,boolean tracking,boolean automatic,int value){ if(delegate!=null) delegate.changed(tracking,automatic,value); }
}
