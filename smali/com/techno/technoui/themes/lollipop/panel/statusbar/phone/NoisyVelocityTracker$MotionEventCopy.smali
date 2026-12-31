.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;
.super Ljava/lang/Object;
.source "NoisyVelocityTracker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "MotionEventCopy"
.end annotation

.field t:J

.field x:F

.field y:F

.method public constructor <init>(FFJ)V
  .registers 6
  .prologue
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->x:F
  .line 44
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->y:F
  .line 45
    iput-wide p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NoisyVelocityTracker$MotionEventCopy;->t:J
  .line 46
    return-void
.end method
