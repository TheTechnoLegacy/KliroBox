.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "KeyguardMessageArea.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
  .registers 2
  .prologue
  .line 132
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onRefreshBatteryInfo(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;)V
  .registers 7
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 135
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->isPluggedIn()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->isBatteryLow()Z
    move-result v0
    if-eqz v0, :L4
  :L0
    move v0, v2
  :L1
    iput-boolean v0, v3, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBatteryInfo:Z
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iget v3, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->status:I
    const/4 v4, 2
    if-eq v3, v4, :L2
    iget v3, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->status:I
    const/4 v4, 5
    if-ne v3, v4, :L3
  :L2
    move v1, v2
  :L3
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mCharging:Z
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    iget v1, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->level:I
    iput v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryLevel:I
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->isCharged()Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryCharged:Z
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor$BatteryStatus;->isBatteryLow()Z
    move-result v1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryIsLow:Z
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
  .line 142
    return-void
  :L4
    move v0, v1
  .line 135
    goto :L1
.end method
