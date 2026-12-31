.class public Lcom/techno/technoui/themes/common/recents/RcStyle$1;
.super Landroid/content/BroadcastReceiver;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 75
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 78
    const-string v0, "recentapps"
    const-string v1, "reason"
    invoke-virtual { p2, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 79
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  :L0
  .line 81
    return-void
.end method
