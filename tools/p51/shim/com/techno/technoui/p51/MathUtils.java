package com.techno.technoui.p51;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public final class MathUtils {
 public static float constrain(float a,float lo,float hi){return a<lo?lo:(a>hi?hi:a);}
 public static int constrain(int a,int lo,int hi){return a<lo?lo:(a>hi?hi:a);}
 public static float lerp(float a,float b,float t){return a+(b-a)*t;}
}
