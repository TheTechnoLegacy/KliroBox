.class public Lcom/techno/technoui/themes/common/quicksettings/QsUser$2;
.super Landroid/content/BroadcastReceiver;
.source "QsUser.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsUser;->register(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$app:Landroid/content/Context;

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 60
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$2;->val$app:Landroid/content/Context;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsUser$2;->val$app:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsUser;->reload(Landroid/content/Context;)V
  .line 64
    return-void
.end method
