package com.techno.technoui.p51.keyguard;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class KeyguardStatusView extends LinearLayout {
 public KeyguardStatusView(Context c,AttributeSet a){super(c,a);}
 public void refreshTime(){}
 public static String formatNextAlarm(Context c,android.app.AlarmManager.AlarmClockInfo info){ if(info==null) return ""; String skel=android.text.format.DateFormat.is24HourFormat(c)?"EHm":"Ehma"; return android.text.format.DateFormat.format(android.text.format.DateFormat.getBestDateTimePattern(java.util.Locale.getDefault(),skel),info.getTriggerTime()).toString(); }
}
