.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;
.super Landroid/os/Handler;
.source "KeyguardUpdateMonitor.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;)V
  .registers 2
  .prologue
  .line 112
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 5
  .prologue
  .line 115
    iget v0, p1, Landroid/os/Message;->what:I
    packed-switch v0, :L14
  :L0
  .line 157
    return-void
  :L1
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;)V
    goto :L0
  :L2
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;)V
    goto :L0
  :L3
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;)V
    goto :L0
  :L4
  .line 126
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$SimArgs;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$300(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$SimArgs;)V
    goto :L0
  :L5
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget v1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleRingerModeChange(I)V
    goto :L0
  :L6
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handlePhoneStateChanged(Ljava/lang/String;)V
    goto :L0
  :L7
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;)V
    goto :L0
  :L8
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleDeviceProvisioned()V
    goto :L0
  :L9
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleDevicePolicyManagerStateChanged()V
    goto :L0
  :L10
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget v1, p1, Landroid/os/Message;->arg1:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleUserSwitched(ILjava/lang/Object;)V
    goto :L0
  :L11
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget v1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleUserRemoved(I)V
    goto :L0
  :L12
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget v1, p1, Landroid/os/Message;->arg1:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;I)V
    goto :L0
  :L13
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->handleBootCompleted()V
    goto :L0
  .line 115
  :L14
  .packed-switch 301
    :L1
    :L2
    :L3
    :L4
    :L5
    :L6
    :L7
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method
