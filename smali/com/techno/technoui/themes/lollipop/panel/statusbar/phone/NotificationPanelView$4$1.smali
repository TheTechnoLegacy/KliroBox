.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;->onPreDraw()Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;)V
  .registers 2
  .prologue
  .line 411
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, -1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;I)I
  .line 416
    return-void
.end method
