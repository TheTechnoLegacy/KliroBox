.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;
.super Ljava/lang/Object;
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
.source "KkPinch.java"

.field final det:Landroid/view/ScaleGestureDetector;

.field final row:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;

.field start:F

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;)V
  .registers 4
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
  .line 15
    new-instance v0, Landroid/view/ScaleGestureDetector;
    invoke-direct { v0, p1, p0 }, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->det:Landroid/view/ScaleGestureDetector;
  .line 16
    return-void
.end method

.method public feed(Landroid/view/MotionEvent;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->det:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0, p1 }, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L1
  .line 23
    return-void
  :L2
  .line 21
    move-exception v0
    goto :L1
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
  .registers 3
  .prologue
  .line 27
    const/4 v0, 0
    return v0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
  .registers 3
  .prologue
  .line 32
    invoke-virtual { p1 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->start:F
  .line 33
    const/4 v0, 1
    return v0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 38
    invoke-virtual { p1 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v0
  .line 39
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->start:F
    cmpl-float v1, v1, v3
    if-lez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->start:F
    const/high16 v2, 0x3fa00000
    mul-float/2addr v1, v2
    cmpl-float v1, v0, v1
    if-lez v1, :L1
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;->userExpand(Z)V
  :L0
  .line 44
    return-void
  :L1
  .line 41
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->start:F
    cmpl-float v1, v1, v3
    if-lez v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->start:F
    const v2, 1061997773
    mul-float/2addr v1, v2
    cmpg-float v0, v0, v1
    if-gez v0, :L0
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkPinch;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;->userExpand(Z)V
    goto :L0
.end method
