.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.field final synthetic val$onAnimationFinished:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 841
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 846
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->mCancelled:Z
  .line 847
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 851
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->mCancelled:Z
    if-eqz v0, :L1
  .line 852
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$402(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 853
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 857
    return-void
  :L1
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$700(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
    goto :L0
.end method
