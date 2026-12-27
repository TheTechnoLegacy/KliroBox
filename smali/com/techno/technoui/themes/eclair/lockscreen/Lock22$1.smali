.class public Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$1;
.super Landroid/content/BroadcastReceiver;
.source "Lock22.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;)V
  .registers 2
  .prologue
  .line 31
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock22;->refresh()V
  .line 34
    return-void
.end method
