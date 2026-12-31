package com.techno.technoui.p51;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.util.*;
import android.view.*;
import android.widget.*;
import android.os.*;

public final class Pools {
 public static class SynchronizedPool<T> {
  private final Object[] pool; private int n;
  public SynchronizedPool(int max){pool=new Object[max];}
  @SuppressWarnings("unchecked") public synchronized T acquire(){ if(n==0) return null; T t=(T)pool[--n]; pool[n]=null; return t;}
  public synchronized boolean release(T t){ if(n>=pool.length) return false; pool[n++]=t; return true;}
 }
}
