.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$1;
.super Landroid/content/BroadcastReceiver;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 55
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 58
    const-string v0, "reason"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 59
    const-string v1, "recentapps"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 60
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide()V
  :L0
  .line 62
    return-void
.end method
