.class public Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
.super Ljava/lang/Object;
.source "Bar51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
  }
.end annotation

.field private final mDensity:F

.field private final mHost:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;

.field private final mWindow:Landroid/view/View;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;Landroid/view/View;F)V
  .registers 4
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mHost:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mWindow:Landroid/view/View;
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mDensity:F
    return-void
.end method

.method public getBarState()I
  .registers 2
  .prologue
  .line 20
    const/4 v0, 1
    return v0
.end method

.method public getDisplayDensity()F
  .registers 2
  .prologue
  .line 21
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mDensity:F
    return v0
.end method

.method public getMaxKeyguardNotifications()I
  .registers 2
  .prologue
  .line 25
    const/4 v0, 0
    return v0
.end method

.method public getStatusBarHeight()I
  .registers 2
  .prologue
  .line 27
    const/4 v0, 0
    return v0
.end method

.method public getStatusBarWindow()Landroid/view/View;
  .registers 2
  .prologue
  .line 26
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mWindow:Landroid/view/View;
    return-object v0
.end method

.method public goToKeyguard()V
  .registers 1
  .prologue
  .line 24
    return-void
.end method

.method public isFalsingThresholdNeeded()Z
  .registers 2
  .prologue
  .line 18
    const/4 v0, 1
    return v0
.end method

.method public isScreenOnComingFromTouch()Z
  .registers 2
  .prologue
  .line 19
    const/4 v0, 0
    return v0
.end method

.method public onHintFinished()V
  .registers 2
  .prologue
  .line 22
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mHost:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;->onHintFinished()V
    return-void
.end method

.method public onUnlockHintStarted()V
  .registers 2
  .prologue
  .line 23
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mHost:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;->onUnlockHintStarted()V
    return-void
.end method

.method public userActivity()V
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->mHost:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51$Host;->userActivity()V
    return-void
.end method
