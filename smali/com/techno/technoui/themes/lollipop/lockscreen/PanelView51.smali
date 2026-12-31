.class public abstract Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
.super Landroid/widget/FrameLayout;
.source "PanelView51.java"

.field public final static DEBUG:Z

.field public final static TAG:Ljava/lang/String;

.field mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;

.field private mBounceInterpolator:Landroid/view/animation/Interpolator;

.field private mClosing:Z

.field private mCollapseAfterPeek:Z

.field private mDozingOnDown:Z

.field private mEdgeTapAreaWidth:I

.field private mExpandedFraction:F

.field protected mExpandedHeight:F

.field private mExpanding:Z

.field private mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;

.field private final mFlingCollapseRunnable:Ljava/lang/Runnable;

.field private mGestureWaitForTouchSlop:Z

.field private mHasLayoutedSinceDown:Z

.field private mHeightAnimator:Landroid/animation/ValueAnimator;

.field protected mHintAnimationRunning:Z

.field private mHintDistance:F

.field private mInitialOffsetOnTouch:F

.field private mInitialTouchX:F

.field private mInitialTouchY:F

.field private mInstantExpanding:Z

.field private mJustPeeked:Z

.field protected mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;

.field private mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mOverExpandedBeforeFling:Z

.field private mPanelClosedOnDown:Z

.field private mPeekAnimator:Landroid/animation/ObjectAnimator;

.field private mPeekHeight:F

.field private mPeekPending:Z

.field private mPeekRunnable:Ljava/lang/Runnable;

.field private mPeekTouching:Z

.field private final mPostCollapseRunnable:Ljava/lang/Runnable;

.field protected mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;

.field private mTouchAboveFalsingThreshold:Z

.field private mTouchDisabled:Z

.field protected mTouchSlop:I

.field private mTouchSlopExceeded:Z

.field private mTouchStartedInEmptyArea:Z

.field protected mTracking:Z

.field private mTrackingPointer:I

.field private mUnlockFalsingThreshold:I

.field private mUpdateFlingOnLayout:Z

.field private mUpdateFlingVelocity:F

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mViewName:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 42
    const-class v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->TAG:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 173
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 53
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedFraction:F
  .line 54
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  .line 99
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
  .line 730
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$4;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingCollapseRunnable:Ljava/lang/Runnable;
  .line 934
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$11;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$11;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPostCollapseRunnable:Ljava/lang/Runnable;
  .line 174
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    const v1, 1058642330
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
  .line 175
    const v0, 17563661
  .line 176
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 177
    const v0, 17563662
  .line 178
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 179
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/BounceInterpolator51;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/BounceInterpolator51;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBounceInterpolator:Landroid/view/animation/Interpolator;
  .line 180
    return-void
.end method

.method private abortAnimations()V
  .registers 2
  .prologue
  .line 801
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 802
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 803
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPostCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 804
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 805
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)Z
  .registers 2
  .prologue
  .line 40
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 1
  .prologue
  .line 40
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->runPeekAnimation()V
    return-void
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)Z
  .registers 2
  .prologue
  .line 40
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mCollapseAfterPeek:Z
    return v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)Z
  .registers 2
  .prologue
  .line 40
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mCollapseAfterPeek:Z
    return p1
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 1
  .prologue
  .line 40
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingFinished()V
    return-void
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)Z
  .registers 2
  .prologue
  .line 40
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInstantExpanding:Z
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 40
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimationPhase2(Ljava/lang/Runnable;)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)Landroid/view/animation/Interpolator;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBounceInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method private cancelHeightAnimator()V
  .registers 2
  .prologue
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 468
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 470
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->endClosing()V
  .line 471
    return-void
.end method

.method private createHeightAnimator(F)Landroid/animation/ValueAnimator;
  .registers 5
  .prologue
  .line 897
    const/4 v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    aput v2, v0, v1
    const/4 v1, 1
    aput p1, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 898
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$10;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$10;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 904
    return-object v0
.end method

.method private endClosing()V
  .registers 2
  .prologue
  .line 474
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
    if-eqz v0, :L0
  .line 475
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
  .line 476
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onClosingFinished()V
  :L0
  .line 478
    return-void
.end method

.method private getFalsingThreshold()I
  .registers 3
  .prologue
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
  .line 363
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUnlockFalsingThreshold:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
  :L1
  .line 362
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method private initVelocityTracker()V
  .registers 2
  .prologue
  .line 481
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  :L0
  .line 484
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 485
    return-void
.end method

.method private isBelowFalsingThreshold()Z
  .registers 2
  .prologue
  .line 524
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchAboveFalsingThreshold:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->isFalsingThresholdNeeded()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private final varargs logf(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 7
  .prologue
  .line 45
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mViewName:Ljava/lang/String;
    if-eqz v0, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mViewName:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ": "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { p1, p2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 46
    return-void
  :L1
  .line 45
    const-string v0, ""
    goto :L0
.end method

.method private notifyBarPanelExpansionChanged()V
  .registers 5
  .prologue
  .line 908
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedFraction:F
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedFraction:F
    const/4 v3, 0
    cmpl-float v0, v0, v3
    if-gtz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    invoke-virtual { v1, p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->panelExpansionChanged(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;FZ)V
  .line 910
    return-void
  :L2
  .line 908
    const/4 v0, 0
    goto :L1
.end method

.method private notifyExpandingFinished()V
  .registers 2
  .prologue
  .line 123
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
    if-eqz v0, :L0
  .line 124
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
  .line 125
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onExpandingFinished()V
  :L0
  .line 127
    return-void
.end method

.method private notifyExpandingStarted()V
  .registers 2
  .prologue
  .line 116
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
    if-nez v0, :L0
  .line 117
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onExpandingStarted()V
  :L0
  .line 120
    return-void
.end method

.method private onMiddleClicked()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 941
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getBarState()I
    move-result v1
    packed-switch v1, :L4
  :L0
  .line 957
    return v0
  :L1
  .line 943
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mDozingOnDown:Z
    if-nez v1, :L0
  .line 944
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimation()V
    goto :L0
  :L2
  .line 948
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->goToKeyguard()V
    goto :L0
  :L3
  .line 954
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPostCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->post(Ljava/lang/Runnable;)Z
  .line 955
    const/4 v0, 0
    goto :L0
  .line 941
  :L4
  .packed-switch 0
    :L3
    :L1
    :L2
  .end packed-switch
.end method

.method private runPeekAnimation()V
  .registers 6
  .prologue
    const/4 v4, 1
  .line 137
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getPeekHeight()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekHeight:F
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
  :L0
  .line 170
    return-void
  :L1
  .line 142
    const-string v0, "expandedHeight"
    new-array v1, v4, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekHeight:F
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    const-wide/16 v2, 250
  .line 143
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 167
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingStarted()V
  .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 169
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
    goto :L0
.end method

.method private schedulePeek()V
  .registers 4
  .prologue
  .line 130
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
  .line 131
    invoke-static { }, Landroid/view/ViewConfiguration;->getTapTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 132
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V
  .line 133
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyBarPanelExpansionChanged()V
  .line 134
    return-void
.end method

.method private startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
  .registers 8
  .prologue
    const-wide/16 v4, 250
  .line 837
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintDistance:F
    sub-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 838
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 839
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 840
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 841
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$7;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 859
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 860
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 861
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardBottomAreaView51;->getIndicationView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintDistance:F
    neg-float v1, v1
  .line 862
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 863
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 864
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$8;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$8;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .line 865
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 875
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 876
    return-void
.end method

.method private startUnlockHintAnimationPhase2(Ljava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 882
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 883
    const-wide/16 v2, 450
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 884
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBounceInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 885
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$9;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 892
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 893
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 894
    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 194
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    sub-float/2addr v0, v1
  .line 195
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    sub-float/2addr v1, v2
  .line 196
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 197
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L0
  .line 198
    neg-float v0, v0
    neg-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 199
    return-void
.end method

.method public cancelPeek()V
  .registers 2
  .prologue
  .line 749
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L0
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 752
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 753
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
  .line 757
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyBarPanelExpansionChanged()V
  .line 758
    return-void
.end method

.method public collapse(Z)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 709
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L2
  :L0
  .line 710
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mCollapseAfterPeek:Z
  .line 711
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-eqz v0, :L1
  .line 715
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 716
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 728
    return-void
  :L2
  .line 718
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isFullyCollapsed()Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
    if-nez v0, :L1
  .line 719
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 720
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
  .line 721
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingStarted()V
  .line 722
    if-eqz p1, :L3
  .line 723
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingCollapseRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 120
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L3
  .line 725
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fling(FZ)V
    goto :L1
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
  .registers 8
  .prologue
  .line 966
    const-string v1, "[PanelView51(%s): expandedHeight=%f maxPanelHeight=%d closing=%s tracking=%s justPeeked=%s peekAnim=%s%s timeAnim=%s%s touchDisabled=%s]"
    const/16 v0, 11
    new-array v2, v0, [Ljava/lang/Object;
    const/4 v0, 0
  .line 969
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v0, 1
  .line 970
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getExpandedHeight()F
    move-result v3
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v0, 2
  .line 971
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v3, 3
  .line 972
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
    if-eqz v0, :L6
    const-string v0, "T"
  :L0
    aput-object v0, v2, v3
    const/4 v3, 4
  .line 973
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v0, :L7
    const-string v0, "T"
  :L1
    aput-object v0, v2, v3
    const/4 v3, 5
  .line 974
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
    if-eqz v0, :L8
    const-string v0, "T"
  :L2
    aput-object v0, v2, v3
    const/4 v0, 6
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    aput-object v3, v2, v0
    const/4 v3, 7
  .line 975
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->isStarted()Z
    move-result v0
    if-eqz v0, :L9
    const-string v0, " (started)"
  :L3
    aput-object v0, v2, v3
    const/16 v0, 8
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    aput-object v3, v2, v0
    const/16 v3, 9
  .line 976
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isStarted()Z
    move-result v0
    if-eqz v0, :L10
    const-string v0, " (started)"
  :L4
    aput-object v0, v2, v3
    const/16 v3, 10
  .line 977
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchDisabled:Z
    if-eqz v0, :L11
    const-string v0, "T"
  :L5
    aput-object v0, v2, v3
  .line 966
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
  .line 979
    return-void
  :L6
  .line 972
    const-string v0, "f"
    goto :L0
  :L7
  .line 973
    const-string v0, "f"
    goto :L1
  :L8
  .line 974
    const-string v0, "f"
    goto :L2
  :L9
  .line 975
    const-string v0, ""
    goto :L3
  :L10
  .line 976
    const-string v0, ""
    goto :L4
  :L11
  .line 977
    const-string v0, "f"
    goto :L5
.end method

.method public expand()V
  .registers 3
  .prologue
  .line 739
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isFullyCollapsed()Z
    move-result v0
    if-eqz v0, :L0
  .line 740
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->startOpeningPanel(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .line 741
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingStarted()V
  .line 742
    const/4 v0, 0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fling(FZ)V
  :L0
  .line 746
    return-void
.end method

.method protected fling(FZ)V
  .registers 12
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const/4 v6, 0
  .line 528
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 529
    if-eqz p2, :L5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v2
    int-to-float v3, v2
  :L0
  .line 534
    if-eqz p2, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fullyExpandedClearAllVisible()Z
    move-result v2
    if-eqz v2, :L6
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  .line 535
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getClearAllHeight()I
    move-result v5
    sub-int/2addr v4, v5
    int-to-float v4, v4
    cmpg-float v2, v2, v4
    if-gez v2, :L6
  .line 536
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isClearAllVisible()Z
    move-result v2
    if-nez v2, :L6
    move v7, v0
  :L1
  .line 537
    if-eqz v7, :L2
  .line 538
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getClearAllHeight()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v3, v2
  :L2
  .line 540
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    cmpl-float v2, v3, v2
    if-eqz v2, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionAmount()F
    move-result v2
    cmpl-float v2, v2, v6
    if-lez v2, :L7
    if-eqz p2, :L7
  :L3
  .line 541
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingFinished()V
  :L4
  .line 586
    return-void
  :L5
    move v3, v6
  .line 529
    goto :L0
  :L6
    move v7, v1
  .line 536
    goto :L1
  :L7
  .line 544
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionAmount()F
    move-result v2
    cmpl-float v2, v2, v6
    if-lez v2, :L11
  :L8
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mOverExpandedBeforeFling:Z
  .line 545
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 546
    if-eqz p2, :L12
  .line 547
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isBelowFalsingThreshold()Z
    move-result v8
  .line 548
    if-eqz v8, :L13
    move v4, v6
  :L9
  .line 551
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getHeight()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->apply(Landroid/animation/Animator;FFFF)V
  .line 552
    if-eqz v8, :L10
  .line 553
    const-wide/16 v2, 350
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  :L10
  .line 565
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;
    invoke-direct { v0, p0, v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 584
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 585
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L4
  :L11
    move v0, v1
  .line 544
    goto :L8
  :L12
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  .line 557
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getHeight()I
    move-result v4
    int-to-float v5, v4
    move v4, p1
  .line 556
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->applyDismissing(Landroid/animation/Animator;FFFF)V
  .line 560
    cmpl-float v0, p1, v6
    if-nez v0, :L10
  .line 562
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v2
    long-to-float v0, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getCannedFlingDurationFactor()F
    move-result v2
    mul-float/2addr v0, v2
    float-to-long v2, v0
  .line 561
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    goto :L10
  :L13
    move v4, p1
    goto :L9
.end method

.method protected flingExpands(FF)Z
  .registers 7
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 513
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isBelowFalsingThreshold()Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 519
    return v0
  :L1
  .line 516
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->getMinVelocityPxPerSecond()F
    move-result v3
    cmpg-float v2, v2, v3
    if-gez v2, :L2
  .line 517
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getExpandedFraction()F
    move-result v2
    const/high16 v3, 0x3f000000
    cmpl-float v2, v2, v3
    if-gtz v2, :L0
    move v0, v1
    goto :L0
  :L2
  .line 519
    const/4 v2, 0
    cmpl-float v2, p1, v2
    if-gtz v2, :L0
    move v0, v1
    goto :L0
.end method

.method protected abstract fullyExpandedClearAllVisible()Z
.end method

.method protected abstract getCannedFlingDurationFactor()F
.end method

.method protected abstract getClearAllHeight()I
.end method

.method protected getContentHeight()F
  .registers 2
  .prologue
  .line 492
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    return v0
.end method

.method public getExpandedFraction()F
  .registers 2
  .prologue
  .line 684
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedFraction:F
    return v0
.end method

.method public getExpandedHeight()F
  .registers 2
  .prologue
  .line 680
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    return v0
.end method

.method protected abstract getMaxPanelHeight()I
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .prologue
  .line 595
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mViewName:Ljava/lang/String;
    return-object v0
.end method

.method protected abstract getOverExpansionAmount()F
.end method

.method protected abstract getOverExpansionPixels()F
.end method

.method protected abstract getPeekHeight()F
.end method

.method protected abstract hasConflictingGestures()Z
.end method

.method public instantCollapse()V
  .registers 2
  .prologue
  .line 793
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->abortAnimations()V
  .line 794
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedFraction(F)V
  .line 795
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
    if-eqz v0, :L0
  .line 796
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingFinished()V
  :L0
  .line 798
    return-void
.end method

.method public instantExpand()V
  .registers 4
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 761
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInstantExpanding:Z
  .line 762
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
  .line 763
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->abortAnimations()V
  .line 764
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 765
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v0, :L0
  .line 766
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStopped(Z)V
  :L0
  .line 768
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpanding:Z
    if-eqz v0, :L1
  .line 769
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingFinished()V
  :L1
  .line 771
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setVisibility(I)V
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$5;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 789
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->requestLayout()V
  .line 790
    return-void
.end method

.method protected abstract isClearAllVisible()Z
.end method

.method public isCollapsing()Z
  .registers 2
  .prologue
  .line 696
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mClosing:Z
    return v0
.end method

.method protected abstract isDozing()Z
.end method

.method public isFullyCollapsed()Z
  .registers 3
  .prologue
  .line 692
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    const/4 v1, 0
    cmpg-float v0, v0, v1
    if-gtz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isFullyExpanded()Z
  .registers 3
  .prologue
  .line 688
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected abstract isInContentBounds(FF)Z
.end method

.method protected isScrolledToBottom()Z
  .registers 2
  .prologue
  .line 488
    const/4 v0, 1
    return v0
.end method

.method public isTracking()Z
  .registers 2
  .prologue
  .line 700
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    return v0
.end method

.method protected abstract isTrackingBlocked()Z
.end method

.method protected loadDimens()V
  .registers 3
  .prologue
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
  .line 185
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlop:I
  .line 186
    const-string v1, "hint_move_distance"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintDistance:F
  .line 187
    const-string v1, "edge_tap_area_width"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mEdgeTapAreaWidth:I
  .line 188
    const-string v1, "unlock_falsing_threshold"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUnlockFalsingThreshold:I
  .line 189
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .prologue
  .line 590
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 591
    const-string v0, "panel"
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mViewName:Ljava/lang/String;
  .line 592
    return-void
.end method

.method protected onClosingFinished()V
  .registers 2
  .prologue
  .line 808
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->onClosingFinished()V
  .line 809
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 503
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 504
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->loadDimens()V
  .line 505
    return-void
.end method

.method protected abstract onEdgeClicked(Z)V
.end method

.method protected onEmptySpaceClick(F)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 918
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
    if-eqz v1, :L1
  :L0
  .line 930
    return v0
  :L1
  .line 921
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mEdgeTapAreaWidth:I
    int-to-float v1, v1
    cmpg-float v1, p1, v1
    if-gez v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
  .line 922
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getBarState()I
    move-result v1
    if-ne v1, v0, :L2
  .line 923
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onEdgeClicked(Z)V
    goto :L0
  :L2
  .line 925
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getWidth()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mEdgeTapAreaWidth:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    cmpl-float v1, p1, v1
    if-lez v1, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
  .line 926
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getBarState()I
    move-result v1
    if-ne v1, v0, :L3
  .line 927
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onEdgeClicked(Z)V
    goto :L0
  :L3
  .line 930
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onMiddleClicked()Z
    move-result v0
    goto :L0
.end method

.method protected onExpandingFinished()V
  .registers 2
  .prologue
  .line 108
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->endClosing()V
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->onExpandingFinished()V
  .line 110
    return-void
.end method

.method protected onExpandingStarted()V
  .registers 1
  .prologue
  .line 113
    return-void
.end method

.method protected onFinishInflate()V
  .registers 1
  .prologue
  .line 497
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 498
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->loadDimens()V
  .line 499
    return-void
.end method

.method protected abstract onHeightUpdated(F)V
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 383
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInstantExpanding:Z
    if-eqz v0, :L1
  :L0
  .line 458
    return v1
  :L1
  .line 395
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 396
    if-gez v0, :L2
  .line 398
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    move v0, v1
  :L2
  .line 400
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 401
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 402
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isScrolledToBottom()Z
    move-result v4
  .line 404
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v5
    sparse-switch v5, :L15
    goto :L0
  :L3
  .line 406
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->userActivity()V
  .line 407
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v4, :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
    if-eqz v4, :L5
  :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v4, :L5
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v4, :L6
  :L5
  .line 409
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 410
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 411
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
    move v1, v2
  .line 412
    goto :L0
  :L6
  .line 414
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
  .line 415
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
  .line 416
    invoke-virtual { p0, v3, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isInContentBounds(FF)Z
    move-result v0
    if-nez v0, :L9
    move v0, v2
  :L7
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchStartedInEmptyArea:Z
  .line 417
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
  .line 418
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
  .line 419
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    const/4 v3, 0
    cmpl-float v0, v0, v3
    if-nez v0, :L10
  :L8
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPanelClosedOnDown:Z
  .line 420
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHasLayoutedSinceDown:Z
  .line 421
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
  .line 422
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchAboveFalsingThreshold:Z
  .line 423
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isDozing()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mDozingOnDown:Z
  .line 424
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->initVelocityTracker()V
  .line 425
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->trackMovement(Landroid/view/MotionEvent;)V
    goto :L0
  :L9
    move v0, v1
  .line 416
    goto :L7
  :L10
    move v2, v1
  .line 419
    goto :L8
  :L11
  .line 428
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
  .line 429
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    if-ne v3, v0, :L0
  .line 431
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    if-eq v3, v0, :L12
    move v2, v1
  :L12
  .line 432
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
  .line 433
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
  .line 434
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    goto/16 :L0
  :L13
  .line 439
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    sub-float v5, v0, v5
  .line 440
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 441
    if-nez v4, :L14
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchStartedInEmptyArea:Z
    if-eqz v4, :L0
  :L14
  .line 442
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlop:I
    neg-int v4, v4
    int-to-float v4, v4
    cmpg-float v4, v5, v4
    if-gez v4, :L0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
    sub-float v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    neg-float v4, v4
    cmpg-float v4, v5, v4
    if-gez v4, :L0
  .line 443
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 444
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
  .line 445
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
  .line 446
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
  .line 447
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
  .line 448
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
  .line 449
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStarted()V
    move v1, v2
  .line 450
    goto/16 :L0
  .line 404
  :L15
  .sparse-switch
    0 -> :L3
    2 -> :L13
    6 -> :L11
  .end sparse-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
    const/4 v1, 1
  .line 605
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 606
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->requestPanelHeightUpdate()V
  .line 607
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHasLayoutedSinceDown:Z
  .line 608
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
    if-eqz v0, :L0
  .line 609
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->abortAnimations()V
  .line 610
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingVelocity:F
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fling(FZ)V
  .line 611
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
  :L0
  .line 613
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v7, 3
    const/4 v4, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 207
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInstantExpanding:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchDisabled:Z
    if-eqz v0, :L1
  :L0
  .line 358
    return v1
  :L1
  .line 220
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 221
    if-gez v0, :L2
  .line 223
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    move v0, v1
  :L2
  .line 225
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v6
  .line 226
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v5
  .line 228
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L4
  .line 229
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    cmpl-float v0, v0, v4
    if-nez v0, :L9
    move v0, v2
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mGestureWaitForTouchSlop:Z
  :L4
  .line 231
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->hasConflictingGestures()Z
    move-result v0
    if-nez v0, :L5
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mGestureWaitForTouchSlop:Z
    if-eqz v0, :L10
  :L5
    move v0, v2
  :L6
  .line 233
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L48
  :L7
  .line 358
    if-eqz v0, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v0, :L0
  :L8
    move v1, v2
    goto :L0
  :L9
    move v0, v1
  .line 229
    goto :L3
  :L10
    move v0, v1
  .line 231
    goto :L6
  :L11
  .line 235
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
  .line 236
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
  .line 237
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
  .line 238
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
  .line 239
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
  .line 240
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    cmpl-float v3, v3, v4
    if-nez v3, :L20
    move v3, v2
  :L12
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPanelClosedOnDown:Z
  .line 241
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHasLayoutedSinceDown:Z
  .line 242
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
  .line 243
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPanelClosedOnDown:Z
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekTouching:Z
  .line 244
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchAboveFalsingThreshold:Z
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isDozing()Z
    move-result v3
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mDozingOnDown:Z
  .line 246
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v3, :L13
  .line 247
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->initVelocityTracker()V
  :L13
  .line 249
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 250
    if-eqz v0, :L15
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v3, :L14
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
    if-eqz v3, :L15
  :L14
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v3, :L15
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v3, :L19
  :L15
  .line 252
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 253
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 254
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v3, :L16
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
    if-eqz v3, :L17
  :L16
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v3, :L17
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v3, :L21
  :L17
    move v3, v2
  :L18
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
  .line 256
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStarted()V
  :L19
  .line 258
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    cmpl-float v3, v3, v4
    if-nez v3, :L7
  .line 259
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->schedulePeek()V
    goto :L7
  :L20
    move v3, v1
  .line 240
    goto :L12
  :L21
    move v3, v1
  .line 254
    goto :L18
  :L22
  .line 264
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v3
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
  .line 265
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
    if-ne v4, v3, :L7
  .line 267
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v4
    if-eq v4, v3, :L24
    move v3, v1
  :L23
  .line 268
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v4
  .line 269
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v5
  .line 270
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
  .line 271
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
  .line 272
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
  .line 273
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
    goto/16 :L7
  :L24
    move v3, v2
  .line 267
    goto :L23
  :L25
  .line 278
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    sub-float v3, v6, v3
  .line 282
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlop:I
    int-to-float v8, v8
    cmpl-float v7, v7, v8
    if-lez v7, :L28
  .line 283
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
    sub-float v8, v5, v8
    invoke-static { v8 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    cmpl-float v7, v7, v8
    if-gtz v7, :L26
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
    cmpl-float v7, v7, v4
    if-nez v7, :L28
  :L26
  .line 285
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
  .line 286
    if-eqz v0, :L28
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-nez v7, :L28
  .line 287
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
    if-nez v7, :L27
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
    cmpl-float v7, v7, v4
    if-eqz v7, :L27
  .line 288
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
  .line 289
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
  .line 290
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    move v3, v4
  :L27
  .line 293
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelHeightAnimator()V
  .line 294
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 295
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
  .line 296
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStarted()V
  :L28
  .line 299
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialOffsetOnTouch:F
    add-float/2addr v5, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
  .line 300
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekHeight:F
    cmpl-float v5, v4, v5
    if-lez v5, :L30
  .line 301
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v5, :L29
  .line 302
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v5 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L29
  .line 304
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
  :L30
  .line 306
    neg-float v3, v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getFalsingThreshold()I
    move-result v5
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-ltz v3, :L31
  .line 307
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchAboveFalsingThreshold:Z
  :L31
  .line 309
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mJustPeeked:Z
    if-nez v3, :L33
    if-eqz v0, :L32
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v3, :L33
  :L32
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isTrackingBlocked()Z
    move-result v3
    if-nez v3, :L33
  .line 310
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeightInternal(F)V
  :L33
  .line 313
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->trackMovement(Landroid/view/MotionEvent;)V
    goto/16 :L7
  :L34
  .line 318
    const/4 v3, -1
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTrackingPointer:I
  .line 319
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 320
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v3, :L35
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlopExceeded:Z
    if-nez v3, :L36
  :L35
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
    sub-float v3, v5, v3
  .line 321
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlop:I
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-gtz v3, :L36
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    sub-float v3, v6, v3
  .line 322
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchSlop:I
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-gtz v3, :L36
  .line 323
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-ne v3, v7, :L46
  :L36
  .line 326
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v3, :L47
  .line 327
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v4, 1000
    invoke-virtual { v3, v4 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 328
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v5
  .line 329
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 330
    invoke-virtual { v3 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v3
    float-to-double v8, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v3
    float-to-double v10, v3
  .line 329
    invoke-static { v8, v9, v10, v11 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v8
    double-to-float v4, v8
    move v3, v4
  :L37
  .line 332
    invoke-virtual { p0, v5, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->flingExpands(FF)Z
    move-result v3
    if-nez v3, :L38
  .line 333
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-ne v3, v7, :L44
  :L38
    move v3, v2
  :L39
  .line 334
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStopped(Z)V
  .line 336
    if-nez v3, :L40
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getBarState()I
    move-result v4
    if-ne v4, v2, :L40
  .line 337
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->getDisplayDensity()F
    move-result v4
  .line 338
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchY:F
    sub-float/2addr v6, v7
    div-float/2addr v6, v4
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    float-to-int v6, v6
  .line 339
    div-float v4, v5, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    float-to-int v4, v4
  :L40
  .line 341
    invoke-virtual { p0, v5, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fling(FZ)V
  .line 342
    if-eqz v3, :L45
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPanelClosedOnDown:Z
    if-eqz v3, :L45
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHasLayoutedSinceDown:Z
    if-nez v3, :L45
    move v3, v2
  :L41
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
  .line 343
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingOnLayout:Z
    if-eqz v3, :L42
  .line 344
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mUpdateFlingVelocity:F
  :L42
  .line 351
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v3, :L43
  .line 352
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3 }, Landroid/view/VelocityTracker;->recycle()V
  .line 353
    const/4 v3, 0
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L43
  .line 355
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekTouching:Z
    goto/16 :L7
  :L44
    move v3, v1
  .line 333
    goto :L39
  :L45
    move v3, v1
  .line 342
    goto :L41
  :L46
  .line 347
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mInitialTouchX:F
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onEmptySpaceClick(F)Z
    move-result v3
  .line 348
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onTrackingStopped(Z)V
    goto :L42
  :L47
    move v3, v4
    move v5, v4
    goto :L37
  .line 233
  :L48
  .packed-switch 0
    :L11
    :L34
    :L25
    :L34
    :L7
    :L7
    :L22
  .end packed-switch
.end method

.method protected onTrackingStarted()V
  .registers 2
  .prologue
  .line 374
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->endClosing()V
  .line 375
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
  .line 376
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mCollapseAfterPeek:Z
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->onTrackingStarted(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .line 378
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingStarted()V
  .line 379
    return-void
.end method

.method protected onTrackingStopped(Z)V
  .registers 3
  .prologue
  .line 369
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
  .line 370
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
    invoke-virtual { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;->onTrackingStopped(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)V
  .line 371
    return-void
.end method

.method protected requestPanelHeightUpdate()V
  .registers 4
  .prologue
  .line 616
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
  .line 619
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->isTrackingBlocked()Z
    move-result v1
    if-eqz v1, :L1
  :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    const/4 v2, 0
    cmpl-float v1, v1, v2
    if-lez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    cmpl-float v1, v0, v1
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekPending:Z
    if-nez v1, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-nez v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mPeekTouching:Z
    if-nez v1, :L1
  .line 626
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeight(F)V
  :L1
  .line 628
    return-void
.end method

.method public abstract resetViews()V
.end method

.method public setBar(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;)V
  .registers 2
  .prologue
  .line 704
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mBar:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
  .line 705
    return-void
.end method

.method public setExpandedFraction(F)V
  .registers 3
  .prologue
  .line 676
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeight(F)V
  .line 677
    return-void
.end method

.method public setExpandedHeight(F)V
  .registers 3
  .prologue
  .line 600
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionPixels()F
    move-result v0
    add-float/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeightInternal(F)V
  .line 601
    return-void
.end method

.method public setExpandedHeightInternal(F)V
  .registers 6
  .prologue
    const/4 v0, 0
  .line 631
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionAmount()F
    move-result v2
    sub-float/2addr v1, v2
  .line 632
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v2, :L3
  .line 633
    sub-float v2, p1, v1
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 634
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionPixels()F
    move-result v3
    cmpl-float v3, v3, v2
    if-eqz v3, :L0
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v3, :L0
  .line 635
    const/4 v3, 1
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setOverExpansion(FZ)V
  :L0
  .line 637
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getOverExpansionAmount()F
    move-result v3
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  :L1
  .line 645
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  .line 646
    const/high16 v2, 0x3f800000
    cmpl-float v3, v1, v0
    if-nez v3, :L4
  :L2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedFraction:F
  .line 649
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->onHeightUpdated(F)V
  .line 650
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyBarPanelExpansionChanged()V
  .line 651
    return-void
  :L3
  .line 639
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
  .line 640
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mOverExpandedBeforeFling:Z
    if-eqz v2, :L1
  .line 641
    sub-float v2, p1, v1
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    const/4 v3, 0
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setOverExpansion(FZ)V
    goto :L1
  :L4
  .line 648
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mExpandedHeight:F
    div-float/2addr v0, v1
    goto :L2
.end method

.method protected abstract setOverExpansion(FZ)V
.end method

.method public setTouchDisabled(Z)V
  .registers 2
  .prologue
  .line 202
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTouchDisabled:Z
  .line 203
    return-void
.end method

.method protected startUnlockHintAnimation()V
  .registers 2
  .prologue
  .line 816
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mTracking:Z
    if-eqz v0, :L1
  :L0
  .line 831
    return-void
  :L1
  .line 819
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->cancelPeek()V
  .line 820
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->notifyExpandingStarted()V
  .line 821
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
  .line 829
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->onUnlockHintStarted()V
  .line 830
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
    goto :L0
.end method
