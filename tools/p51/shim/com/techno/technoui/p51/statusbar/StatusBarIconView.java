package com.techno.technoui.p51.statusbar;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class StatusBarIconView extends ImageView {
 private android.app.Notification notification;
 public StatusBarIconView(Context c,AttributeSet a){super(c,a);}
 public StatusBarIconView(Context c,String slot,android.app.Notification n){super(c);notification=n;setScaleType(ScaleType.CENTER);}
 public android.app.Notification getNotification(){return notification;}
}
