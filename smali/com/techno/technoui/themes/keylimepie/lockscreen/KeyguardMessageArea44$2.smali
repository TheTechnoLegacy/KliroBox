.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
  .registers 2
  .prologue
  .line 151
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;-><init>()V
    return-void
.end method

.method public onRefreshBatteryInfo(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
  .registers 7
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 154
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isPluggedIn()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isBatteryLow()Z
    move-result v0
    if-eqz v0, :L4
  :L0
    move v0, v2
  :L1
    iput-boolean v0, v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBatteryInfo:Z
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iget v3, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
    const/4 v4, 2
    if-eq v3, v4, :L2
    iget v3, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
    const/4 v4, 5
    if-ne v3, v4, :L3
  :L2
    move v1, v2
  :L3
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mCharging:Z
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    iget v1, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    iput v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryLevel:I
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isCharged()Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryCharged:Z
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isBatteryLow()Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryIsLow:Z
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
  .line 161
    return-void
  :L4
    move v0, v1
  .line 154
    goto :L1
.end method

.method public onScreenTurnedOff(I)V
  .registers 4
  .prologue
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setSelected(Z)V
  .line 164
    return-void
.end method

.method public onScreenTurnedOn()V
  .registers 3
  .prologue
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setSelected(Z)V
  .line 167
    return-void
.end method
