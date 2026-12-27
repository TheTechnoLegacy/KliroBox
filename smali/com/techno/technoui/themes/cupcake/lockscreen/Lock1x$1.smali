.class public Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$1;
.super Landroid/content/BroadcastReceiver;
.source "Lock1x.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;

.method constructor <init>(Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;)V
  .registers 2
  .prologue
  .line 33
    iput-object p1, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$1;->this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x$1;->this$0:Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/cupcake/lockscreen/Lock1x;->refresh()V
  .line 36
    return-void
.end method
