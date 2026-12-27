.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
.source "PlatformVelocityTracker.java"

.field private final static sPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;",
      ">;"
    }
  .end annotation
.end field

.field private mTracker:Landroid/view/VelocityTracker;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 29
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;-><init>(I)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->sPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static obtain()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;
  .registers 2
  .prologue
  .line 35
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->sPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;
  .line 36
    if-nez v0, :L0
  .line 37
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;-><init>()V
  :L0
  .line 39
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->setTracker(Landroid/view/VelocityTracker;)V
  .line 40
    return-object v0
.end method

.method public addMovement(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 50
    return-void
.end method

.method public computeCurrentVelocity(I)V
  .registers 3
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 55
    return-void
.end method

.method public getXVelocity()F
  .registers 2
  .prologue
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
    return v0
.end method

.method public getYVelocity()F
  .registers 2
  .prologue
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    return v0
.end method

.method public recycle()V
  .registers 2
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 70
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->sPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->release(Ljava/lang/Object;)Z
  .line 71
    return-void
.end method

.method public setTracker(Landroid/view/VelocityTracker;)V
  .registers 2
  .prologue
  .line 44
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PlatformVelocityTracker;->mTracker:Landroid/view/VelocityTracker;
  .line 45
    return-void
.end method
