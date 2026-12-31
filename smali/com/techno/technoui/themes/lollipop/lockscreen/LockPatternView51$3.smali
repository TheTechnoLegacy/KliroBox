.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startLineEndAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field final synthetic val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
  .registers 3
  .prologue
  .line 591
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 594
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;->val$state:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineAnimator:Landroid/animation/ValueAnimator;
  .line 595
    return-void
.end method
