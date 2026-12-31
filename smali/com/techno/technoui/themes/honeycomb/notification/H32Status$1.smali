.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;
.super Landroid/content/BroadcastReceiver;
.source "H32Status.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Status;)V
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 59
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 60
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v3, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L7
  .line 61
    const-string v0, "level"
    invoke-virtual { p2, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 62
    const-string v3, "scale"
    const/16 v4, 100
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 63
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    if-lez v3, :L0
    mul-int/lit8 v0, v0, 100
    div-int/2addr v0, v3
  :L0
    iput v0, v4, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->batLevel:I
  .line 64
    const-string v0, "status"
    invoke-virtual { p2, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 65
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    const-string v0, "plugged"
    invoke-virtual { p2, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L5
    move v0, v1
  :L1
    iput-boolean v0, v4, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->plugged:Z
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    iget-boolean v4, v4, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->plugged:Z
    if-eqz v4, :L2
    const/4 v4, 5
    if-ne v3, v4, :L3
  :L2
    const/4 v4, 2
    if-ne v3, v4, :L6
  :L3
    iput-boolean v1, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->charging:Z
  :L4
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->pollNetwork()V
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->refresh()V
  .line 72
    return-void
  :L5
    move v0, v2
  .line 65
    goto :L1
  :L6
    move v1, v2
  .line 66
    goto :L3
  :L7
  .line 67
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status$1;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    const-string v1, "state"
    invoke-virtual { p2, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->airplane:Z
    goto :L4
.end method
