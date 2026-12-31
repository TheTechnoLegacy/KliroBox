package com.techno.technoui.p51.statusbar.phone;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;
import com.techno.technoui.p51.qs.QSTile;

public class QSTileHost implements QSTile.Host {
 private final Context context; private final Looper looper; private final java.util.ArrayList<QSTile<?>> tiles=new java.util.ArrayList<QSTile<?>>();
 private Callback callback; private final ActivityStarter starter; public Runnable collapse;
 public QSTileHost(Context c,Looper l,ActivityStarter s){context=c;looper=l;starter=s;}
 public void add(QSTile<?> t){tiles.add(t);}
 public void changed(){ if(callback!=null) callback.onTilesChanged(); }
 public void startSettingsActivity(Intent i){ starter.startActivity(i,true); }
 public void warn(String m,Throwable t){ Log.w("p51qs",m,t); }
 public void collapsePanels(){ if(collapse!=null) collapse.run(); }
 public Looper getLooper(){return looper;}
 public Context getContext(){return context;}
 public java.util.Collection<QSTile<?>> getTiles(){return tiles;}
 public void setCallback(Callback c){callback=c;}
}
