.class Lcom/techno/technoui/themes/eclair/statusbar/DateView$1;
.super Landroid/content/BroadcastReceiver;
.source "DateView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/DateView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/DateView;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/DateView;)V
  .registers 2
  .prologue
  .line 14
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/DateView$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/DateView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/DateView;->updateClock()V
  .line 18
    return-void
.end method
