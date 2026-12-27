.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startSizeAnimation(FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field final synthetic val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 606
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 609
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iput v0, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->size:F
  .line 610
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  .line 611
    return-void
.end method
