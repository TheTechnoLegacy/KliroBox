.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
.super Ljava/lang/Object;
.source "PhoneStatusBar.java"

.field public final static ALPHA_IN:Landroid/view/animation/Interpolator;

.field public final static ALPHA_OUT:Landroid/view/animation/Interpolator;

.field public activeNotifications:Z

.field public density:F

.field public onDismissPopups:Ljava/lang/Runnable;

.field public statusBarHeight:I

.field public window:Landroid/view/View;

.method static constructor <clinit>()V
  .registers 4
  .prologue
    const/high16 v3, 0x3f800000
    const/4 v2, 0
  .line 11
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1053609165
    invoke-direct { v0, v1, v2, v3, v3 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_IN:Landroid/view/animation/Interpolator;
  .line 12
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1061997773
    invoke-direct { v0, v2, v2, v1, v3 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_OUT:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 14
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->density:F
    return-void
.end method

.method public calculateGoingToFullShadeDelay()J
  .registers 3
  .prologue
  .line 20
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public dismissPopups()V
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onDismissPopups:Ljava/lang/Runnable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onDismissPopups:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
    return-void
.end method

.method public getBarState()I
  .registers 2
  .prologue
  .line 17
    const/4 v0, 0
    return v0
.end method

.method public getDisplayDensity()F
  .registers 2
  .prologue
  .line 24
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->density:F
    return v0
.end method

.method public getGestureRecorder()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/GestureRecorder;
  .registers 2
  .prologue
  .line 33
    const/4 v0, 0
    return-object v0
.end method

.method public getKeyguardFadingAwayDelay()J
  .registers 3
  .prologue
  .line 22
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public getKeyguardFadingAwayDuration()J
  .registers 3
  .prologue
  .line 23
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public getMaxKeyguardNotifications()I
  .registers 2
  .prologue
  .line 18
    const/4 v0, 3
    return v0
.end method

.method public getStatusBarHeight()I
  .registers 2
  .prologue
  .line 32
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->statusBarHeight:I
    return v0
.end method

.method public getStatusBarWindow()Landroid/view/View;
  .registers 2
  .prologue
  .line 31
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->window:Landroid/view/View;
    return-object v0
.end method

.method public goToKeyguard()V
  .registers 1
  .prologue
  .line 30
    return-void
.end method

.method public hasActiveNotifications()Z
  .registers 2
  .prologue
  .line 27
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->activeNotifications:Z
    return v0
.end method

.method public isFalsingThresholdNeeded()Z
  .registers 2
  .prologue
  .line 28
    const/4 v0, 0
    return v0
.end method

.method public isScreenOnComingFromTouch()Z
  .registers 2
  .prologue
  .line 19
    const/4 v0, 0
    return v0
.end method

.method public onCameraHintStarted()V
  .registers 1
  .prologue
  .line 26
    return-void
.end method

.method public onHintFinished()V
  .registers 1
  .prologue
  .line 26
    return-void
.end method

.method public onPhoneHintStarted()V
  .registers 1
  .prologue
  .line 26
    return-void
.end method

.method public onUnlockHintStarted()V
  .registers 1
  .prologue
  .line 26
    return-void
.end method

.method public setQsExpanded(Z)V
  .registers 2
  .prologue
  .line 21
    return-void
.end method

.method public startLaunchTransitionTimeout()V
  .registers 1
  .prologue
  .line 25
    return-void
.end method

.method public userActivity()V
  .registers 1
  .prologue
  .line 29
    return-void
.end method
