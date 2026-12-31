.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startSizeAnimation(FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field final synthetic val$endRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 614
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;->val$endRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 617
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;->val$endRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 618
    return-void
.end method
