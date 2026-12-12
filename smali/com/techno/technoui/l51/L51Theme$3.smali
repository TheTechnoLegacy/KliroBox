.class Lcom/techno/technoui/l51/L51Theme$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Theme;

.method constructor <init>(Lcom/techno/technoui/l51/L51Theme;)V
  .registers 2
  .prologue
  .line 61
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v10, 4
    const/4 v9, 0
    const/4 v8, 1
  .line 64
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v1
    iput-object v1, v0, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
  :L0
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p2 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 69
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L14
  :L1
  .line 124
    return v8
  :L2
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/l51/L51Theme;->fsDownY:F
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v2
    iput-wide v2, v0, Lcom/techno/technoui/l51/L51Theme;->fsDownT:J
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/l51/L51Theme;->dx:F
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, v0, Lcom/techno/technoui/l51/L51Theme;->dy:F
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v8, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
    goto :L1
  :L3
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
    if-nez v0, :L5
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget v1, v1, Lcom/techno/technoui/l51/L51Theme;->dy:F
    sub-float/2addr v0, v1
    int-to-float v1, v2
    cmpl-float v0, v0, v1
    if-lez v0, :L5
    invoke-static { }, Lcom/techno/technoui/g23/TapOpen;->tapMode()Z
    move-result v0
    if-nez v0, :L5
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v8, v0, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Theme;->useOwnShade()Z
    move-result v0
    if-nez v0, :L4
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
    goto :L1
  :L4
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->dragStart()V
  :L5
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
    if-eqz v0, :L1
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Shade;->dragTo(F)V
    goto :L1
  :L6
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v1
  .line 96
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v4
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-wide v6, v0, Lcom/techno/technoui/l51/L51Theme;->fsDownT:J
    sub-long/2addr v4, v6
  .line 97
    const-wide/16 v6, 0
    cmp-long v0, v4, v6
    if-lez v0, :L13
  .line 99
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget v3, v3, Lcom/techno/technoui/l51/L51Theme;->fsDownY:F
    sub-float/2addr v0, v3
    const/high16 v3, 0x447a0000
    mul-float/2addr v0, v3
    long-to-float v3, v4
    div-float/2addr v0, v3
  .line 100
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    const/high16 v4, 0x44340000
    cmpl-float v3, v3, v4
    if-ltz v3, :L13
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    const/high16 v5, 0x3f000000
    mul-float/2addr v4, v5
    cmpg-float v3, v3, v4
    if-gez v3, :L13
  :L7
  .line 104
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->recycle()V
  .line 105
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    const/4 v3, 0
    iput-object v3, v1, Lcom/techno/technoui/l51/L51Theme;->vt:Landroid/view/VelocityTracker;
  .line 106
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v1, v1, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
    if-eqz v1, :L9
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v1, v1, Lcom/techno/technoui/l51/L51Theme;->down:Z
    if-eqz v1, :L9
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v1, :L9
  .line 107
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/l51/L51Shade;->dragEnd(F)V
  :L8
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iput-boolean v9, v0, Lcom/techno/technoui/l51/L51Theme;->dragging:Z
    goto/16 :L1
  :L9
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Theme;->down:Z
    if-eqz v0, :L8
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-ne v0, v8, :L8
  .line 109
    invoke-static { }, Lcom/techno/technoui/g23/TapOpen;->tapMode()Z
    move-result v0
    if-eqz v0, :L10
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget v1, v1, Lcom/techno/technoui/l51/L51Theme;->dx:F
    sub-float/2addr v0, v1
    float-to-double v0, v0
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget v4, v4, Lcom/techno/technoui/l51/L51Theme;->dy:F
    sub-float/2addr v3, v4
    float-to-double v4, v3
    invoke-static { v0, v1, v4, v5 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v0
    mul-int/lit8 v2, v2, 2
    int-to-double v2, v2
    cmpg-double v0, v0, v2
    if-gtz v0, :L8
  :L10
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Theme;->useOwnShade()Z
    move-result v0
    if-eqz v0, :L12
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->isOpen()Z
    move-result v0
    if-eqz v0, :L11
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
    goto :L8
  :L11
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->expand()V
    goto :L8
  :L12
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Theme$3;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Theme;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0, v10 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
    goto :L8
  :L13
    move v0, v1
    goto/16 :L7
  .line 69
  :L14
  .packed-switch 0
    :L2
    :L6
    :L3
    :L6
  .end packed-switch
.end method
