.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startUnlockHintAnimationPhase2(ZLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.field final synthetic val$onFinishedListener:Ljava/lang/Runnable;

.field final synthetic val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Ljava/lang/Runnable;)V
  .registers 4
  .prologue
  .line 238
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->val$onFinishedListener:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Landroid/animation/Animator;)Landroid/animation/Animator;
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->showArrow(Z)V
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->val$onFinishedListener:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 244
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->showArrow(Z)V
  .line 249
    return-void
.end method
