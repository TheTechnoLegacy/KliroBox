.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock$1;
.super Landroid/content/BroadcastReceiver;
.source "Jt41R.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;)V
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 43
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock$1;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R$Clock;->update()V
  .line 44
    return-void
.end method
