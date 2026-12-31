.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "KeyguardAffordanceView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .registers 2
  .prologue
  .line 371
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 374
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->access$802(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)F
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->invalidate()V
  .line 376
    return-void
.end method
