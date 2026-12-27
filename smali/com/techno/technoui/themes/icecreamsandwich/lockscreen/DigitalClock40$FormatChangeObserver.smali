.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;
.super Landroid/database/ContentObserver;
.source "DigitalClock40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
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
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;",
      ">;"
    }
  .end annotation
.end field

.field private mContext:Landroid/content/Context;

.method public constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
  .registers 3
  .prologue
  .line 129
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    invoke-direct { p0, v0 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
  .line 130
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;->mClock:Ljava/lang/ref/WeakReference;
  .line 131
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;->mContext:Landroid/content/Context;
  .line 132
    return-void
.end method

.method public onChange(Z)V
  .catch Ljava/lang/RuntimeException; { :L1 .. :L2 } :L3
  .registers 3
  .prologue
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;->mClock:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
  .line 136
    if-eqz v0, :L1
  .line 137
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
  .line 138
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->updateTime()V
  :L0
  .line 146
    return-void
  :L1
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$FormatChangeObserver;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  :L2
    goto :L0
  :L3
  .line 142
    move-exception v0
    goto :L0
.end method
