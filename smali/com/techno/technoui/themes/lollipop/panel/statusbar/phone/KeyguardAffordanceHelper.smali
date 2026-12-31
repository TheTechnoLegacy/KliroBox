.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
.super Ljava/lang/Object;
.source "KeyguardAffordanceHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper$Callback;
  }
.end annotation

.field public final static HINT_PHASE1_DURATION:J = 200L

.field public final static SWIPE_RESTING_ALPHA_AMOUNT:F = 0.5F

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper$Callback;Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public animateHideLeftRightIcon()V
  .registers 1
  .prologue
  .line 30
    return-void
.end method

.method public onConfigurationChanged()V
  .registers 1
  .prologue
  .line 29
    return-void
.end method

.method public onRtlPropertiesChanged()V
  .registers 1
  .prologue
  .line 29
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 28
    const/4 v0, 0
    return v0
.end method

.method public reset(Z)V
  .registers 2
  .prologue
  .line 30
    return-void
.end method

.method public startHintAnimation(ZLjava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 30
    if-eqz p2, :L0
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
  :L0
    return-void
.end method
