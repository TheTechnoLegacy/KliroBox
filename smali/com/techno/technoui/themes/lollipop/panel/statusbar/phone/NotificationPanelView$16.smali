.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onEdgeClicked(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 2
  .prologue
  .line 1721
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 1724
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHintAnimationRunning:Z
  .line 1725
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onHintFinished()V
  .line 1726
    return-void
.end method
