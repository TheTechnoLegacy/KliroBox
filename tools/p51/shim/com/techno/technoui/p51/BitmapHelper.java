package com.techno.technoui.p51;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public final class BitmapHelper {
 public static Bitmap createCircularClip(Bitmap input,int width,int height){
  if(input==null) return null;
  Bitmap out=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);
  Canvas c=new Canvas(out); Paint p=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
  c.drawCircle(width/2f,height/2f,width/2f,p);
  p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
  c.drawBitmap(input,null,new RectF(0,0,width,height),p);
  return out;
 }
}
