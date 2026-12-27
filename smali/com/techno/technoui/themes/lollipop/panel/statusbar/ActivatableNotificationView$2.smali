.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startActivateAnimation(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 2
  .prologue
  .line 290
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Z
    move-result v0
    if-eqz v0, :L0
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationBackgroundView;->setVisibility(I)V
  :L0
  .line 296
    return-void
.end method
