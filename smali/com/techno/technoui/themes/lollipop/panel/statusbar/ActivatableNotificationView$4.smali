.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->fadeDimmedBackground()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 2
  .prologue
  .line 462
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
    const/4 v1, 4
  .line 465
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Z
    move-result v0
    if-eqz v0, :L1
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  :L0
  .line 470
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$302(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .line 471
    return-void
  :L1
  .line 468
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
    goto :L0
.end method
