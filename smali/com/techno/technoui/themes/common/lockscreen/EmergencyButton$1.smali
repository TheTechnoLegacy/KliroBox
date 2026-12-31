.class public Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "EmergencyButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;)V
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 4
  .prologue
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
  .line 51
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-static { v1, v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->access$000(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 52
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 4
  .prologue
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getPhoneState()I
    move-result v0
  .line 46
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
    invoke-static { v1, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->access$000(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 47
    return-void
.end method
