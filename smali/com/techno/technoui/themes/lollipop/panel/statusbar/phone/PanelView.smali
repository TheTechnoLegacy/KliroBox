.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
.super Landroid/widget/FrameLayout;
.source "PanelView.java"

.field public final static DEBUG:Z

.field public final static TAG:Ljava/lang/String;

.field mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;

.field private mBounceInterpolator:Landroid/view/animation/Interpolator;

.field private mClosing:Z

.field private mCollapseAfterPeek:Z

.field private mDozingOnDown:Z

.field private mEdgeTapAreaWidth:I

.field private mExpandedFraction:F

.field protected mExpandedHeight:F

.field private mExpanding:Z

.field private mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;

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

.field protected mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;

.field private mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mOverExpandedBeforeFling:Z

.field private mPanelClosedOnDown:Z

.field private mPeekAnimator:Landroid/animation/ObjectAnimator;

.field private mPeekHeight:F

.field private mPeekPending:Z

.field private mPeekRunnable:Ljava/lang/Runnable;

.field private mPeekTouching:Z

.field private final mPostCollapseRunnable:Ljava/lang/Runnable;

.field protected mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;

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

.field private mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;

.field private mViewName:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 47
    const-class v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->TAG:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 178
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 58
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedFraction:F
  .line 59
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  .line 104
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
  .line 741
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingCollapseRunnable:Ljava/lang/Runnable;
  .line 945
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$11;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$11;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPostCollapseRunnable:Ljava/lang/Runnable;
  .line 179
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    const v1, 1058642330
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
  .line 180
    const v0, 17563661
  .line 181
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 182
    const v0, 17563662
  .line 183
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 184
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/BounceInterpolator;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/BounceInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBounceInterpolator:Landroid/view/animation/Interpolator;
  .line 185
    return-void
.end method

.method private abortAnimations()V
  .registers 2
  .prologue
  .line 812
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 813
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 814
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPostCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 815
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 816
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)Z
  .registers 2
  .prologue
  .line 45
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 1
  .prologue
  .line 45
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->runPeekAnimation()V
    return-void
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)Z
  .registers 2
  .prologue
  .line 45
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mCollapseAfterPeek:Z
    return v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)Z
  .registers 2
  .prologue
  .line 45
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mCollapseAfterPeek:Z
    return p1
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 1
  .prologue
  .line 45
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingFinished()V
    return-void
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)Z
  .registers 2
  .prologue
  .line 45
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInstantExpanding:Z
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 45
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimationPhase2(Ljava/lang/Runnable;)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)Landroid/view/animation/Interpolator;
  .registers 2
  .prologue
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBounceInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method private cancelHeightAnimator()V
  .registers 2
  .prologue
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 479
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 481
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->endClosing()V
  .line 482
    return-void
.end method

.method private createHeightAnimator(F)Landroid/animation/ValueAnimator;
  .registers 5
  .prologue
  .line 908
    const/4 v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    aput v2, v0, v1
    const/4 v1, 1
    aput p1, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 909
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$10;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$10;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 915
    return-object v0
.end method

.method private endClosing()V
  .registers 2
  .prologue
  .line 485
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
    if-eqz v0, :L0
  .line 486
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
  .line 487
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onClosingFinished()V
  :L0
  .line 489
    return-void
.end method

.method private getFalsingThreshold()I
  .registers 3
  .prologue
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
  .line 374
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUnlockFalsingThreshold:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
  :L1
  .line 373
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method private initVelocityTracker()V
  .registers 2
  .prologue
  .line 492
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    if-eqz v0, :L0
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->recycle()V
  :L0
  .line 495
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerFactory;->obtain(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
  .line 496
    return-void
.end method

.method private isBelowFalsingThreshold()Z
  .registers 2
  .prologue
  .line 535
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchAboveFalsingThreshold:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isFalsingThresholdNeeded()Z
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
  .line 50
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mViewName:Ljava/lang/String;
    if-eqz v0, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mViewName:Ljava/lang/String;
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
  .line 51
    return-void
  :L1
  .line 50
    const-string v0, ""
    goto :L0
.end method

.method private notifyBarPanelExpansionChanged()V
  .registers 5
  .prologue
  .line 919
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedFraction:F
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedFraction:F
    const/4 v3, 0
    cmpl-float v0, v0, v3
    if-gtz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    invoke-virtual { v1, p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->panelExpansionChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;FZ)V
  .line 921
    return-void
  :L2
  .line 919
    const/4 v0, 0
    goto :L1
.end method

.method private notifyExpandingFinished()V
  .registers 2
  .prologue
  .line 128
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
    if-eqz v0, :L0
  .line 129
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
  .line 130
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onExpandingFinished()V
  :L0
  .line 132
    return-void
.end method

.method private notifyExpandingStarted()V
  .registers 2
  .prologue
  .line 121
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
    if-nez v0, :L0
  .line 122
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onExpandingStarted()V
  :L0
  .line 125
    return-void
.end method

.method private onMiddleClicked()Z
  .registers 4
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 952
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v2
    packed-switch v2, :L4
  :L0
  .line 971
    return v0
  :L1
  .line 954
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mDozingOnDown:Z
    if-nez v2, :L0
  .line 955
    const/4 v2, 4
    invoke-static { v2, v1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/EventLogTags;->writeSysuiLockscreenGesture(III)V
  .line 958
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimation()V
    goto :L0
  :L2
  .line 962
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->goToKeyguard()V
    goto :L0
  :L3
  .line 968
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPostCollapseRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->post(Ljava/lang/Runnable;)Z
    move v0, v1
  .line 969
    goto :L0
  .line 952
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
  .line 142
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getPeekHeight()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekHeight:F
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
  :L0
  .line 175
    return-void
  :L1
  .line 147
    const-string v0, "expandedHeight"
    new-array v1, v4, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekHeight:F
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    const-wide/16 v2, 250
  .line 148
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 172
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingStarted()V
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 174
    iput-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
    goto :L0
.end method

.method private schedulePeek()V
  .registers 4
  .prologue
  .line 135
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
  .line 136
    invoke-static { }, Landroid/view/ViewConfiguration;->getTapTimeout()I
    move-result v0
    int-to-long v0, v0
  .line 137
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V
  .line 138
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyBarPanelExpansionChanged()V
  .line 139
    return-void
.end method

.method private startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
  .registers 8
  .prologue
    const-wide/16 v4, 250
  .line 848
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintDistance:F
    sub-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 849
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 850
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 851
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 852
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 870
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 871
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 872
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getIndicationView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintDistance:F
    neg-float v1, v1
  .line 873
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 874
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 875
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .line 876
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 886
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 887
    return-void
.end method

.method private startUnlockHintAnimationPhase2(Ljava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 893
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 894
    const-wide/16 v2, 450
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 895
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBounceInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 896
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$9;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$9;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 903
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 904
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 905
    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 199
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    sub-float/2addr v0, v1
  .line 200
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    sub-float/2addr v1, v2
  .line 201
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 202
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    if-eqz v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    invoke-interface { v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->addMovement(Landroid/view/MotionEvent;)V
  :L0
  .line 203
    neg-float v0, v0
    neg-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 204
    return-void
.end method

.method public cancelPeek()V
  .registers 2
  .prologue
  .line 760
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L0
  .line 761
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 763
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 764
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
  .line 768
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyBarPanelExpansionChanged()V
  .line 769
    return-void
.end method

.method public collapse(Z)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 720
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L2
  :L0
  .line 721
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mCollapseAfterPeek:Z
  .line 722
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-eqz v0, :L1
  .line 726
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 727
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 739
    return-void
  :L2
  .line 729
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isFullyCollapsed()Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
    if-nez v0, :L1
  .line 730
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 731
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
  .line 732
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingStarted()V
  .line 733
    if-eqz p1, :L3
  .line 734
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingCollapseRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 120
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L3
  .line 736
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fling(FZ)V
    goto :L1
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
  .registers 8
  .prologue
  .line 980
    const-string v1, "[PanelView(%s): expandedHeight=%f maxPanelHeight=%d closing=%s tracking=%s justPeeked=%s peekAnim=%s%s timeAnim=%s%s touchDisabled=%s]"
    const/16 v0, 11
    new-array v2, v0, [Ljava/lang/Object;
    const/4 v0, 0
  .line 983
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v0, 1
  .line 984
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getExpandedHeight()F
    move-result v3
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v0, 2
  .line 985
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v0
    const/4 v3, 3
  .line 986
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
    if-eqz v0, :L6
    const-string v0, "T"
  :L0
    aput-object v0, v2, v3
    const/4 v3, 4
  .line 987
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v0, :L7
    const-string v0, "T"
  :L1
    aput-object v0, v2, v3
    const/4 v3, 5
  .line 988
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
    if-eqz v0, :L8
    const-string v0, "T"
  :L2
    aput-object v0, v2, v3
    const/4 v0, 6
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    aput-object v3, v2, v0
    const/4 v3, 7
  .line 989
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->isStarted()Z
    move-result v0
    if-eqz v0, :L9
    const-string v0, " (started)"
  :L3
    aput-object v0, v2, v3
    const/16 v0, 8
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    aput-object v3, v2, v0
    const/16 v3, 9
  .line 990
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isStarted()Z
    move-result v0
    if-eqz v0, :L10
    const-string v0, " (started)"
  :L4
    aput-object v0, v2, v3
    const/16 v3, 10
  .line 991
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchDisabled:Z
    if-eqz v0, :L11
    const-string v0, "T"
  :L5
    aput-object v0, v2, v3
  .line 980
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
  .line 993
    return-void
  :L6
  .line 986
    const-string v0, "f"
    goto :L0
  :L7
  .line 987
    const-string v0, "f"
    goto :L1
  :L8
  .line 988
    const-string v0, "f"
    goto :L2
  :L9
  .line 989
    const-string v0, ""
    goto :L3
  :L10
  .line 990
    const-string v0, ""
    goto :L4
  :L11
  .line 991
    const-string v0, "f"
    goto :L5
.end method

.method public expand()V
  .registers 3
  .prologue
  .line 750
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isFullyCollapsed()Z
    move-result v0
    if-eqz v0, :L0
  .line 751
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->startOpeningPanel(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .line 752
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingStarted()V
  .line 753
    const/4 v0, 0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fling(FZ)V
  :L0
  .line 757
    return-void
.end method

.method protected fling(FZ)V
  .registers 12
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const/4 v6, 0
  .line 539
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 540
    if-eqz p2, :L5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v2
    int-to-float v3, v2
  :L0
  .line 545
    if-eqz p2, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fullyExpandedClearAllVisible()Z
    move-result v2
    if-eqz v2, :L6
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  .line 546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getClearAllHeight()I
    move-result v5
    sub-int/2addr v4, v5
    int-to-float v4, v4
    cmpg-float v2, v2, v4
    if-gez v2, :L6
  .line 547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isClearAllVisible()Z
    move-result v2
    if-nez v2, :L6
    move v7, v0
  :L1
  .line 548
    if-eqz v7, :L2
  .line 549
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getClearAllHeight()I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v3, v2
  :L2
  .line 551
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    cmpl-float v2, v3, v2
    if-eqz v2, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionAmount()F
    move-result v2
    cmpl-float v2, v2, v6
    if-lez v2, :L7
    if-eqz p2, :L7
  :L3
  .line 552
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingFinished()V
  :L4
  .line 597
    return-void
  :L5
    move v3, v6
  .line 540
    goto :L0
  :L6
    move v7, v1
  .line 547
    goto :L1
  :L7
  .line 555
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionAmount()F
    move-result v2
    cmpl-float v2, v2, v6
    if-lez v2, :L11
  :L8
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mOverExpandedBeforeFling:Z
  .line 556
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 557
    if-eqz p2, :L12
  .line 558
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isBelowFalsingThreshold()Z
    move-result v8
  .line 559
    if-eqz v8, :L13
    move v4, v6
  :L9
  .line 562
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getHeight()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->apply(Landroid/animation/Animator;FFFF)V
  .line 563
    if-eqz v8, :L10
  .line 564
    const-wide/16 v2, 350
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  :L10
  .line 576
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$3;
    invoke-direct { v0, p0, v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 595
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
  .line 596
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L4
  :L11
    move v0, v1
  .line 555
    goto :L8
  :L12
  .line 567
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  .line 568
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getHeight()I
    move-result v4
    int-to-float v5, v4
    move v4, p1
  .line 567
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->applyDismissing(Landroid/animation/Animator;FFFF)V
  .line 571
    cmpl-float v0, p1, v6
    if-nez v0, :L10
  .line 573
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->getDuration()J
    move-result-wide v2
    long-to-float v0, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getCannedFlingDurationFactor()F
    move-result v2
    mul-float/2addr v0, v2
    float-to-long v2, v0
  .line 572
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
  .line 524
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isBelowFalsingThreshold()Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 530
    return v0
  :L1
  .line 527
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getMinVelocityPxPerSecond()F
    move-result v3
    cmpg-float v2, v2, v3
    if-gez v2, :L2
  .line 528
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getExpandedFraction()F
    move-result v2
    const/high16 v3, 0x3f000000
    cmpl-float v2, v2, v3
    if-gtz v2, :L0
    move v0, v1
    goto :L0
  :L2
  .line 530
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
  .line 503
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    return v0
.end method

.method public getExpandedFraction()F
  .registers 2
  .prologue
  .line 695
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedFraction:F
    return v0
.end method

.method public getExpandedHeight()F
  .registers 2
  .prologue
  .line 691
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    return v0
.end method

.method protected abstract getMaxPanelHeight()I
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .prologue
  .line 606
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mViewName:Ljava/lang/String;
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
  .line 804
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->abortAnimations()V
  .line 805
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedFraction(F)V
  .line 806
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
    if-eqz v0, :L0
  .line 807
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingFinished()V
  :L0
  .line 809
    return-void
.end method

.method public instantExpand()V
  .registers 4
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 772
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInstantExpanding:Z
  .line 773
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
  .line 774
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->abortAnimations()V
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 776
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v0, :L0
  .line 777
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStopped(Z)V
  :L0
  .line 779
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpanding:Z
    if-eqz v0, :L1
  .line 780
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingFinished()V
  :L1
  .line 782
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setVisibility(I)V
  .line 786
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 800
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->requestLayout()V
  .line 801
    return-void
.end method

.method protected abstract isClearAllVisible()Z
.end method

.method public isCollapsing()Z
  .registers 2
  .prologue
  .line 707
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mClosing:Z
    return v0
.end method

.method protected abstract isDozing()Z
.end method

.method public isFullyCollapsed()Z
  .registers 3
  .prologue
  .line 703
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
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
  .line 699
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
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
  .line 499
    const/4 v0, 1
    return v0
.end method

.method public isTracking()Z
  .registers 2
  .prologue
  .line 711
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    return v0
.end method

.method protected abstract isTrackingBlocked()Z
.end method

.method protected loadDimens()V
  .registers 3
  .prologue
  .line 188
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
  .line 190
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlop:I
  .line 191
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->hint_move_distance:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintDistance:F
  .line 192
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->edge_tap_area_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mEdgeTapAreaWidth:I
  .line 193
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->unlock_falsing_threshold:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUnlockFalsingThreshold:I
  .line 194
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 601
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 602
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mViewName:Ljava/lang/String;
  .line 603
    return-void
.end method

.method protected onClosingFinished()V
  .registers 2
  .prologue
  .line 819
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->onClosingFinished()V
  .line 820
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 514
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 515
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->loadDimens()V
  .line 516
    return-void
.end method

.method protected abstract onEdgeClicked(Z)V
.end method

.method protected onEmptySpaceClick(F)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 929
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
    if-eqz v1, :L1
  :L0
  .line 941
    return v0
  :L1
  .line 932
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mEdgeTapAreaWidth:I
    int-to-float v1, v1
    cmpg-float v1, p1, v1
    if-gez v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 933
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    if-ne v1, v0, :L2
  .line 934
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onEdgeClicked(Z)V
    goto :L0
  :L2
  .line 936
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getWidth()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mEdgeTapAreaWidth:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    cmpl-float v1, p1, v1
    if-lez v1, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 937
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    if-ne v1, v0, :L3
  .line 938
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onEdgeClicked(Z)V
    goto :L0
  :L3
  .line 941
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onMiddleClicked()Z
    move-result v0
    goto :L0
.end method

.method protected onExpandingFinished()V
  .registers 2
  .prologue
  .line 113
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->endClosing()V
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->onExpandingFinished()V
  .line 115
    return-void
.end method

.method protected onExpandingStarted()V
  .registers 1
  .prologue
  .line 118
    return-void
.end method

.method protected onFinishInflate()V
  .registers 1
  .prologue
  .line 508
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 509
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->loadDimens()V
  .line 510
    return-void
.end method

.method protected abstract onHeightUpdated(F)V
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 394
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInstantExpanding:Z
    if-eqz v0, :L1
  :L0
  .line 469
    return v1
  :L1
  .line 406
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 407
    if-gez v0, :L2
  .line 409
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    move v0, v1
  :L2
  .line 411
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 412
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 413
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isScrolledToBottom()Z
    move-result v4
  .line 415
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v5
    sparse-switch v5, :L15
    goto :L0
  :L3
  .line 417
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->userActivity()V
  .line 418
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v4, :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
    if-eqz v4, :L5
  :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v4, :L5
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v4, :L6
  :L5
  .line 420
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 421
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 422
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
    move v1, v2
  .line 423
    goto :L0
  :L6
  .line 425
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
  .line 426
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
  .line 427
    invoke-virtual { p0, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isInContentBounds(FF)Z
    move-result v0
    if-nez v0, :L9
    move v0, v2
  :L7
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchStartedInEmptyArea:Z
  .line 428
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
  .line 429
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
  .line 430
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    const/4 v3, 0
    cmpl-float v0, v0, v3
    if-nez v0, :L10
  :L8
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPanelClosedOnDown:Z
  .line 431
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHasLayoutedSinceDown:Z
  .line 432
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
  .line 433
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchAboveFalsingThreshold:Z
  .line 434
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isDozing()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mDozingOnDown:Z
  .line 435
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->initVelocityTracker()V
  .line 436
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->trackMovement(Landroid/view/MotionEvent;)V
    goto :L0
  :L9
    move v0, v1
  .line 427
    goto :L7
  :L10
    move v2, v1
  .line 430
    goto :L8
  :L11
  .line 439
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
  .line 440
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    if-ne v3, v0, :L0
  .line 442
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    if-eq v3, v0, :L12
    move v2, v1
  :L12
  .line 443
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
  .line 444
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
  .line 445
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    goto/16 :L0
  :L13
  .line 450
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    sub-float v5, v0, v5
  .line 451
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 452
    if-nez v4, :L14
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchStartedInEmptyArea:Z
    if-eqz v4, :L0
  :L14
  .line 453
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlop:I
    neg-int v4, v4
    int-to-float v4, v4
    cmpg-float v4, v5, v4
    if-gez v4, :L0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
    sub-float v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    neg-float v4, v4
    cmpg-float v4, v5, v4
    if-gez v4, :L0
  .line 454
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 455
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
  .line 456
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
  .line 457
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
  .line 458
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
  .line 459
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
  .line 460
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStarted()V
    move v1, v2
  .line 461
    goto/16 :L0
  .line 415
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
  .line 616
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 617
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->requestPanelHeightUpdate()V
  .line 618
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHasLayoutedSinceDown:Z
  .line 619
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
    if-eqz v0, :L0
  .line 620
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->abortAnimations()V
  .line 621
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingVelocity:F
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fling(FZ)V
  .line 622
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
  :L0
  .line 624
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v7, 3
    const/4 v4, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 212
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInstantExpanding:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchDisabled:Z
    if-eqz v0, :L1
  :L0
  .line 369
    return v1
  :L1
  .line 225
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 226
    if-gez v0, :L2
  .line 228
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    move v0, v1
  :L2
  .line 230
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v6
  .line 231
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v5
  .line 233
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L4
  .line 234
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    cmpl-float v0, v0, v4
    if-nez v0, :L9
    move v0, v2
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mGestureWaitForTouchSlop:Z
  :L4
  .line 236
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->hasConflictingGestures()Z
    move-result v0
    if-nez v0, :L5
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mGestureWaitForTouchSlop:Z
    if-eqz v0, :L10
  :L5
    move v0, v2
  :L6
  .line 238
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L48
  :L7
  .line 369
    if-eqz v0, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v0, :L0
  :L8
    move v1, v2
    goto :L0
  :L9
    move v0, v1
  .line 234
    goto :L3
  :L10
    move v0, v1
  .line 236
    goto :L6
  :L11
  .line 240
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
  .line 241
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
  .line 242
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
  .line 243
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
  .line 244
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
  .line 245
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    cmpl-float v3, v3, v4
    if-nez v3, :L20
    move v3, v2
  :L12
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPanelClosedOnDown:Z
  .line 246
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHasLayoutedSinceDown:Z
  .line 247
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
  .line 248
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPanelClosedOnDown:Z
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekTouching:Z
  .line 249
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchAboveFalsingThreshold:Z
  .line 250
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isDozing()Z
    move-result v3
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mDozingOnDown:Z
  .line 251
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    if-nez v3, :L13
  .line 252
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->initVelocityTracker()V
  :L13
  .line 254
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 255
    if-eqz v0, :L15
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v3, :L14
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
    if-eqz v3, :L15
  :L14
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v3, :L15
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v3, :L19
  :L15
  .line 257
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 259
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-eqz v3, :L16
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
    if-eqz v3, :L17
  :L16
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v3, :L17
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v3, :L21
  :L17
    move v3, v2
  :L18
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
  .line 261
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStarted()V
  :L19
  .line 263
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    cmpl-float v3, v3, v4
    if-nez v3, :L7
  .line 264
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->schedulePeek()V
    goto :L7
  :L20
    move v3, v1
  .line 245
    goto :L12
  :L21
    move v3, v1
  .line 259
    goto :L18
  :L22
  .line 269
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v3
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
  .line 270
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
    if-ne v4, v3, :L7
  .line 272
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v4
    if-eq v4, v3, :L24
    move v3, v1
  :L23
  .line 273
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v4
  .line 274
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v5
  .line 275
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
  .line 276
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
  .line 277
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
  .line 278
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
    goto/16 :L7
  :L24
    move v3, v2
  .line 272
    goto :L23
  :L25
  .line 283
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    sub-float v3, v6, v3
  .line 287
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlop:I
    int-to-float v8, v8
    cmpl-float v7, v7, v8
    if-lez v7, :L28
  .line 288
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
    sub-float v8, v5, v8
    invoke-static { v8 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    cmpl-float v7, v7, v8
    if-gtz v7, :L26
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
    cmpl-float v7, v7, v4
    if-nez v7, :L28
  :L26
  .line 290
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
  .line 291
    if-eqz v0, :L28
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-nez v7, :L28
  .line 292
    iget-boolean v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
    if-nez v7, :L27
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
    cmpl-float v7, v7, v4
    if-eqz v7, :L27
  .line 293
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
  .line 294
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
  .line 295
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    move v3, v4
  :L27
  .line 298
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelHeightAnimator()V
  .line 299
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 300
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
  .line 301
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStarted()V
  :L28
  .line 304
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialOffsetOnTouch:F
    add-float/2addr v5, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
  .line 305
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekHeight:F
    cmpl-float v5, v4, v5
    if-lez v5, :L30
  .line 306
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v5, :L29
  .line 307
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v5 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L29
  .line 309
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
  :L30
  .line 311
    neg-float v3, v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getFalsingThreshold()I
    move-result v5
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-ltz v3, :L31
  .line 312
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchAboveFalsingThreshold:Z
  :L31
  .line 314
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mJustPeeked:Z
    if-nez v3, :L33
    if-eqz v0, :L32
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v3, :L33
  :L32
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isTrackingBlocked()Z
    move-result v3
    if-nez v3, :L33
  .line 315
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedHeightInternal(F)V
  :L33
  .line 318
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->trackMovement(Landroid/view/MotionEvent;)V
    goto/16 :L7
  :L34
  .line 323
    const/4 v3, -1
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTrackingPointer:I
  .line 324
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 325
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v3, :L35
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlopExceeded:Z
    if-nez v3, :L36
  :L35
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
    sub-float v3, v5, v3
  .line 326
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlop:I
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-gtz v3, :L36
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    sub-float v3, v6, v3
  .line 327
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchSlop:I
    int-to-float v5, v5
    cmpl-float v3, v3, v5
    if-gtz v3, :L36
  .line 328
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-ne v3, v7, :L46
  :L36
  .line 331
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    if-eqz v3, :L47
  .line 332
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    const/16 v4, 1000
    invoke-interface { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->computeCurrentVelocity(I)V
  .line 333
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    invoke-interface { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->getYVelocity()F
    move-result v5
  .line 334
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
  .line 335
    invoke-interface { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->getXVelocity()F
    move-result v3
    float-to-double v8, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    invoke-interface { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->getYVelocity()F
    move-result v3
    float-to-double v10, v3
  .line 334
    invoke-static { v8, v9, v10, v11 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v8
    double-to-float v4, v8
    move v3, v4
  :L37
  .line 337
    invoke-virtual { p0, v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->flingExpands(FF)Z
    move-result v3
    if-nez v3, :L38
  .line 338
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    if-ne v3, v7, :L44
  :L38
    move v3, v2
  :L39
  .line 339
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStopped(Z)V
  .line 340
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchAboveFalsingThreshold:Z
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 341
    invoke-virtual { v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isFalsingThresholdNeeded()Z
    move-result v7
    iget-object v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 342
    invoke-virtual { v8 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isScreenOnComingFromTouch()Z
    move-result v8
  .line 340
    invoke-static { v3, v4, v7, v8 }, Lcom/techno/technoui/themes/lollipop/panel/doze/DozeLog;->traceFling(ZZZZ)V
  .line 344
    if-nez v3, :L40
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v4
    if-ne v4, v2, :L40
  .line 345
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getDisplayDensity()F
    move-result v4
  .line 346
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchY:F
    sub-float/2addr v6, v7
    div-float/2addr v6, v4
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    float-to-int v6, v6
  .line 347
    div-float v4, v5, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    float-to-int v4, v4
  .line 348
    invoke-static { v2, v6, v4 }, Lcom/techno/technoui/themes/lollipop/panel/EventLogTags;->writeSysuiLockscreenGesture(III)V
  :L40
  .line 352
    invoke-virtual { p0, v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fling(FZ)V
  .line 353
    if-eqz v3, :L45
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPanelClosedOnDown:Z
    if-eqz v3, :L45
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHasLayoutedSinceDown:Z
    if-nez v3, :L45
    move v3, v2
  :L41
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
  .line 354
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingOnLayout:Z
    if-eqz v3, :L42
  .line 355
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mUpdateFlingVelocity:F
  :L42
  .line 362
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    if-eqz v3, :L43
  .line 363
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
    invoke-interface { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;->recycle()V
  .line 364
    const/4 v3, 0
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mVelocityTracker:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/VelocityTrackerInterface;
  :L43
  .line 366
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekTouching:Z
    goto/16 :L7
  :L44
    move v3, v1
  .line 338
    goto :L39
  :L45
    move v3, v1
  .line 353
    goto :L41
  :L46
  .line 358
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mInitialTouchX:F
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onEmptySpaceClick(F)Z
    move-result v3
  .line 359
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStopped(Z)V
    goto :L42
  :L47
    move v3, v4
    move v5, v4
    goto :L37
  .line 238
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
  .line 385
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->endClosing()V
  .line 386
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
  .line 387
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mCollapseAfterPeek:Z
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->onTrackingStarted(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .line 389
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingStarted()V
  .line 390
    return-void
.end method

.method protected onTrackingStopped(Z)V
  .registers 3
  .prologue
  .line 380
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    invoke-virtual { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->onTrackingStopped(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)V
  .line 382
    return-void
.end method

.method protected requestPanelHeightUpdate()V
  .registers 4
  .prologue
  .line 627
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
  .line 630
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->isTrackingBlocked()Z
    move-result v1
    if-eqz v1, :L1
  :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    const/4 v2, 0
    cmpl-float v1, v1, v2
    if-lez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    cmpl-float v1, v0, v1
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekPending:Z
    if-nez v1, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekAnimator:Landroid/animation/ObjectAnimator;
    if-nez v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mPeekTouching:Z
    if-nez v1, :L1
  .line 637
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedHeight(F)V
  :L1
  .line 639
    return-void
.end method

.method public abstract resetViews()V
.end method

.method public setBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;)V
  .registers 2
  .prologue
  .line 715
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
  .line 716
    return-void
.end method

.method public setExpandedFraction(F)V
  .registers 3
  .prologue
  .line 687
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedHeight(F)V
  .line 688
    return-void
.end method

.method public setExpandedHeight(F)V
  .registers 3
  .prologue
  .line 611
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionPixels()F
    move-result v0
    add-float/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedHeightInternal(F)V
  .line 612
    return-void
.end method

.method public setExpandedHeightInternal(F)V
  .registers 6
  .prologue
    const/4 v0, 0
  .line 642
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionAmount()F
    move-result v2
    sub-float/2addr v1, v2
  .line 643
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v2, :L3
  .line 644
    sub-float v2, p1, v1
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 645
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionPixels()F
    move-result v3
    cmpl-float v3, v3, v2
    if-eqz v3, :L0
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v3, :L0
  .line 646
    const/4 v3, 1
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setOverExpansion(FZ)V
  :L0
  .line 648
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->getOverExpansionAmount()F
    move-result v3
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  :L1
  .line 656
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  .line 657
    const/high16 v2, 0x3f800000
    cmpl-float v3, v1, v0
    if-nez v3, :L4
  :L2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedFraction:F
  .line 660
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onHeightUpdated(F)V
  .line 661
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyBarPanelExpansionChanged()V
  .line 662
    return-void
  :L3
  .line 650
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
  .line 651
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mOverExpandedBeforeFling:Z
    if-eqz v2, :L1
  .line 652
    sub-float v2, p1, v1
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    const/4 v3, 0
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setOverExpansion(FZ)V
    goto :L1
  :L4
  .line 659
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mExpandedHeight:F
    div-float/2addr v0, v1
    goto :L2
.end method

.method protected abstract setOverExpansion(FZ)V
.end method

.method public setTouchDisabled(Z)V
  .registers 2
  .prologue
  .line 207
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTouchDisabled:Z
  .line 208
    return-void
.end method

.method protected startUnlockHintAnimation()V
  .registers 2
  .prologue
  .line 827
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHeightAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mTracking:Z
    if-eqz v0, :L1
  :L0
  .line 842
    return-void
  :L1
  .line 830
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->cancelPeek()V
  .line 831
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->notifyExpandingStarted()V
  .line 832
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
  .line 840
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onUnlockHintStarted()V
  .line 841
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
    goto :L0
.end method
