.class final Lcom/techno/technoui/l51/L51Heads$Root;
.super Landroid/widget/FrameLayout;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Heads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "Root"
.end annotation

.field consuming:Z

.field firstX:F

.field firstY:F

.field holder:Landroid/view/View;

.field startTouch:J

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Heads;

.method constructor <init>(Lcom/techno/technoui/l51/L51Heads;Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 335
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads$Root;->this$0:Lcom/techno/technoui/l51/L51Heads;
  .line 336
    invoke-direct { p0, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 337
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->this$0:Lcom/techno/technoui/l51/L51Heads;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Heads;->resetDecay()V
  .line 342
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v0, 1
    const/4 v6, 0
  .line 347
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/l51/L51Heads$Root;->startTouch:J
    cmp-long v1, v2, v4
    if-gez v1, :L1
  :L0
  .line 377
    return v0
  :L1
  .line 351
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Heads$Root;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    int-to-float v1, v1
  .line 352
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    packed-switch v2, :L7
  :L2
  .line 377
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    goto :L0
  :L3
  .line 354
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->firstX:F
  .line 355
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->firstY:F
  .line 356
    iput-boolean v6, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    goto :L2
  :L4
  .line 359
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/l51/L51Heads$Root;->firstY:F
    sub-float/2addr v2, v3
  .line 360
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/l51/L51Heads$Root;->firstX:F
    sub-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
  .line 361
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
  .line 362
    iget-boolean v5, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    if-nez v5, :L2
    cmpg-float v3, v3, v4
    if-gez v3, :L2
    cmpl-float v1, v4, v1
    if-lez v1, :L2
  .line 363
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads$Root;->this$0:Lcom/techno/technoui/l51/L51Heads;
    invoke-virtual { v1 }, Lcom/techno/technoui/l51/L51Heads;->snooze()V
  .line 364
    const/4 v1, 0
    cmpl-float v1, v2, v1
    if-lez v1, :L5
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads$Root;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Heads;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v1, :L5
  .line 365
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Heads$Root;->this$0:Lcom/techno/technoui/l51/L51Heads;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Heads;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v1 }, Lcom/techno/technoui/l51/L51Shade;->expand()V
  :L5
  .line 367
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    goto :L2
  :L6
  .line 372
    iput-boolean v6, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    goto :L2
  .line 352
  :L7
  .packed-switch 0
    :L3
    :L6
    :L4
    :L6
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
  .line 382
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/l51/L51Heads$Root;->startTouch:J
    cmp-long v0, v0, v2
    if-gez v0, :L1
  .line 383
    const/4 v0, 0
  :L0
  .line 385
    return v0
  :L1
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Heads$Root;->consuming:Z
    goto :L0
.end method
