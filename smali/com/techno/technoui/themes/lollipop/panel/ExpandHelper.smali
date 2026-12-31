.class public Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/Gefingerpoken;
.source "ExpandHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;,
    Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
  }
.end annotation

.field private final static BLINDS:I = 1

.field protected final static DEBUG:Z = false

.field protected final static DEBUG_SCALE:Z = false

.field private final static EXPAND_DURATION:F = 0.3F

.field private final static GLOW_BASE:F = 0.5F

.field private final static NONE:I = 0

.field private final static PULL:I = 2

.field private final static STRETCH:I = 4

.field private final static STRETCH_INTERVAL:F = 2.0F

.field private final static TAG:Ljava/lang/String; = "ExpandHelper"

.field private final static USE_DRAG:Z = true

.field private final static USE_SPAN:Z = true

.field private final static VIBRATION_ATTRIBUTES:Landroid/media/AudioAttributes;

.field private mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;

.field private mContext:Landroid/content/Context;

.field private mCurrentHeight:F

.field private mEnabled:Z

.field private mEventSource:Landroid/view/View;

.field private mExpanding:Z

.field private mExpansionStyle:I

.field private mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;

.field private mGravity:I

.field private mHasPopped:Z

.field private mInitialTouchFocusY:F

.field private mInitialTouchSpan:F

.field private mInitialTouchY:F

.field private mLargeSize:I

.field private mLastFocusY:F

.field private mLastMotionY:F

.field private mLastSpanY:F

.field private mMaximumStretch:F

.field private mNaturalHeight:F

.field private mOldHeight:F

.field private mOnlyMovements:Z

.field private mPopDuration:I

.field private mPullGestureMinXSpan:F

.field private mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.field private mSGD:Landroid/view/ScaleGestureDetector;

.field private mScaleAnimation:Landroid/animation/ObjectAnimator;

.field private mScaleGestureListener:Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

.field private mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;

.field private mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;

.field private mSmallSize:I

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mVibrator:Landroid/os/Vibrator;

.field private mWatchingForPull:Z

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 72
    new-instance v0, Landroid/media/AudioAttributes$Builder;
    invoke-direct { v0 }, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/4 v1, 4
  .line 73
    invoke-virtual { v0, v1 }, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v0
    const/16 v1, 13
  .line 74
    invoke-virtual { v0, v1 }, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    move-result-object v0
  .line 75
    invoke-virtual { v0 }, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->VIBRATION_ATTRIBUTES:Landroid/media/AudioAttributes;
  .line 72
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;II)V
  .registers 10
  .prologue
    const/4 v2, 1
    const/4 v4, 0
  .line 169
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 85
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpansionStyle:I
  .line 105
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEnabled:Z
  .line 120
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleGestureListener:Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
  .line 170
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
  .line 171
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mMaximumStretch:F
  .line 172
    iput p4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLargeSize:I
  .line 173
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
  .line 174
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
  .line 175
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;-><init>(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
  .line 176
    const/16 v0, 48
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mGravity:I
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    const-string v1, "height"
    new-array v2, v2, [F
    const/4 v3, 0
    aput v3, v2, v4
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$integer;->blinds_pop_duration_ms:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mPopDuration:I
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->pull_span_min:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mPullGestureMinXSpan:F
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 182
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mTouchSlop:I
  .line 184
    new-instance v0, Landroid/view/ScaleGestureDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleGestureListener:Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
    invoke-direct { v0, p1, v1 }, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
  .line 185
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    const v1, 1050253722
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
  .line 186
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
  .registers 4
  .prologue
  .line 41
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->startExpanding(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
    move-result v0
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Z
  .registers 2
  .prologue
  .line 41
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    return v0
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;F)F
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCurrentHeight:F
    return p1
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    return-object v0
.end method

.method private clamp(F)F
  .registers 3
  .prologue
  .line 206
  .line 207
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
    cmpg-float v0, p1, v0
    if-gez v0, :L2
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float p1, v0
  :L0
  .line 208
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    cmpl-float v0, p1, v0
    if-lez v0, :L1
    iget p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
  :L1
  .line 209
    return p1
  :L2
  .line 207
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLargeSize:I
    int-to-float v0, v0
    cmpl-float v0, p1, v0
    if-lez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLargeSize:I
    int-to-float p1, v0
    goto :L0
.end method

.method private clearView()V
  .registers 2
  .prologue
  .line 574
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 575
    return-void
.end method

.method private findView(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 6
  .prologue
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEventSource:Landroid/view/View;
    if-eqz v0, :L1
  .line 215
    const/4 v0, 2
    new-array v0, v0, [I
  .line 216
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEventSource:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 217
    const/4 v1, 0
    aget v1, v0, v1
    int-to-float v1, v1
    add-float/2addr v1, p1
  .line 218
    const/4 v2, 1
    aget v0, v0, v2
    int-to-float v0, v0
    add-float/2addr v0, p2
  .line 219
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->getChildAtRawPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
  :L0
  .line 223
    return-object v0
  :L1
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    goto :L0
.end method

.method private finishExpanding(ZF)V
  .registers 10
  .prologue
    const/4 v2, 1
    const/4 v3, 0
  .line 528
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-nez v0, :L1
  :L0
  .line 571
    return-void
  :L1
  .line 532
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->getHeight()F
    move-result v4
  .line 533
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->getHeight()F
  .line 535
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOldHeight:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-nez v0, :L8
    move v0, v2
  :L2
  .line 536
    if-eqz v0, :L10
  .line 537
    if-nez p1, :L3
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
    cmpl-float v0, v4, v0
    if-lez v0, :L9
  :L3
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
  :L4
  .line 541
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v1
    if-eqz v1, :L5
  .line 542
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L5
  .line 544
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    cmpl-float v1, v0, v1
    if-nez v1, :L13
    move v1, v2
  :L6
    invoke-interface { v5, v6, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->setUserExpandedChild(Landroid/view/View;Z)V
  .line 545
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->expansionStateChanged(Z)V
  .line 546
    cmpl-float v1, v0, v4
    if-eqz v1, :L14
  .line 547
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    new-array v2, v2, [F
    aput v0, v2, v3
    invoke-virtual { v1, v2 }, Landroid/animation/ObjectAnimator;->setFloatValues([F)V
  .line 548
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->setupStartValues()V
  .line 549
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 550
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    new-instance v5, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;
    invoke-direct { v5, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;Landroid/view/View;)V
    invoke-virtual { v2, v5 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 557
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1, v2, v4, v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->apply(Landroid/animation/Animator;FFF)V
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L7
  .line 563
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
  .line 564
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpansionStyle:I
    goto :L0
  :L8
    move v0, v3
  .line 535
    goto :L2
  :L9
  .line 537
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
    goto :L4
  :L10
  .line 539
    if-nez p1, :L11
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    cmpg-float v0, v4, v0
    if-gez v0, :L12
  :L11
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v0, v0
    goto :L4
  :L12
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    goto :L4
  :L13
    move v1, v3
  .line 544
    goto :L6
  :L14
  .line 560
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-interface { v0, v1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->setUserLockedChild(Landroid/view/View;Z)V
    goto :L7
.end method

.method private getCurrentVelocity()F
  .registers 3
  .prologue
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
  :L0
  .line 377
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private isEnabled()Z
  .registers 2
  .prologue
  .line 386
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEnabled:Z
    return v0
.end method

.method private isFullyExpanded(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)Z
  .registers 4
  .prologue
  .line 390
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getIntrinsicHeight()I
    move-result v0
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getMaxHeight()I
    move-result v1
    if-ne v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private isInside(Landroid/view/View;FF)Z
  .registers 10
  .prologue
    const/4 v4, 2
    const/4 v5, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 229
    if-nez p1, :L1
  :L0
  .line 247
    return v2
  :L1
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEventSource:Landroid/view/View;
    if-eqz v0, :L2
  .line 234
    new-array v0, v4, [I
  .line 235
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEventSource:Landroid/view/View;
    invoke-virtual { v3, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 236
    aget v3, v0, v2
    int-to-float v3, v3
    add-float/2addr p2, v3
  .line 237
    aget v0, v0, v1
    int-to-float v0, v0
    add-float/2addr p3, v0
  :L2
  .line 240
    new-array v0, v4, [I
  .line 241
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 242
    aget v3, v0, v2
    int-to-float v3, v3
    sub-float v3, p2, v3
  .line 243
    aget v0, v0, v1
    int-to-float v0, v0
    sub-float v4, p3, v0
  .line 246
    cmpl-float v0, v3, v5
    if-lez v0, :L8
    cmpl-float v0, v4, v5
    if-lez v0, :L8
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, v3, v0
    if-gez v0, :L6
    move v0, v1
  :L3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v3
    int-to-float v3, v3
    cmpg-float v3, v4, v3
    if-gez v3, :L7
    move v3, v1
  :L4
    and-int/2addr v0, v3
    if-eqz v0, :L8
  :L5
    move v2, v1
  .line 247
    goto :L0
  :L6
    move v0, v2
  .line 246
    goto :L3
  :L7
    move v3, v2
    goto :L4
  :L8
    move v1, v2
    goto :L5
.end method

.method private maybeRecycleVelocityTracker(Landroid/view/MotionEvent;)V
  .registers 4
  .prologue
  .line 365
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 3
    if-eq v0, v1, :L0
  .line 366
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  :L0
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 368
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L1
  .line 370
    return-void
.end method

.method private startExpanding(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
  .registers 6
  .prologue
    const/4 v0, 1
  .line 501
    instance-of v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-nez v1, :L1
  .line 502
    const/4 v0, 0
  :L0
  .line 524
    return v0
  :L1
  .line 504
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpansionStyle:I
  .line 505
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eq p1, v1, :L0
  :L2
  .line 508
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
  .line 509
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->expansionStateChanged(Z)V
  .line 511
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v1, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->setUserLockedChild(Landroid/view/View;Z)V
  .line 512
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->setView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 513
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->getHeight()F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOldHeight:F
  .line 514
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOldHeight:F
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCurrentHeight:F
  .line 515
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->canChildBeExpanded(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :L3
  .line 517
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLargeSize:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->getNaturalHeight(I)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    goto :L0
  :L3
  .line 520
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOldHeight:F
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    goto :L0
.end method

.method private trackVelocity(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 343
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 344
    packed-switch v0, :L6
  :L0
  .line 362
    return-void
  :L1
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L3
  .line 347
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L2
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    goto :L0
  :L3
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
    goto :L2
  :L4
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L5
  .line 355
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L5
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    goto :L0
  .line 344
  :L6
  .packed-switch 0
    :L1
    :L0
    :L4
  .end packed-switch
.end method

.method private updateExpansion()V
  .registers 6
  .prologue
    const/high16 v1, 0x3f800000
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchSpan:F
    sub-float/2addr v0, v2
  .line 192
    mul-float v2, v0, v1
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchFocusY:F
    sub-float/2addr v0, v3
  .line 194
    mul-float v3, v0, v1
  .line 195
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mGravity:I
    const/16 v4, 80
    if-ne v0, v4, :L1
    const/high16 v0, 0xbf800000
  :L0
    mul-float/2addr v0, v3
  .line 196
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    add-float/2addr v3, v4
    add-float/2addr v1, v3
  .line 197
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    mul-float/2addr v0, v3
    div-float/2addr v0, v1
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    mul-float/2addr v2, v3
    div-float v1, v2, v1
    add-float/2addr v0, v1
  .line 198
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOldHeight:F
    add-float/2addr v0, v1
  .line 199
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->clamp(F)F
    move-result v0
  .line 200
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->setHeight(F)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastFocusY:F
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastSpanY:F
  .line 203
    return-void
  :L1
    move v0, v1
  .line 195
    goto :L0
.end method

.method private declared-synchronized vibrate(J)V
  .catchall { :L0 .. :L2 } :L3
  .registers 6
  .prologue
  .line 604
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 605
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
    const-string v1, "vibrator"
  .line 606
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVibrator:Landroid/os/Vibrator;
  :L1
  .line 608
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mVibrator:Landroid/os/Vibrator;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->VIBRATION_ATTRIBUTES:Landroid/media/AudioAttributes;
    invoke-virtual { v0, p1, p2, v1 }, Landroid/os/Vibrator;->vibrate(JLandroid/media/AudioAttributes;)V
  :L2
  .line 609
    monitor-exit p0
    return-void
  :L3
  .line 604
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method public cancel()V
  .registers 4
  .prologue
  .line 581
    const/4 v0, 1
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->finishExpanding(ZF)V
  .line 582
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->clearView()V
  .line 585
    new-instance v0, Landroid/view/ScaleGestureDetector;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mContext:Landroid/content/Context;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaleGestureListener:Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
    invoke-direct { v0, v1, v2 }, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
  .line 586
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v6, 2
    const/4 v0, 1
    const/4 v1, 0
  .line 264
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isEnabled()Z
    move-result v2
    if-nez v2, :L1
    move v0, v1
  :L0
  .line 338
    return v0
  :L1
  .line 267
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->trackVelocity(Landroid/view/MotionEvent;)V
  .line 268
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 275
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3, p1 }, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 276
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3 }, Landroid/view/ScaleGestureDetector;->getFocusX()F
    move-result v3
    float-to-int v3, v3
  .line 277
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v4 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result v4
    float-to-int v4, v4
  .line 279
    int-to-float v5, v4
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchFocusY:F
  .line 280
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v5 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v5
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchSpan:F
  .line 281
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchFocusY:F
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastFocusY:F
  .line 282
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchSpan:F
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastSpanY:F
  .line 285
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-eqz v5, :L2
  .line 286
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 287
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->maybeRecycleVelocityTracker(Landroid/view/MotionEvent;)V
    goto :L0
  :L2
  .line 290
    if-ne v2, v6, :L3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpansionStyle:I
    and-int/lit8 v5, v5, 1
    if-nez v5, :L0
  :L3
  .line 294
    and-int/lit16 v2, v2, 255
    packed-switch v2, :L11
  :L4
  .line 336
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 337
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->maybeRecycleVelocityTracker(Landroid/view/MotionEvent;)V
  .line 338
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    goto :L0
  :L5
  .line 296
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v2 }, Landroid/view/ScaleGestureDetector;->getCurrentSpanX()F
    move-result v2
  .line 297
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mPullGestureMinXSpan:F
    cmpl-float v3, v2, v3
    if-lez v3, :L6
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
  .line 298
    invoke-virtual { v3 }, Landroid/view/ScaleGestureDetector;->getCurrentSpanY()F
    move-result v3
    cmpl-float v2, v2, v3
    if-lez v2, :L6
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-nez v2, :L6
  .line 301
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v2, v6 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->startExpanding(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
  .line 302
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
  :L6
  .line 304
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
    if-eqz v2, :L4
  .line 305
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
    sub-float/2addr v2, v3
  .line 306
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mTouchSlop:I
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-lez v2, :L4
  .line 308
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
  .line 309
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v2, :L4
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isFullyExpanded(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)Z
    move-result v2
    if-nez v2, :L4
  .line 310
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->startExpanding(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
    move-result v0
    if-eqz v0, :L4
  .line 311
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 312
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
  .line 313
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mHasPopped:Z
    goto :L4
  :L7
  .line 322
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
    if-eqz v2, :L9
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
  .line 323
    invoke-interface { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;->getHostView()Landroid/view/View;
    move-result-object v2
    int-to-float v5, v3
    int-to-float v6, v4
    invoke-direct { p0, v2, v5, v6 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isInside(Landroid/view/View;FF)Z
    move-result v2
    if-eqz v2, :L9
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
  .line 324
    invoke-interface { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;->isScrolledToTop()Z
    move-result v2
    if-eqz v2, :L9
  :L8
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
  .line 325
    int-to-float v0, v3
    int-to-float v1, v4
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->findView(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 326
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
    goto/16 :L4
  :L9
    move v0, v1
  .line 324
    goto :L8
  :L10
  .line 332
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->getCurrentVelocity()F
    move-result v0
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->finishExpanding(ZF)V
  .line 333
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->clearView()V
    goto/16 :L4
  .line 294
  :L11
  .packed-switch 0
    :L7
    :L10
    :L5
    :L10
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 395
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isEnabled()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 494
    return v2
  :L1
  .line 398
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->trackVelocity(Landroid/view/MotionEvent;)V
  .line 399
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 406
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3, p1 }, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 407
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3 }, Landroid/view/ScaleGestureDetector;->getFocusX()F
    move-result v3
    float-to-int v3, v3
  .line 408
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v4 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result v4
    float-to-int v4, v4
  .line 410
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOnlyMovements:Z
    if-eqz v5, :L2
  .line 411
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
    goto :L0
  :L2
  .line 414
    packed-switch v0, :L19
  :L3
  .line 492
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 493
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->maybeRecycleVelocityTracker(Landroid/view/MotionEvent;)V
  .line 494
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v0, :L17
  :L4
    move v2, v1
    goto :L0
  :L5
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
  .line 417
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;->getHostView()Landroid/view/View;
    move-result-object v0
    int-to-float v5, v3
    int-to-float v6, v4
    invoke-direct { p0, v0, v5, v6 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isInside(Landroid/view/View;FF)Z
    move-result v0
    if-eqz v0, :L7
    move v0, v1
  :L6
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
  .line 418
    int-to-float v0, v3
    int-to-float v3, v4
    invoke-direct { p0, v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->findView(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 419
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
    goto :L3
  :L7
    move v0, v2
  .line 417
    goto :L6
  :L8
  .line 422
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
    if-eqz v0, :L9
  .line 423
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
    sub-float/2addr v0, v3
  .line 424
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mTouchSlop:I
    int-to-float v3, v3
    cmpl-float v0, v0, v3
    if-lez v0, :L9
  .line 426
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mWatchingForPull:Z
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->isFullyExpanded(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)Z
    move-result v0
    if-nez v0, :L9
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->startExpanding(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;I)Z
    move-result v0
    if-eqz v0, :L9
  .line 429
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
  .line 430
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 431
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mHasPopped:Z
  :L9
  .line 436
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-eqz v0, :L14
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpansionStyle:I
    and-int/lit8 v0, v0, 1
    if-eqz v0, :L14
  .line 437
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
    sub-float/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCurrentHeight:F
    add-float v4, v0, v3
  .line 438
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->clamp(F)F
    move-result v5
  .line 441
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mNaturalHeight:F
    cmpl-float v0, v4, v0
    if-lez v0, :L18
    move v0, v1
    move v3, v1
  :L10
  .line 445
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSmallSize:I
    int-to-float v6, v6
    cmpg-float v4, v4, v6
    if-gez v4, :L11
    move v0, v2
    move v3, v1
  :L11
  .line 450
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mHasPopped:Z
    if-nez v4, :L12
  .line 451
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mPopDuration:I
    int-to-long v6, v4
    invoke-direct { p0, v6, v7 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->vibrate(J)V
  .line 452
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mHasPopped:Z
  :L12
  .line 455
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScaler:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
    invoke-virtual { v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->setHeight(F)V
  .line 456
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
  .line 457
    if-eqz v3, :L13
  .line 458
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mResizedView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-interface { v1, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->setUserExpandedChild(Landroid/view/View;Z)V
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->expansionStateChanged(Z)V
    goto/16 :L0
  :L13
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->expansionStateChanged(Z)V
    move v2, v1
  .line 464
    goto/16 :L0
  :L14
  .line 467
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mExpanding:Z
    if-eqz v0, :L3
  .line 470
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->updateExpansion()V
  .line 471
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastMotionY:F
    move v2, v1
  .line 472
    goto/16 :L0
  :L15
  .line 481
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastFocusY:F
    sub-float/2addr v3, v4
    add-float/2addr v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchY:F
  .line 482
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchSpan:F
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mSGD:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v3 }, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mLastSpanY:F
    sub-float/2addr v3, v4
    add-float/2addr v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mInitialTouchSpan:F
    goto/16 :L3
  :L16
  .line 488
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->getCurrentVelocity()F
    move-result v0
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->finishExpanding(ZF)V
  .line 489
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->clearView()V
    goto/16 :L3
  :L17
    move v1, v2
  .line 494
    goto/16 :L4
  :L18
    move v0, v2
    move v3, v2
    goto :L10
  .line 414
  :L19
  .packed-switch 0
    :L5
    :L16
    :L8
    :L16
    :L3
    :L15
    :L15
  .end packed-switch
.end method

.method public onlyObserveMovements(Z)V
  .registers 2
  .prologue
  .line 597
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mOnlyMovements:Z
  .line 598
    return-void
.end method

.method public setEnabled(Z)V
  .registers 2
  .prologue
  .line 382
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEnabled:Z
  .line 383
    return-void
.end method

.method public setEventSource(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 251
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mEventSource:Landroid/view/View;
  .line 252
    return-void
.end method

.method public setGravity(I)V
  .registers 2
  .prologue
  .line 255
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mGravity:I
  .line 256
    return-void
.end method

.method public setScrollAdapter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;)V
  .registers 2
  .prologue
  .line 259
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->mScrollAdapter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
  .line 260
    return-void
.end method
