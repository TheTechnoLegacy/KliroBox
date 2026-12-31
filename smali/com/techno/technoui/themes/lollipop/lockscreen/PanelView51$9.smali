.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimationPhase2(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.field final synthetic val$onAnimationFinished:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 885
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 888
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$402(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 889
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 890
    return-void
.end method
