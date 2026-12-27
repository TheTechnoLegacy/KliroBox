.class public Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$1;
.super Landroid/content/BroadcastReceiver;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;)V
  .registers 2
  .prologue
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 48
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 49
    return-void
.end method
