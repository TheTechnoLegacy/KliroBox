.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startHintAnimationPhase1(ZLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.field final synthetic val$onFinishedListener:Ljava/lang/Runnable;

.field final synthetic val$right:Z

.field final synthetic val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Ljava/lang/Runnable;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Z)V
  .registers 5
  .prologue
  .line 207
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$onFinishedListener:Ljava/lang/Runnable;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-boolean p4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$right:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 212
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->mCancelled:Z
  .line 213
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 217
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->mCancelled:Z
    if-eqz v0, :L1
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Landroid/animation/Animator;)Landroid/animation/Animator;
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$onFinishedListener:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 220
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->showArrow(Z)V
  :L0
  .line 224
    return-void
  :L1
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$right:Z
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;->val$onFinishedListener:Ljava/lang/Runnable;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;ZLjava/lang/Runnable;)V
    goto :L0
.end method
