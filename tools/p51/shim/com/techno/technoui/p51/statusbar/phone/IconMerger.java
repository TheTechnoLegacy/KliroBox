package com.techno.technoui.p51.statusbar.phone;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public class IconMerger extends LinearLayout {
 private View more;
 public IconMerger(Context c,AttributeSet a){super(c,a);}
 public void setOverflowIndicator(View v){more=v;}
}
