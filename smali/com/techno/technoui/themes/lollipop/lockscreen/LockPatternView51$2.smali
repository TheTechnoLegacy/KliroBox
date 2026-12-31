.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startLineEndAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field final synthetic val$startX:F

.field final synthetic val$startY:F

.field final synthetic val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;

.field final synthetic val$targetX:F

.field final synthetic val$targetY:F

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 582
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$startX:F
    iput p4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$targetX:F
    iput p5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$startY:F
    iput p6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$targetY:F
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 7
  .prologue
    const/high16 v4, 0x3f800000
  .line 585
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
  .line 586
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    sub-float v2, v4, v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$startX:F
    mul-float/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$targetX:F
    mul-float/2addr v3, v0
    add-float/2addr v2, v3
    iput v2, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndX:F
  .line 587
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    sub-float v2, v4, v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$startY:F
    mul-float/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->val$targetY:F
    mul-float/2addr v0, v3
    add-float/2addr v0, v2
    iput v0, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndY:F
  .line 588
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  .line 589
    return-void
.end method
