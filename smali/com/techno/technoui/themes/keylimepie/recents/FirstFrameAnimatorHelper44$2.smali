.class public Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "FirstFrameAnimatorHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->onAnimationUpdate(Landroid/animation/ValueAnimator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;

.field final synthetic val$animation:Landroid/animation/ValueAnimator;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;Landroid/animation/ValueAnimator;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 100
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;->val$animation:Landroid/animation/ValueAnimator;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;->val$animation:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 103
    return-void
.end method
