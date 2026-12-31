.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitor40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "BatteryStatus"
.end annotation

.field public final health:I

.field public final level:I

.field public final plugged:I

.field public final status:I

.method public constructor <init>(IIII)V
  .registers 5
  .prologue
  .line 169
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 170
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->status:I
  .line 171
    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
  .line 172
    iput p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->plugged:I
  .line 173
    iput p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->health:I
  .line 174
    return-void
.end method
