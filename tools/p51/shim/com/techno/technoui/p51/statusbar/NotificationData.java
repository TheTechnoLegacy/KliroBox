package com.techno.technoui.p51.statusbar;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class NotificationData {
 public static final class Entry {
  public String key; public android.service.notification.StatusBarNotification notification; public StatusBarIconView icon; public ExpandableNotificationRow row;
  public Entry(){}
  public Entry(android.service.notification.StatusBarNotification n,StatusBarIconView iv){notification=n;icon=iv;key=n.getKey();}
 }
}
