.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startAppearAnimation(ZFJJLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 2
  .prologue
  .line 573
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 576
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;F)F
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .line 579
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->invalidate()V
  .line 580
    return-void
.end method
