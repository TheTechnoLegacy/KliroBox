.class public Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
.super Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
.implements Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
.source "NotificationPanelView51.java"

.field private final static CAP_HEIGHT:I = 1456

.field private final static FONT_HEIGHT:I = 2163

.field private final static LOCK_ICON_ACTIVE_SCALE:F = 1.2F

.field private mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.field private mBlockTouches:Z

.field private final mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;

.field private final mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;

.field private mClockView:Landroid/widget/TextView;

.field private mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;

.field private mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mIsExpanding:Z

.field private mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;

.field private mKeyguardStatusViewAnimating:Z

.field private mNotificationsHeaderCollideDistance:I

.field private mOldLayoutDirection:I

.field private mOnlyAffordanceInThisMotion:Z

.field private mStatusBarMinHeight:I

.field private mUnlockIconActive:Z

.field private mUnlockMoveDistance:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 68
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 62
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
  .line 64
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
  .line 69
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->setWillNotDraw(Z)V
  .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;)Landroid/view/animation/Interpolator;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method private mIsExpandingOrHint()Z
  .registers 2
  .prologue
  .line 185
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mIsExpanding:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mHintAnimationRunning:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private positionClockAndNotifications()V
  .registers 9
  .prologue
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
  .line 120
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getMaxKeyguardNotifications()I
    move-result v1
  .line 121
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getMaxPanelHeight()I
    move-result v2
  .line 122
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getExpandedHeight()F
    move-result v3
    const/4 v4, 0
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getHeight()I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
  .line 125
    invoke-virtual { v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->getHeight()I
    move-result v6
    const/4 v7, 0
  .line 119
    invoke-virtual/range { v0 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->setup(IIFIIIF)V
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->run(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;)V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setY(F)V
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockAlpha:F
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockScale:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->updateClock(FF)V
  .line 130
    return-void
.end method

.method private resetDownStates(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 161
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 162
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mOnlyAffordanceInThisMotion:Z
  :L0
  .line 164
    return-void
.end method

.method private startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .registers 10
  .prologue
  .line 337
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 200
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    new-instance v7, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;
    invoke-direct { v7, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    move-object v1, p1
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 346
    return-void
.end method

.method private updateClock(FF)V
  .registers 4
  .prologue
  .line 133
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusViewAnimating:Z
    if-nez v0, :L0
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setAlpha(F)V
  :L0
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setScaleX(F)V
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setScaleY(F)V
  .line 138
    return-void
.end method

.method private updateHeaderKeyguard()V
  .registers 5
  .prologue
  .line 226
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getExpandedHeight()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBarMinHeight:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mNotificationsHeaderCollideDistance:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 228
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 229
    float-to-double v0, v0
    const-wide v2, 4604930618986332160L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 230
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->setAlpha(F)V
  .line 231
    return-void
.end method

.method private updateUnlockIcon()V
  .registers 9
  .prologue
  .line 234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getExpandedHeight()F
    move-result v1
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mUnlockMoveDistance:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L2
    const/4 v0, 1
  :L0
  .line 235
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getLockIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v1
  .line 236
    if-eqz v0, :L3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mUnlockIconActive:Z
    if-nez v2, :L3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mTracking:Z
    if-eqz v2, :L3
  .line 237
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 238
    const v2, 1067030938
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
  :L1
  .line 246
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mUnlockIconActive:Z
  .line 247
    return-void
  :L2
  .line 234
    const/4 v0, 0
    goto :L0
  :L3
  .line 240
    if-nez v0, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mUnlockIconActive:Z
    if-eqz v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mTracking:Z
    if-eqz v2, :L1
  .line 241
    const/high16 v2, 0x3f000000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 243
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
    goto :L1
.end method

.method protected fullyExpandedClearAllVisible()Z
  .registers 2
  .prologue
  .line 409
    const/4 v0, 0
    return v0
.end method

.method public getAffordanceFalsingFactor()F
  .registers 2
  .prologue
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
    return v0
  :L1
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method protected getCannedFlingDurationFactor()F
  .registers 2
  .prologue
  .line 404
    const v0, 1058642330
    return v0
.end method

.method public getCenterIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 2
  .prologue
  .line 368
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getLockIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    return-object v0
.end method

.method protected getClearAllHeight()I
  .registers 2
  .prologue
  .line 419
    const/4 v0, 0
    return v0
.end method

.method public getLeftIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 3
  .prologue
  .line 361
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
  :L0
  .line 361
    return-object v0
  :L1
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getPhoneView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    goto :L0
.end method

.method public getLeftPreview()Landroid/view/View;
  .registers 3
  .prologue
  .line 380
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraPreview()Landroid/view/View;
    move-result-object v0
  :L0
  .line 380
    return-object v0
  :L1
  .line 382
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getPhonePreview()Landroid/view/View;
    move-result-object v0
    goto :L0
.end method

.method protected getMaxPanelHeight()I
  .registers 3
  .prologue
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBarMinHeight:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method protected getOverExpansionAmount()F
  .registers 2
  .prologue
  .line 204
    const/4 v0, 0
    return v0
.end method

.method protected getOverExpansionPixels()F
  .registers 2
  .prologue
  .line 209
    const/4 v0, 0
    return v0
.end method

.method public getPageWidth()F
  .registers 2
  .prologue
  .line 350
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getWidth()I
    move-result v0
    int-to-float v0, v0
    return v0
.end method

.method protected getPeekHeight()F
  .registers 2
  .prologue
  .line 399
    const/4 v0, 0
    return v0
.end method

.method public getRightIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .registers 3
  .prologue
  .line 373
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getPhoneView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
  :L0
  .line 373
    return-object v0
  :L1
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraView()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    goto :L0
.end method

.method public getRightPreview()Landroid/view/View;
  .registers 3
  .prologue
  .line 387
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getPhonePreview()Landroid/view/View;
    move-result-object v0
  :L0
  .line 387
    return-object v0
  :L1
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getCameraPreview()Landroid/view/View;
    move-result-object v0
    goto :L0
.end method

.method protected hasConflictingGestures()Z
  .registers 2
  .prologue
  .line 190
    const/4 v0, 1
    return v0
.end method

.method protected isClearAllVisible()Z
  .registers 2
  .prologue
  .line 414
    const/4 v0, 0
    return v0
.end method

.method public isDozing()Z
  .registers 2
  .prologue
  .line 424
    const/4 v0, 0
    return v0
.end method

.method protected isInContentBounds(FF)Z
  .registers 4
  .prologue
  .line 157
    const/4 v0, 0
    return v0
.end method

.method protected isTrackingBlocked()Z
  .registers 2
  .prologue
  .line 195
    const/4 v0, 0
    return v0
.end method

.method protected loadDimens()V
  .registers 6
  .prologue
  .line 95
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->loadDimens()V
  .line 96
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 97
    const/high16 v1, 0x41c00000
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBarMinHeight:I
  .line 98
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "status_bar_height"
    const-string v3, "dimen"
    const-string v4, "android"
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 99
    if-eqz v1, :L0
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBarMinHeight:I
  :L0
  .line 100
    const-string v1, "header_notifications_collide_distance"
  .line 101
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mNotificationsHeaderCollideDistance:I
  .line 102
    const-string v1, "unlock_move_distance"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mUnlockMoveDistance:I
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->loadDimens(Landroid/content/res/Resources;)V
  .line 104
    return-void
.end method

.method public onAnimationToSideEnded()V
  .registers 1
  .prologue
  .line 308
    return-void
.end method

.method public onAnimationToSideStarted(ZFF)V
  .registers 6
  .prologue
    const/4 v0, 1
  .line 297
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L2
  :L0
  .line 298
    if-eqz p1, :L4
  .line 299
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->launchPhone()V
  :L1
  .line 303
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mBlockTouches:Z
  .line 304
    return-void
  :L2
  .line 297
    if-nez p1, :L3
    move p1, v0
    goto :L0
  :L3
    const/4 p1, 0
    goto :L0
  :L4
  .line 301
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->launchCamera()V
    goto :L1
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 3
  .prologue
  .line 283
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->onConfigurationChanged()V
  .line 285
    return-void
.end method

.method protected onEdgeClicked(Z)V
  .registers 4
  .prologue
  .line 312
    if-eqz p1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getRightIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getVisibility()I
    move-result v0
    if-nez v0, :L2
  :L0
    if-nez p1, :L1
  .line 313
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getLeftIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getVisibility()I
    move-result v0
    if-nez v0, :L2
  :L1
  .line 314
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->isDozing()Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 325
    return-void
  :L3
  .line 317
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mHintAnimationRunning:Z
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;)V
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startHintAnimation(ZLjava/lang/Runnable;)V
    goto :L2
.end method

.method protected onExpandingFinished()V
  .registers 2
  .prologue
  .line 257
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onExpandingFinished()V
  .line 258
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mIsExpanding:Z
  .line 259
    return-void
.end method

.method protected onExpandingStarted()V
  .registers 2
  .prologue
  .line 251
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onExpandingStarted()V
  .line 252
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mIsExpanding:Z
  .line 253
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 82
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onFinishInflate()V
  .line 83
    const-string v0, "keyguard_status_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
  .line 84
    const-string v0, "clock_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockView:Landroid/widget/TextView;
  .line 85
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563661
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563663
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 89
    const-string v0, "keyguard_bottom_area"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
  .line 90
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
  .line 91
    return-void
.end method

.method protected onHeightUpdated(F)V
  .registers 2
  .prologue
  .line 219
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->positionClockAndNotifications()V
  .line 220
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->updateHeaderKeyguard()V
  .line 221
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->updateUnlockIcon()V
  .line 222
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 148
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mBlockTouches:Z
    if-eqz v0, :L1
  .line 149
    const/4 v0, 0
  :L0
  .line 152
    return v0
  :L1
  .line 151
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->resetDownStates(Landroid/view/MotionEvent;)V
  .line 152
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method

.method protected onLayout(ZIIII)V
  .registers 9
  .prologue
  .line 108
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onLayout(ZIIII)V
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setPivotX(F)V
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;
    const v1, 1051770880
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mClockView:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getTextSize()F
    move-result v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardStatusView51;->setPivotY(F)V
  .line 114
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->positionClockAndNotifications()V
  .line 115
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->updateHeaderKeyguard()V
  .line 116
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
  .registers 3
  .prologue
  .line 289
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mOldLayoutDirection:I
    if-eq p1, v0, :L0
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->onRtlPropertiesChanged()V
  .line 291
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mOldLayoutDirection:I
  :L0
  .line 293
    return-void
.end method

.method public onSwipingStarted()V
  .registers 2
  .prologue
    const/4 v0, 1
  .line 355
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->requestDisallowInterceptTouchEvent(Z)V
  .line 356
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mOnlyAffordanceInThisMotion:Z
  .line 357
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
    const/4 v0, 1
  .line 168
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mBlockTouches:Z
    if-eqz v1, :L1
  .line 169
    const/4 v0, 0
  :L0
  .line 179
    return v0
  :L1
  .line 171
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->resetDownStates(Landroid/view/MotionEvent;)V
  .line 172
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mIsExpandingOrHint()Z
    move-result v1
    if-nez v1, :L2
  .line 173
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L2
  .line 175
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mOnlyAffordanceInThisMotion:Z
    if-nez v1, :L0
  .line 178
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTouchEvent(Landroid/view/MotionEvent;)Z
    goto :L0
.end method

.method protected onTrackingStarted()V
  .registers 2
  .prologue
  .line 263
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStarted()V
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->animateHideLeftRightIcon()V
  .line 265
    return-void
.end method

.method protected onTrackingStopped(Z)V
  .registers 10
  .prologue
    const-wide/16 v4, 100
    const/4 v3, 1
  .line 269
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStopped(Z)V
  .line 270
    if-eqz p1, :L1
  .line 271
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mHintAnimationRunning:Z
    if-nez v0, :L0
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->reset(Z)V
  :L0
  .line 279
    return-void
  :L1
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getLockIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v1
  .line 276
    const/4 v2, 0
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 277
    const/high16 v2, 0x40000000
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
    goto :L0
.end method

.method public resetViews()V
  .registers 3
  .prologue
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->reset(Z)V
  .line 143
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->collapse(Z)V
  .line 144
    return-void
.end method

.method public setBar(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;)V
  .registers 2
  .prologue
  .line 77
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setBar(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;)V
  .line 78
    return-void
.end method

.method protected setOverExpansion(FZ)V
  .registers 3
  .prologue
  .line 200
    return-void
.end method

.method public setStatusBar(Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;)V
  .registers 2
  .prologue
  .line 73
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
  .line 74
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .prologue
  .line 429
    const/4 v0, 1
    return v0
.end method

.method protected startUnlockHintAnimation()V
  .registers 2
  .prologue
  .line 329
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimation()V
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->getCenterIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .line 331
    return-void
.end method
