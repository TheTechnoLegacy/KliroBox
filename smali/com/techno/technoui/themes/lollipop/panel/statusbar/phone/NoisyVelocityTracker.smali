.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
.source "NoisyVelocityTracker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static DECAY:F = 0.75F

.field private final static sNoisyPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;",
      ">;"
    }
  .end annotation
.end field

.field private final MAX_EVENTS:I

.field private mEventBuf:Ljava/util/ArrayDeque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayDeque",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;",
      ">;"
    }
  .end annotation
.end field

.field private mVX:F

.field private mVY:F

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;-><init>(I)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->sNoisyPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .prologue
    const/16 v1, 8
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->MAX_EVENTS:I
  .line 38
    new-instance v0, Ljava/util/ArrayDeque;
    invoke-direct { v0, v1 }, Ljava/util/ArrayDeque;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
  .line 39
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
  .line 57
    return-void
.end method

.method public static obtain()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
  .registers 1
  .prologue
  .line 52
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->sNoisyPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
  .line 53
    if-eqz v0, :L1
  :L0
    return-object v0
  :L1
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;-><init>()V
    goto :L0
.end method

.method public addMovement(Landroid/view/MotionEvent;)V
  .registers 8
  .prologue
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
    invoke-virtual { v0 }, Ljava/util/ArrayDeque;->size()I
    move-result v0
    const/16 v1, 8
    if-ne v0, v1, :L0
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
    invoke-virtual { v0 }, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;
  :L0
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v4
    invoke-direct { v1, v2, v3, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;-><init>(FFJ)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
  .line 64
    return-void
.end method

.method public computeCurrentVelocity(I)V
  .registers 16
  .prologue
    const/4 v3, 0
  .line 70
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
  .line 71
    const/4 v5, 0
  .line 72
    const/4 v4, 0
  .line 74
    const/high16 v0, 0x41200000
  .line 75
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;
    move-result-object v6
    move v1, v0
    move v2, v3
  :L0
  .line 76
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
  .line 77
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;
  .line 78
    if-eqz v5, :L1
  .line 79
    iget-wide v8, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->t:J
    iget-wide v10, v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->t:J
    sub-long/2addr v8, v10
    long-to-float v7, v8
    int-to-float v8, p1
    div-float/2addr v7, v8
  .line 80
    iget v8, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->x:F
    iget v9, v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->x:F
    sub-float/2addr v8, v9
  .line 81
    iget v9, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->y:F
    iget v10, v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->y:F
    sub-float/2addr v9, v10
  .line 91
    iget-wide v10, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->t:J
    iget-wide v12, v5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->t:J
    cmp-long v10, v10, v12
    if-eqz v10, :L0
  .line 96
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    mul-float/2addr v8, v1
    div-float/2addr v8, v7
    add-float/2addr v5, v8
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
  .line 97
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    mul-float v8, v1, v9
    div-float v7, v8, v7
    add-float/2addr v5, v7
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
  .line 98
    add-float/2addr v2, v1
  .line 99
    const/high16 v5, 0x3f400000
    mul-float/2addr v1, v5
  :L1
  .line 102
    add-int/lit8 v4, v4, 1
    move-object v5, v0
  .line 103
    goto :L0
  :L2
  .line 104
    cmpl-float v0, v2, v3
    if-lez v0, :L4
  .line 105
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
  .line 106
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
  :L3
  .line 115
    return-void
  :L4
  .line 109
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    goto :L3
.end method

.method public getXVelocity()F
  .registers 2
  .prologue
  .line 118
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v0
    if-nez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    invoke-static { v0 }, Ljava/lang/Float;->isInfinite(F)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 119
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
  :L1
  .line 121
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    return v0
.end method

.method public getYVelocity()F
  .registers 2
  .prologue
  .line 125
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v0
    if-nez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVX:F
    invoke-static { v0 }, Ljava/lang/Float;->isInfinite(F)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 126
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
  :L1
  .line 128
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mVY:F
    return v0
.end method

.method public recycle()V
  .registers 2
  .prologue
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->mEventBuf:Ljava/util/ArrayDeque;
    invoke-virtual { v0 }, Ljava/util/ArrayDeque;->clear()V
  .line 133
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;->sNoisyPool:Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->release(Ljava/lang/Object;)Z
  .line 134
    return-void
.end method
