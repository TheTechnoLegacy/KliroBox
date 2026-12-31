.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;
.super Landroid/content/BroadcastReceiver;
.source "L51Signal.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;)V
  .registers 2
  .prologue
  .line 67
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Signal;->refresh()V
  .line 71
    return-void
.end method
