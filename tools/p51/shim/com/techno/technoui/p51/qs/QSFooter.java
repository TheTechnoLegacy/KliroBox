package com.techno.technoui.p51.qs;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class QSFooter {
 private final View view;
 public QSFooter(QSPanel panel,Context c){view=new View(c); view.setVisibility(View.GONE);}
 public View getView(){return view;} public boolean hasFooter(){return false;}
 public void onConfigurationChanged(){} public void refreshState(){} public void setHost(com.techno.technoui.p51.statusbar.phone.QSTileHost h){} public void setListening(boolean b){}
}
