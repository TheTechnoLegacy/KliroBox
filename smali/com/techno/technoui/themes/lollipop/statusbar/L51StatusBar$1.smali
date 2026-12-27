.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$1;
.super Landroid/content/BroadcastReceiver;
.source "L51StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;)V
  .registers 2
  .prologue
  .line 140
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51StatusBar;->updateClock()V
  .line 144
    return-void
.end method
