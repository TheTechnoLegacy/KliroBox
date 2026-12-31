.class public final Lcom/techno/technoui/themes/lollipop/L51Heads$Root;
.super Landroid/widget/FrameLayout;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Heads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "Root"
.end annotation

.field private consuming:Z

.field private firstX:F

.field private firstY:F

.field private final slop:F

.field startTouch:J

.field private final swipe:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Heads;Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 500
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
  .line 501
    invoke-direct { p0, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 502
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    const/4 v1, 0
    invoke-direct { v0, v1, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;-><init>(ILcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->swipe:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
  .line 503
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->swipe:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setMaxSwipeProgress(F)V
  .line 504
    invoke-static { p2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->slop:F
  .line 505
    return-void
.end method

.method private edge(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 508
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L5
  :L0
  .line 533
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->consuming:Z
    return v0
  :L1
  .line 510
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->firstX:F
  .line 511
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->firstY:F
  .line 512
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->consuming:Z
    goto :L0
  :L2
  .line 515
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->firstY:F
    sub-float/2addr v0, v1
  .line 516
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->firstX:F
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
  .line 517
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 518
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->consuming:Z
    if-nez v3, :L0
    cmpg-float v1, v1, v2
    if-gez v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->slop:F
    cmpl-float v1, v2, v1
    if-lez v1, :L0
  .line 519
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$200(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .line 520
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  .line 521
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$300(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  :L3
  .line 523
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->consuming:Z
    goto :L0
  :L4
  .line 528
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->consuming:Z
    goto :L0
  .line 508
  :L5
  .packed-switch 0
    :L1
    :L4
    :L2
    :L4
  .end packed-switch
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 1
  .line 538
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->startTouch:J
    cmp-long v1, v2, v4
    if-gez v1, :L1
  :L0
  .line 541
    return v0
  :L1
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->edge(Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->swipe:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :L0
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :L0
    const/4 v0, 0
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 0
  .line 546
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->startTouch:J
    cmp-long v1, v2, v4
    if-gez v1, :L1
  :L0
  .line 550
    return v0
  :L1
  .line 549
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->this$0:Lcom/techno/technoui/themes/lollipop/L51Heads;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/L51Heads;->access$400(Lcom/techno/technoui/themes/lollipop/L51Heads;)V
  .line 550
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->edge(Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/L51Heads$Root;->swipe:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :L2
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    if-eqz v1, :L0
  :L2
    const/4 v0, 1
    goto :L0
.end method
