.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;
.super Landroid/database/ContentObserver;
.source "DigitalClock23.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FormatChangeObserver"
.end annotation

.field private mClock:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;",
      ">;"
    }
  .end annotation
.end field

.field private mContext:Landroid/content/Context;

.method public constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
  .registers 3
  .prologue
  .line 123
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    invoke-direct { p0, v0 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
  .line 124
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;->mClock:Ljava/lang/ref/WeakReference;
  .line 125
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;->mContext:Landroid/content/Context;
  .line 126
    return-void
.end method

.method public onChange(Z)V
  .catch Ljava/lang/RuntimeException; { :L1 .. :L2 } :L3
  .registers 3
  .prologue
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;->mClock:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;
  .line 130
    if-eqz v0, :L1
  .line 131
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->access$300(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
  .line 132
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23;)V
  :L0
  .line 140
    return-void
  :L1
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/DigitalClock23$FormatChangeObserver;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L2
    goto :L0
  :L3
  .line 136
    move-exception v0
    goto :L0
.end method
