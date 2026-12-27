.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
.super Ljava/lang/Object;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
  }
.end annotation

.field private final static BACKGROUND_RADIUS_SCALE_FACTOR:F = 0.15F

.field private final static HINT_CIRCLE_OPEN_DURATION:I = 500

.field public final static HINT_PHASE1_DURATION:J = 200L

.field private final static HINT_PHASE2_DURATION:J = 350L

.field public final static SWIPE_RESTING_ALPHA_AMOUNT:F = 0.5F

.field private mAnimationEndRunnable:Ljava/lang/Runnable;

.field private mAppearInterpolator:Landroid/view/animation/Interpolator;

.field private mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;

.field private mCenterIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private final mContext:Landroid/content/Context;

.field private mDisappearInterpolator:Landroid/view/animation/Interpolator;

.field private mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;

.field private mFlingEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private mHintGrowAmount:I

.field private mInitialTouchX:F

.field private mInitialTouchY:F

.field private mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private mMinBackgroundRadius:I

.field private mMinFlingVelocity:I

.field private mMinTranslationAmount:I

.field private mMotionCancelled:Z

.field private mMotionPerformedByUser:Z

.field private mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.field private mSwipeAnimator:Landroid/animation/Animator;

.field private mSwipingInProgress:Z

.field private mTouchSlop:I

.field private mTranslation:F

.field private mTranslationOnDown:F

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;Landroid/content/Context;)V
  .registers 9
  .prologue
    const/high16 v3, 0x3f000000
    const/4 v2, 0
    const/4 v4, 0
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mFlingEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 72
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mAnimationEndRunnable:Ljava/lang/Runnable;
  .line 80
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
  .line 81
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
  .line 82
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initIcons()V
  .line 83
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v5, v4
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 84
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCenterIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v5, v4
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 85
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v5, v4
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 86
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initDimens()V
  .line 87
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Landroid/animation/Animator;)Landroid/animation/Animator;
  .registers 2
  .prologue
  .line 34
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
    return-object p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Z)V
  .registers 2
  .prologue
  .line 34
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->setSwipingInProgress(Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
  .registers 2
  .prologue
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;ZLjava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 34
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startUnlockHintAnimationPhase2(ZLjava/lang/Runnable;)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;F)F
  .registers 3
  .prologue
  .line 34
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getTranslationFromRadius(F)F
    move-result v0
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;F)F
  .registers 2
  .prologue
  .line 34
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)V
  .registers 3
  .prologue
  .line 34
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIconsFromRadius(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)V
    return-void
.end method

.method private cancelAnimation()V
  .registers 2
  .prologue
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
    if-eqz v0, :L0
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  :L0
  .line 278
    return-void
.end method

.method private endMotion(Landroid/view/MotionEvent;Z)V
  .registers 4
  .prologue
  .line 170
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipingInProgress:Z
    if-eqz v0, :L0
  .line 171
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->flingWithCurrentVelocity(Z)V
  :L0
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 175
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L1
  .line 177
    return-void
.end method

.method private fling(FZ)V
  .registers 10
  .prologue
    const/4 v3, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 303
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    cmpg-float v0, v0, v1
    if-gez v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getPageWidth()F
    move-result v0
    neg-float v0, v0
  :L0
  .line 304
    if-eqz p2, :L1
    move v0, v1
  :L1
  .line 306
    const/4 v4, 2
    new-array v4, v4, [F
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    aput v5, v4, v3
    aput v0, v4, v2
    invoke-static { v4 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v4
  .line 307
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    invoke-virtual { v5, v4, v6, v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->apply(Landroid/animation/Animator;FFF)V
  .line 308
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$6;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)V
    invoke-virtual { v4, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 314
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mFlingEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v4, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 315
    if-nez p2, :L6
  .line 316
    const/high16 v0, 0x3ec00000
    mul-float/2addr v0, p1
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mAnimationEndRunnable:Ljava/lang/Runnable;
    invoke-direct { p0, v0, v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startFinishingCircleAnimation(FLjava/lang/Runnable;)V
  .line 317
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    cmpg-float v0, v0, v1
    if-gez v0, :L5
    move v0, v2
  :L2
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    invoke-interface { v5, v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->onAnimationToSideStarted(ZFF)V
  :L3
  .line 321
    invoke-virtual { v4 }, Landroid/animation/ValueAnimator;->start()V
  .line 322
    iput-object v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
  .line 323
    return-void
  :L4
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getPageWidth()F
    move-result v0
    goto :L0
  :L5
    move v0, v3
  .line 317
    goto :L2
  :L6
  .line 319
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->reset(Z)V
    goto :L3
.end method

.method private flingWithCurrentVelocity(Z)V
  .registers 10
  .prologue
    const/4 v3, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 281
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getCurrentVelocity()F
    move-result v4
  .line 284
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->isBelowFalsingThreshold()Z
    move-result v6
  .line 287
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    mul-float/2addr v0, v4
    cmpg-float v0, v0, v3
    if-gez v0, :L5
    move v0, v1
  :L0
  .line 288
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinFlingVelocity:I
    int-to-float v7, v7
    cmpl-float v5, v5, v7
    if-lez v5, :L6
    if-eqz v0, :L6
    move v5, v1
  :L1
    or-int/2addr v5, v6
  .line 289
    xor-int/2addr v0, v5
    if-eqz v0, :L7
    move v0, v3
  :L2
  .line 290
    if-nez v5, :L3
    if-eqz p1, :L4
  :L3
    move v2, v1
  :L4
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->fling(FZ)V
  .line 291
    return-void
  :L5
    move v0, v2
  .line 287
    goto :L0
  :L6
    move v5, v2
  .line 288
    goto :L1
  :L7
    move v0, v4
  .line 289
    goto :L2
.end method

.method private getAnimatorToRadius(ZI)Landroid/animation/ValueAnimator;
  .registers 7
  .prologue
  .line 259
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L0
  .line 260
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getCircleRadius()F
    move-result v3
    aput v3, v1, v2
    const/4 v2, 1
    int-to-float v3, p2
    aput v3, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 261
    new-instance v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;
    invoke-direct { v2, p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$5;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Z)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 271
    return-object v1
  :L1
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L0
.end method

.method private getCurrentVelocity()F
  .registers 3
  .prologue
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 431
    const/4 v0, 0
  :L0
  .line 434
    return v0
  :L1
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
    goto :L0
.end method

.method private getMinTranslationAmount()I
  .registers 3
  .prologue
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getAffordanceFalsingFactor()F
    move-result v0
  .line 299
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinTranslationAmount:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getRadiusFromTranslation(F)F
  .registers 4
  .prologue
  .line 386
    const v0, 1041865114
    mul-float/2addr v0, p1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinBackgroundRadius:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    return v0
.end method

.method private getScale(F)F
  .registers 4
  .prologue
  .line 411
    const/high16 v0, 0x3f000000
    div-float v0, p1, v0
    const v1, 1045220557
    mul-float/2addr v0, v1
    const v1, 1061997773
    add-float/2addr v0, v1
  .line 413
    const/high16 v1, 0x3fc00000
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method private getTranslationFromRadius(F)F
  .registers 4
  .prologue
  .line 381
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinBackgroundRadius:I
    int-to-float v0, v0
    sub-float v0, p1, v0
    const v1, 1041865114
    div-float/2addr v0, v1
  .line 382
    const/4 v1, 0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
.end method

.method private initDimens()V
  .registers 4
  .prologue
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 91
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTouchSlop:I
  .line 92
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinFlingVelocity:I
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "keyguard_min_swipe_amount"
  .line 94
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
  .line 93
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinTranslationAmount:I
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "keyguard_affordance_min_background_radius"
  .line 96
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
  .line 95
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinBackgroundRadius:I
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
  .line 98
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "hint_grow_amount_sideways"
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mHintGrowAmount:I
  .line 99
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    const v2, 1053609165
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    const v1, 17563662
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mContext:Landroid/content/Context;
    const v1, 17563663
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
  .line 104
    return-void
.end method

.method private initIcons()V
  .registers 3
  .prologue
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getLeftIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setIsLeft(Z)V
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getCenterIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCenterIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getRightIcon()Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setIsLeft(Z)V
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getLeftPreview()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setPreviewView(Landroid/view/View;)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->getRightPreview()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setPreviewView(Landroid/view/View;)V
  .line 114
    return-void
.end method

.method private initVelocityTracker()V
  .registers 2
  .prologue
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  :L0
  .line 426
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 427
    return-void
.end method

.method private isBelowFalsingThreshold()Z
  .registers 4
  .prologue
  .line 294
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslationOnDown:F
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getMinTranslationAmount()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    cmpg-float v0, v0, v1
    if-gez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private leftSwipePossible()Z
  .registers 2
  .prologue
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getVisibility()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private rightSwipePossible()Z
  .registers 2
  .prologue
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getVisibility()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private setSwipingInProgress(Z)V
  .registers 3
  .prologue
  .line 180
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipingInProgress:Z
  .line 181
    if-eqz p1, :L0
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCallback:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$Callback;->onSwipingStarted()V
  :L0
  .line 184
    return-void
.end method

.method private setTranslation(FZZ)V
  .registers 15
  .prologue
    const/4 v5, 1
    const/4 v4, 0
    const/4 v10, 0
  .line 331
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->rightSwipePossible()Z
    move-result v0
    if-eqz v0, :L11
  :L0
  .line 332
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->leftSwipePossible()Z
    move-result v0
    if-eqz v0, :L12
  :L1
  .line 333
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 334
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslationOnDown:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getMinTranslationAmount()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    cmpl-float v0, v2, v0
    if-gtz v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionPerformedByUser:Z
    if-eqz v0, :L3
  :L2
  .line 336
    iput-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionPerformedByUser:Z
  :L3
  .line 338
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    cmpl-float v0, p1, v0
    if-nez v0, :L4
    if-eqz p2, :L10
  :L4
  .line 339
    cmpl-float v0, p1, v10
    if-lez v0, :L13
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L5
  .line 340
    cmpl-float v0, p1, v10
    if-lez v0, :L14
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v6, v0
  :L6
  .line 341
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getMinTranslationAmount()I
    move-result v0
    int-to-float v0, v0
    div-float v0, v2, v0
  .line 344
    const/high16 v3, 0x3f000000
    const/high16 v7, 0x3f800000
    sub-float/2addr v7, v0
    mul-float/2addr v3, v7
  .line 345
    invoke-static { v10, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v9
  .line 348
    add-float v3, v9, v0
  .line 350
    if-eqz p2, :L15
    if-eqz p3, :L15
    move v7, v5
  :L7
  .line 351
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getRadiusFromTranslation(F)F
    move-result v2
  .line 352
    if-eqz p2, :L16
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->isBelowFalsingThreshold()Z
    move-result v0
    if-eqz v0, :L16
    move v8, v5
  :L8
  .line 353
    if-nez p2, :L17
    move-object v0, p0
    move v5, v4
  .line 354
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  :L9
    move-object v0, p0
    move-object v1, v6
    move v2, v10
    move v3, v9
    move v4, v7
    move v5, v8
  .line 358
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 359
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCenterIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v2, v10
    move v3, v9
    move v4, v7
    move v5, v8
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 361
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
  :L10
  .line 363
    return-void
  :L11
  .line 331
    invoke-static { v10, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    goto :L0
  :L12
  .line 332
    invoke-static { v10, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    goto :L1
  :L13
  .line 339
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L5
  :L14
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v6, v0
    goto :L6
  :L15
    move v7, v4
  .line 350
    goto :L7
  :L16
    move v8, v4
  .line 352
    goto :L8
  :L17
    move-object v0, p0
    move v2, v10
    move v3, v9
    move v4, v7
    move v5, v8
  .line 356
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
    goto :L9
.end method

.method private startFinishingCircleAnimation(FLjava/lang/Runnable;)V
  .registers 5
  .prologue
  .line 326
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L0
  .line 327
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->finishAnimation(FLjava/lang/Runnable;)V
  .line 328
    return-void
  :L1
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L0
.end method

.method private startHintAnimationPhase1(ZLjava/lang/Runnable;)V
  .registers 7
  .prologue
  .line 204
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L0
  .line 205
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->showArrow(Z)V
  .line 206
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mHintGrowAmount:I
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getAnimatorToRadius(ZI)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 207
    new-instance v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;
    invoke-direct { v2, p0, p2, v0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$3;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Ljava/lang/Runnable;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Z)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 227
    const-wide/16 v2, 200
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 228
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
  .line 229
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
  .line 230
    return-void
  :L1
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L0
.end method

.method private startUnlockHintAnimationPhase2(ZLjava/lang/Runnable;)V
  .registers 7
  .prologue
  .line 236
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L0
  .line 237
    const/4 v1, 0
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getAnimatorToRadius(ZI)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 238
    new-instance v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;
    invoke-direct { v2, p0, v0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$4;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Ljava/lang/Runnable;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 252
    const-wide/16 v2, 350
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 253
    const-wide/16 v2, 500
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  .line 254
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
  .line 255
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
  .line 256
    return-void
  :L1
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L0
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L0
  .line 420
    return-void
.end method

.method private updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .registers 7
  .prologue
  .line 396
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getVisibility()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 401
    return-void
  :L1
  .line 399
    invoke-virtual { p1, p2, p5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadius(FZ)V
  .line 400
    invoke-direct { p0, p1, p3, p4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIconAlpha(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FZ)V
    goto :L0
.end method

.method private updateIconAlpha(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FZ)V
  .registers 6
  .prologue
  .line 404
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->getScale(F)F
    move-result v0
  .line 405
    const/high16 v1, 0x3f800000
    invoke-static { v1, p2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 406
    invoke-virtual { p1, v1, p3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZ)V
  .line 407
    invoke-virtual { p1, v0, p3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZ)V
  .line 408
    return-void
.end method

.method private updateIconsFromRadius(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 366
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMinBackgroundRadius:I
    int-to-float v0, v0
    div-float v0, p2, v0
  .line 369
    const/high16 v1, 0x3f000000
    const/high16 v2, 0x3f800000
    sub-float/2addr v2, v0
    mul-float/2addr v1, v2
  .line 370
    const/4 v2, 0
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 373
    add-float v2, v1, v0
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    if-ne p1, v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
  :L0
  .line 375
    invoke-direct { p0, p1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIconAlpha(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FZ)V
  .line 376
    invoke-direct { p0, v0, v1, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIconAlpha(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FZ)V
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mCenterIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-direct { p0, v0, v1, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIconAlpha(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FZ)V
  .line 378
    return-void
  :L1
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    goto :L0
.end method

.method public animateHideLeftRightIcon()V
  .registers 7
  .prologue
    const/4 v4, 1
    const/4 v5, 0
    const/4 v2, 0
  .line 390
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mRightIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v3, v2
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 391
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mLeftIcon:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    move-object v0, p0
    move v3, v2
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->updateIcon(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;FFZZ)V
  .line 392
    return-void
.end method

.method public onConfigurationChanged()V
  .registers 1
  .prologue
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initDimens()V
  .line 439
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initIcons()V
  .line 440
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 195
    const/4 v0, 0
    return v0
.end method

.method public onRtlPropertiesChanged()V
  .registers 1
  .prologue
  .line 443
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initIcons()V
  .line 444
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 117
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionCancelled:Z
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 166
    return v2
  :L1
  .line 120
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
  .line 121
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
  .line 124
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
    packed-switch v4, :L14
  :L2
    move v2, v1
  .line 166
    goto :L0
  :L3
  .line 126
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipingInProgress:Z
    if-eqz v4, :L4
  .line 127
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->cancelAnimation()V
  :L4
  .line 129
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchY:F
  .line 130
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchX:F
  .line 131
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslationOnDown:F
  .line 132
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->initVelocityTracker()V
  .line 133
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 134
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionPerformedByUser:Z
  .line 135
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionCancelled:Z
    goto :L2
  :L5
  .line 138
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mMotionCancelled:Z
  .line 139
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->endMotion(Landroid/view/MotionEvent;Z)V
    goto :L2
  :L6
  .line 142
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchX:F
    sub-float v4, v3, v4
  .line 143
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 144
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->leftSwipePossible()Z
    move-result v5
    if-eqz v5, :L7
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTouchSlop:I
    int-to-float v5, v5
    cmpl-float v5, v4, v5
    if-gtz v5, :L8
  :L7
  .line 145
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->rightSwipePossible()Z
    move-result v5
    if-eqz v5, :L9
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTouchSlop:I
    neg-int v5, v5
    int-to-float v5, v5
    cmpg-float v5, v4, v5
    if-gez v5, :L9
  :L8
  .line 146
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchY:F
    sub-float v5, v0, v5
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v4, v4, v5
    if-lez v4, :L9
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipingInProgress:Z
    if-nez v4, :L9
  .line 148
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->cancelAnimation()V
  .line 149
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchY:F
  .line 150
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchX:F
  .line 151
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslation:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslationOnDown:F
  .line 152
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->setSwipingInProgress(Z)V
  :L9
  .line 154
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipingInProgress:Z
    if-eqz v0, :L2
  .line 155
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mTranslationOnDown:F
    add-float/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mInitialTouchX:F
    sub-float/2addr v0, v3
    invoke-direct { p0, v0, v2, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->setTranslation(FZZ)V
    goto :L2
  :L10
    move v0, v1
  :L11
  .line 162
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->trackMovement(Landroid/view/MotionEvent;)V
  .line 163
    if-nez v0, :L12
    move v2, v1
  :L12
    invoke-direct { p0, p1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->endMotion(Landroid/view/MotionEvent;Z)V
    goto :L2
  :L13
    move v0, v2
    goto :L11
  .line 124
  :L14
  .packed-switch 0
    :L3
    :L10
    :L6
    :L13
    :L2
    :L5
  .end packed-switch
.end method

.method public reset(Z)V
  .registers 4
  .prologue
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
    if-eqz v0, :L0
  .line 448
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->mSwipeAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  :L0
  .line 450
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->setTranslation(FZZ)V
  .line 451
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->setSwipingInProgress(Z)V
  .line 452
    return-void
.end method

.method public startHintAnimation(ZLjava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 200
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->startHintAnimationPhase1(ZLjava/lang/Runnable;)V
  .line 201
    return-void
.end method
