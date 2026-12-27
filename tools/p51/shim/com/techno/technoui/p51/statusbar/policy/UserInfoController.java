package com.techno.technoui.p51.statusbar.policy;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public final class UserInfoController {
 public interface OnUserInfoChangedListener { void onUserInfoChanged(String name,Drawable picture); }
 private final java.util.ArrayList<OnUserInfoChangedListener> l=new java.util.ArrayList<OnUserInfoChangedListener>();
 private String name; private Drawable picture;
 public UserInfoController(Context c){}
 public void addListener(OnUserInfoChangedListener x){ l.add(x); x.onUserInfoChanged(name,picture); }
 public void set(String n,Drawable p){ name=n; picture=p; for(OnUserInfoChangedListener x:l) x.onUserInfoChanged(n,p); }
 public void reloadUserInfo(){}
}
