.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DigitalClock40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TimeChangedReceiver"
.end annotation

.field private mClock:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;",
      ">;"
    }
  .end annotation
.end field

.field private mContext:Landroid/content/Context;

.method public constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
  .registers 3
  .prologue
  .line 66
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
  .line 67
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;->mClock:Ljava/lang/ref/WeakReference;
  .line 68
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;->mContext:Landroid/content/Context;
  .line 69
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .catch Ljava/lang/RuntimeException; { :L1 .. :L2 } :L3
  .registers 7
  .prologue
  .line 74
  .line 75
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;->mClock:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
  .line 77
    if-eqz v0, :L1
  .line 78
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)Landroid/os/Handler;
    move-result-object v2
    new-instance v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;
    invoke-direct { v3, p0, v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;ZLcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
    invoke-virtual { v2, v3 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 93
    return-void
  :L1
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;->mContext:Landroid/content/Context;
    invoke-virtual { v0, p0 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L2
    goto :L0
  :L3
  .line 89
    move-exception v0
    goto :L0
.end method
