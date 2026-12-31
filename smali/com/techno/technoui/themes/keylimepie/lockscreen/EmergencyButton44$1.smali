.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
.source "EmergencyButton44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;)V
  .registers 2
  .prologue
  .line 42
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;-><init>()V
    return-void
.end method

.method onPhoneStateChanged(I)V
  .registers 4
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
  .line 52
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-static { v1, v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 53
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 4
  .prologue
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getPhoneState()I
    move-result v0
  .line 47
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
    invoke-static { v1, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 48
    return-void
.end method
