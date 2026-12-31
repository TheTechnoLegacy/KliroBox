.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
.super Ljava/lang/Object;
.source "NotificationViewWrapper.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static wrap(Landroid/content/Context;Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
  .registers 3
  .prologue
  .line 11
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationViewWrapper;-><init>()V
    return-object v0
.end method

.method public notifyContentUpdated()V
  .registers 1
  .prologue
  .line 13
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 5
  .prologue
  .line 12
    return-void
.end method
