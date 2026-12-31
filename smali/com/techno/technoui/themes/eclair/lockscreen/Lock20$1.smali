.class public Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$1;
.super Landroid/content/BroadcastReceiver;
.source "Lock20.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;)V
  .registers 2
  .prologue
  .line 30
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20$1;->this$0:Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Lock20;->refresh()V
  .line 33
    return-void
.end method
