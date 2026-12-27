.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitor44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "BatteryStatus"
.end annotation

.field public final health:I

.field public final level:I

.field public final plugged:I

.field public final status:I

.method public constructor <init>(IIII)V
  .registers 5
  .prologue
  .line 272
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 273
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
  .line 274
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
  .line 275
    iput p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->plugged:I
  .line 276
    iput p4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->health:I
  .line 277
    return-void
.end method

.method public isBatteryLow()Z
  .registers 3
  .prologue
  .line 304
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    const/16 v1, 20
    if-ge v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isCharged()Z
  .registers 3
  .prologue
  .line 296
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    const/16 v1, 100
    if-lt v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method isPluggedIn()Z
  .registers 4
  .prologue
    const/4 v0, 1
  .line 284
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->plugged:I
    if-eq v1, v0, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->plugged:I
    const/4 v2, 2
    if-eq v1, v2, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->plugged:I
    const/4 v2, 4
    if-ne v1, v2, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method
