.class Lcom/techno/technoui/l51/L51Qs$1;
.super Landroid/content/BroadcastReceiver;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Qs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Qs;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs;)V
  .registers 2
  .prologue
  .line 191
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$1;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$1;->this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Qs;->refresh()V
  .line 195
    return-void
.end method
