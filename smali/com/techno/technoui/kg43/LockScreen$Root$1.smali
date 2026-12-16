.class Lcom/techno/technoui/kg43/LockScreen$Root$1;
.super Landroid/content/BroadcastReceiver;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/kg43/LockScreen$Root;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/LockScreen$Root;

.method constructor <init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
  .registers 2
  .prologue
  .line 210
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$1;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$1;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen$Root;->refresh()V
  .line 214
    return-void
.end method
