.class public Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
.source "Lock41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .registers 2
  .prologue
  .line 230
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClockVisibilityChanged()V
  .registers 1
  .prologue
  .line 242
    return-void
.end method

.method public onDevicePolicyManagerStateChanged()V
  .registers 2
  .prologue
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .line 246
    return-void
.end method

.method public onDeviceProvisioned()V
  .registers 1
  .prologue
  .line 243
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 2
  .prologue
  .line 241
    return-void
.end method

.method public onRefreshBatteryInfo(ZZI)V
  .registers 4
  .prologue
  .line 231
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 233
    return-void
.end method

.method public onRingerModeChanged(I)V
  .registers 4
  .prologue
  .line 235
    const/4 v0, 2
    if-eq v0, p1, :L2
    const/4 v0, 1
  :L0
  .line 236
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$100(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
    move-result v1
    if-eq v0, v1, :L1
  .line 237
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$102(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Z)Z
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$900(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;->updateResources()V
  :L1
  .line 240
    return-void
  :L2
  .line 235
    const/4 v0, 0
    goto :L0
.end method

.method public onTimeChanged()V
  .registers 1
  .prologue
  .line 232
    return-void
.end method
