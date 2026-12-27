.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 2
  .prologue
  .line 898
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 901
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)Z
  .line 902
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setVisibility(I)V
  .line 903
    return-void
.end method
