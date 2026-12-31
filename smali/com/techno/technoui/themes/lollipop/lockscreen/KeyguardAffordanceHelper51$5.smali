.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getAnimatorToRadius(ZI)Landroid/animation/ValueAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.field final synthetic val$right:Z

.field final synthetic val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 261
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-boolean p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->val$right:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 6
  .prologue
  .line 264
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v1
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadiusWithoutAnimation(F)V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$400(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;F)F
    move-result v0
  .line 267
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->val$right:Z
    if-eqz v3, :L0
    neg-float v0, v0
  :L0
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$502(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;F)F
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;->val$targetView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-static { v0, v2, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$600(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)V
  .line 269
    return-void
.end method
