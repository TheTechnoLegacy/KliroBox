.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->fadeInFromDark(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.field final synthetic val$background:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Landroid/view/View;)V
  .registers 3
  .prologue
  .line 420
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;->val$background:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 4
  .prologue
    const/high16 v1, 0x3f800000
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;->val$background:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;->val$background:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$3;->val$background:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 427
    return-void
.end method
