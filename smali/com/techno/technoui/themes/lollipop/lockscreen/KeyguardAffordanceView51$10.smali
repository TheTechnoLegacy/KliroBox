.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "KeyguardAffordanceView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field final synthetic val$background:Landroid/graphics/drawable/Drawable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 421
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;->val$background:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 424
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 425
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;->val$background:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;->val$background:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
  .line 426
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(I)V
  .line 427
    return-void
.end method
