.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 2
  .prologue
  .line 180
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->makeInactive(Z)V
  .line 184
    return-void
.end method
