.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
.super Landroid/view/ViewGroup;
.implements Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
.source "SlidingChallengeLayout44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
  }
.end annotation

.field private final static CHALLENGE_FADE_IN_DURATION:I = 160

.field private final static CHALLENGE_FADE_OUT_DURATION:I = 100

.field private final static DEBUG:Z = false

.field private final static DRAG_HANDLE_CLOSED_ABOVE:I = 8

.field private final static DRAG_HANDLE_CLOSED_BELOW:I = 0

.field private final static DRAG_HANDLE_OPEN_ABOVE:I = 8

.field private final static DRAG_HANDLE_OPEN_BELOW:I = 0

.field final static HANDLE_ALPHA:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private final static HANDLE_ANIMATE_DURATION:I = 250

.field private final static INVALID_POINTER:I = -1

.field private final static MAX_SETTLE_DURATION:I = 600

.field public final static SCROLL_STATE_DRAGGING:I = 1

.field public final static SCROLL_STATE_FADING:I = 3

.field public final static SCROLL_STATE_IDLE:I = 0

.field public final static SCROLL_STATE_SETTLING:I = 2

.field private final static TAG:Ljava/lang/String; = "SlidingChallengeLayout44"

.field private final static sHandleFadeInterpolator:Landroid/view/animation/Interpolator;

.field private final static sMotionInterpolator:Landroid/view/animation/Interpolator;

.field private mActivePointerId:I

.field private mBlockDrag:Z

.field private mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;

.field private mChallengeBottomBound:I

.field private mChallengeInteractiveExternal:Z

.field private mChallengeInteractiveInternal:Z

.field private mChallengeOffset:F

.field private mChallengeShowing:Z

.field private mChallengeShowingTargetState:Z

.field private mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;

.field private mDisplayMetrics:Landroid/util/DisplayMetrics;

.field private mDragHandleClosedAbove:I

.field private mDragHandleClosedBelow:I

.field private mDragHandleEdgeSlop:I

.field private mDragHandleOpenAbove:I

.field private mDragHandleOpenBelow:I

.field private mDragging:Z

.field private mEdgeCaptured:Z

.field private final mEndScrollRunnable:Ljava/lang/Runnable;

.field private final mExpandChallengeClickListener:Landroid/view/View$OnClickListener;

.field private mExpandChallengeView:Landroid/view/View;

.field private mFader:Landroid/animation/ObjectAnimator;

.field mFrameAlpha:F

.field private mFrameAnimation:Landroid/animation/ObjectAnimator;

.field mFrameAnimationTarget:F

.field private mGestureStartChallengeBottom:I

.field private mGestureStartX:F

.field private mGestureStartY:F

.field mHandleAlpha:F

.field private mHandleAnimation:Landroid/animation/ObjectAnimator;

.field private mHasGlowpad:Z

.field private mHasLayout:Z

.field private mIsBouncing:Z

.field private mMaxVelocity:I

.field private mMinVelocity:I

.field private final mScrimClickListener:Landroid/view/View$OnClickListener;

.field private mScrimView:Landroid/view/View;

.field private mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;

.field private mScrollState:I

.field private final mScroller:Landroid/widget/Scroller;

.field private mTouchSlop:I

.field private mTouchSlopSquare:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mWasChallengeShowing:Z

.field private mWidgetsView:Landroid/view/View;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 134
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$1;
    const-string v1, "handleAlpha"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$1;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->HANDLE_ALPHA:Landroid/util/Property;
  .line 151
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$2;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$2;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->sMotionInterpolator:Landroid/view/animation/Interpolator;
  .line 158
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$3;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$3;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->sHandleFadeInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 227
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 228
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 231
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 232
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
  .prologue
    const/4 v6, 0
    const/high16 v5, 0x41000000
    const/4 v4, 0
    const/high16 v3, 0x3f000000
    const/4 v1, 1
  .line 235
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 73
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
  .line 74
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
  .line 75
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowingTargetState:Z
  .line 76
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWasChallengeShowing:Z
  .line 77
    iput-boolean v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
  .line 96
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
  .line 124
    const/4 v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFrameAnimationTarget:F
  .line 131
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveExternal:Z
  .line 132
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
  .line 164
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEndScrollRunnable:Ljava/lang/Runnable;
  .line 170
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimClickListener:Landroid/view/View$OnClickListener;
  .line 177
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeClickListener:Landroid/view/View$OnClickListener;
  .line 237
    new-instance v0, Landroid/widget/Scroller;
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->sMotionInterpolator:Landroid/view/animation/Interpolator;
    invoke-direct { v0, p1, v1 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
  .line 239
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 240
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mMinVelocity:I
  .line 241
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mMaxVelocity:I
  .line 243
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 244
    const-string v1, "kg_edge_swipe_region_size"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleEdgeSlop:I
  .line 246
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mTouchSlop:I
  .line 247
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mTouchSlop:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mTouchSlop:I
    mul-int/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mTouchSlopSquare:I
  .line 249
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDisplayMetrics:Landroid/util/DisplayMetrics;
  .line 250
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDisplayMetrics:Landroid/util/DisplayMetrics;
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
  .line 253
    mul-float v2, v5, v1
    add-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleClosedAbove:I
  .line 254
    mul-float v2, v4, v1
    add-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleClosedBelow:I
  .line 255
    mul-float v2, v5, v1
    add-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleOpenAbove:I
  .line 256
    mul-float/2addr v1, v4
    add-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleOpenBelow:I
  .line 259
    const-string v1, "kg_widget_pager_bottom_padding"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
  .line 261
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setWillNotDraw(Z)V
  .line 262
    const/16 v0, 768
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setSystemUiVisibility(I)V
  .line 263
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)Landroid/view/View;
  .registers 2
  .prologue
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;Z)V
  .registers 2
  .prologue
  .line 46
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->onFadeStart(Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;Z)V
  .registers 2
  .prologue
  .line 46
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->onFadeEnd(Z)V
    return-void
.end method

.method private cancelTransitionsInProgress()V
  .registers 2
  .prologue
  .line 997
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  .line 998
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  .line 999
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->completeChallengeScroll()V
  :L0
  .line 1001
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L1
  .line 1002
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L1
  .line 1004
    return-void
.end method

.method private crossedDragHandle(FFF)Z
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 758
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getTop()I
    move-result v3
  .line 759
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-ltz v0, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getWidth()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, p1, v0
    if-gez v0, :L3
    move v0, v1
  :L0
  .line 762
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v4, :L5
  .line 763
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getDragHandleSizeAbove()I
    move-result v4
    sub-int v4, v3, v4
    int-to-float v4, v4
    cmpg-float v4, p3, v4
    if-gez v4, :L4
  .line 764
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getDragHandleSizeBelow()I
    move-result v4
    add-int/2addr v3, v4
    int-to-float v3, v3
    cmpl-float v3, p2, v3
    if-lez v3, :L4
    move v3, v1
  :L1
  .line 769
    if-eqz v0, :L7
    if-eqz v3, :L7
  :L2
    return v1
  :L3
    move v0, v2
  .line 759
    goto :L0
  :L4
    move v3, v2
  .line 764
    goto :L1
  :L5
  .line 766
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getDragHandleSizeBelow()I
    move-result v4
    add-int/2addr v4, v3
    int-to-float v4, v4
    cmpl-float v4, p3, v4
    if-lez v4, :L6
  .line 767
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getDragHandleSizeAbove()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    cmpg-float v3, p2, v3
    if-gez v3, :L6
    move v3, v1
    goto :L1
  :L6
    move v3, v2
    goto :L1
  :L7
    move v1, v2
  .line 769
    goto :L2
.end method

.method private getChallengeAlpha()F
  .registers 4
  .prologue
    const/high16 v2, 0x3f800000
  .line 531
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
    sub-float/2addr v0, v2
  .line 532
    mul-float v1, v0, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    return v0
.end method

.method private getChallengeBottom()I
  .registers 2
  .prologue
  .line 1135
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 1137
    return v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getBottom()I
    move-result v0
    goto :L0
.end method

.method private getChallengeMargin(Z)I
  .registers 3
  .prologue
  .line 527
    if-eqz p1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasGlowpad:Z
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleEdgeSlop:I
    goto :L0
.end method

.method private getDragHandleSizeAbove()I
  .registers 2
  .prologue
  .line 734
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeShowing()Z
    move-result v0
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleOpenAbove:I
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleClosedAbove:I
    goto :L0
.end method

.method private getDragHandleSizeBelow()I
  .registers 2
  .prologue
  .line 737
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeShowing()Z
    move-result v0
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleOpenBelow:I
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleClosedBelow:I
    goto :L0
.end method

.method private getLayoutBottom()I
  .registers 4
  .prologue
  .line 1124
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
  .line 1125
    const/4 v0, 0
  :L0
  .line 1127
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    sub-int v0, v1, v0
  .line 1128
    return v0
  :L1
  .line 1126
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->bottomMargin:I
    goto :L0
.end method

.method private getMaxChallengeBottom()I
  .registers 3
  .prologue
  .line 1037
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 1041
    return v0
  :L1
  .line 1038
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v0
  .line 1039
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getMeasuredHeight()I
    move-result v1
  .line 1041
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
    sub-int/2addr v0, v1
    goto :L0
.end method

.method private getMinChallengeBottom()I
  .registers 2
  .prologue
  .line 1045
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v0
    return v0
.end method

.method private isChallengeInteractionBlocked()Z
  .registers 2
  .prologue
  .line 593
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveExternal:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
    if-nez v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private isEdgeSwipeBeginEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 721
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 726
    return v0
  :L1
  .line 725
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
  .line 726
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleEdgeSlop:I
    int-to-float v2, v2
    cmpg-float v2, v1, v2
    if-ltz v2, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getWidth()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragHandleEdgeSlop:I
    sub-int/2addr v2, v3
    int-to-float v2, v2
    cmpl-float v1, v1, v2
    if-ltz v1, :L0
  :L2
    const/4 v0, 1
    goto :L0
.end method

.method private isInChallengeView(FF)Z
  .registers 4
  .prologue
  .line 741
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isPointInView(FFLandroid/view/View;)Z
    move-result v0
    return v0
.end method

.method private isInDragHandle(FF)Z
  .registers 4
  .prologue
  .line 745
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isPointInView(FFLandroid/view/View;)Z
    move-result v0
    return v0
.end method

.method private isPointInView(FFLandroid/view/View;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 749
    if-nez p3, :L1
  :L0
  .line 752
    return v0
  :L1
    invoke-virtual { p3 }, Landroid/view/View;->getLeft()I
    move-result v1
    int-to-float v1, v1
    cmpl-float v1, p1, v1
    if-ltz v1, :L0
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result v1
    int-to-float v1, v1
    cmpl-float v1, p2, v1
    if-ltz v1, :L0
  .line 753
    invoke-virtual { p3 }, Landroid/view/View;->getRight()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v1, p1, v1
    if-gez v1, :L0
    invoke-virtual { p3 }, Landroid/view/View;->getBottom()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v1, p2, v1
    if-gez v1, :L0
    const/4 v0, 1
    goto :L0
.end method

.method private makeChildMeasureSpec(II)I
  .registers 4
  .prologue
    const/high16 v0, 0x40000000
  .line 775
    packed-switch p2, :L2
  .line 786
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
  :L0
  .line 789
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    return v0
  :L1
  .line 777
    const/high16 v0, 0x80000000
  .line 779
    goto :L0
  .line 775
  :L2
  .packed-switch -2
    :L1
    :L0
  .end packed-switch
.end method

.method private moveChallengeTo(I)Z
  .registers 9
  .prologue
    const/4 v0, 1
  .line 1091
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
    if-nez v1, :L2
  :L0
  .line 1092
    const/4 v0, 0
  :L1
  .line 1116
    return v0
  :L2
  .line 1095
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v1
  .line 1096
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getHeight()I
    move-result v2
  .line 1098
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getMinChallengeBottom()I
    move-result v3
  .line 1099
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getMaxChallengeBottom()I
    move-result v4
    invoke-static { p1, v4 }, Ljava/lang/Math;->min(II)I
    move-result v4
  .line 1098
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 1101
    const/high16 v4, 0x3f800000
    sub-int v1, v3, v1
    int-to-float v1, v1
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
    sub-int/2addr v2, v5
    int-to-float v2, v2
    div-float/2addr v1, v2
    sub-float v1, v4, v1
  .line 1103
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
  .line 1104
    const/4 v2, 0
    cmpl-float v2, v1, v2
    if-lez v2, :L3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-nez v2, :L3
  .line 1105
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setChallengeShowing(Z)V
  :L3
  .line 1108
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getLeft()I
    move-result v4
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
  .line 1109
    invoke-virtual { v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getHeight()I
    move-result v5
    sub-int v5, v3, v5
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getRight()I
    move-result v6
  .line 1108
    invoke-virtual { v2, v4, v5, v6, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->layout(IIII)V
  .line 1111
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChallengeAlpha()F
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setAlpha(F)V
  .line 1112
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    if-eqz v2, :L4
  .line 1113
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getTop()I
    move-result v3
    invoke-interface { v2, v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;->onScrollPositionChanged(FI)V
  :L4
  .line 1115
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->postInvalidateOnAnimation()V
    goto :L1
.end method

.method private onFadeEnd(Z)V
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, 0
  .line 1061
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
  .line 1062
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setChallengeShowing(Z)V
  .line 1064
    if-nez p1, :L0
  .line 1065
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getMaxChallengeBottom()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->moveChallengeTo(I)Z
  :L0
  .line 1068
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 1069
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
  .line 1070
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrollState(I)V
  .line 1071
    return-void
.end method

.method private onFadeStart(Z)V
  .registers 5
  .prologue
  .line 1050
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
  .line 1051
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/4 v1, 2
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 1053
    if-eqz p1, :L0
  .line 1054
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getMinChallengeBottom()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->moveChallengeTo(I)Z
  :L0
  .line 1057
    const/4 v0, 3
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrollState(I)V
  .line 1058
    return-void
.end method

.method private resetTouch()V
  .registers 2
  .prologue
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 598
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 599
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
  .line 600
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
  .line 601
    return-void
.end method

.method private sendInitialListenerUpdates()V
  .registers 4
  .prologue
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    if-eqz v0, :L1
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getTop()I
    move-result v0
  :L0
  .line 296
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
    invoke-interface { v1, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;->onScrollPositionChanged(FI)V
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollState:I
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;->onScrollStateChanged(I)V
  :L1
  .line 299
    return-void
  :L2
  .line 295
    const/4 v0, 0
    goto :L0
.end method

.method private setChallengeShowing(Z)V
  .registers 7
  .prologue
    const/4 v4, 0
    const/16 v3, 64
    const/4 v2, 4
    const/4 v1, 0
  .line 422
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-ne v0, p1, :L1
  :L0
  .line 451
    return-void
  :L1
  .line 425
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L0
  .line 434
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v0, :L2
  .line 435
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setVisibility(I)V
  .line 437
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->performAccessibilityAction(ILandroid/os/Bundle;)Z
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "keyguard_accessibility_unlock_area_expanded"
  .line 440
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v2
  .line 439
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->announceForAccessibility(Ljava/lang/CharSequence;)V
    goto :L0
  :L2
  .line 443
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setVisibility(I)V
  .line 445
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-virtual { v0, v3, v4 }, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "keyguard_accessibility_unlock_area_collapsed"
  .line 448
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v2
  .line 447
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->announceForAccessibility(Ljava/lang/CharSequence;)V
    goto :L0
.end method

.method private showChallenge(I)V
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 1154
  .line 1155
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mMinVelocity:I
    if-le v2, v3, :L2
  .line 1156
    if-gez p1, :L1
  :L0
  .line 1160
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(ZI)V
  .line 1161
    return-void
  :L1
    move v0, v1
  .line 1156
    goto :L0
  :L2
  .line 1158
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
    const/high16 v3, 0x3f000000
    cmpl-float v2, v2, v3
    if-gez v2, :L0
    move v0, v1
    goto :L0
.end method

.method private showChallenge(ZI)V
  .registers 5
  .prologue
  .line 1164
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
  .line 1165
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setChallengeShowing(Z)V
  :L0
  .line 1175
    return-void
  :L1
  .line 1169
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
    if-eqz v0, :L0
  .line 1170
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowingTargetState:Z
  .line 1171
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v0
  .line 1172
    if-eqz p1, :L3
  :L2
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->animateChallengeTo(II)V
    goto :L0
  :L3
  .line 1173
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
    sub-int/2addr v0, v1
    goto :L2
.end method

.method animateChallengeTo(II)V
  .registers 11
  .prologue
    const/4 v3, 2
    const/4 v1, 0
    const/high16 v7, 0x3f800000
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
  :L0
  .line 419
    return-void
  :L1
  .line 388
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->cancelTransitionsInProgress()V
  .line 390
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/4 v2, 0
    invoke-virtual { v0, v3, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getBottom()I
    move-result v2
  .line 393
    sub-int v4, p1, v2
  .line 394
    if-nez v4, :L2
  .line 395
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->completeChallengeScroll()V
    goto :L0
  :L2
  .line 399
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrollState(I)V
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getHeight()I
    move-result v0
  .line 402
    div-int/lit8 v3, v0, 2
  .line 403
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v7
    int-to-float v6, v0
    div-float/2addr v5, v6
    invoke-static { v7, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 404
    int-to-float v6, v3
    int-to-float v3, v3
  .line 405
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->distanceInfluenceForSnapDuration(F)F
    move-result v5
    mul-float/2addr v3, v5
    add-float/2addr v3, v6
  .line 408
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v5
  .line 409
    if-lez v5, :L4
  .line 410
    const/high16 v0, 0x447a0000
    int-to-float v5, v5
    div-float/2addr v3, v5
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    mul-int/lit8 v0, v0, 4
  :L3
  .line 415
    const/16 v3, 600
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    move v3, v1
    invoke-virtual/range { v0 .. v5 }, Landroid/widget/Scroller;->startScroll(IIIII)V
  .line 418
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->postInvalidateOnAnimation()V
    goto :L0
  :L4
  .line 412
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    int-to-float v3, v3
    int-to-float v0, v0
    div-float v0, v3, v0
  .line 413
    add-float/2addr v0, v7
    const/high16 v3, 0x42c80000
    mul-float/2addr v0, v3
    float-to-int v0, v0
    goto :L3
.end method

.method animateHandle(Z)V
  .registers 6
  .prologue
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L0
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  .line 281
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
  :L0
  .line 283
    if-eqz p1, :L3
    const/high16 v0, 0x3f800000
  :L1
  .line 284
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAlpha:F
    cmpl-float v1, v0, v1
    if-nez v1, :L4
  :L2
  .line 291
    return-void
  :L3
  .line 283
    const/4 v0, 0
    goto :L1
  :L4
  .line 287
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->HANDLE_ALPHA:Landroid/util/Property;
    const/4 v2, 1
    new-array v2, v2, [F
    const/4 v3, 0
    aput v0, v2, v3
    invoke-static { p0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->sHandleFadeInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHandleAnimation:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
    goto :L2
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 3
  .prologue
  .line 1196
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    return v0
.end method

.method completeChallengeScroll()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 359
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowingTargetState:Z
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setChallengeShowing(Z)V
  .line 360
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v0, :L1
    const/high16 v0, 0x3f800000
  :L0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
  .line 361
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrollState(I)V
  .line 362
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveInternal:Z
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/4 v1, 0
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  .line 364
    return-void
  :L1
  .line 360
    const/4 v0, 0
    goto :L0
.end method

.method public computeScroll()V
  .registers 3
  .prologue
  .line 977
    invoke-super { p0 }, Landroid/view/ViewGroup;->computeScroll()V
  .line 979
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  .line 980
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
  .line 982
    const-string v0, "SlidingChallengeLayout44"
    const-string v1, "Challenge view missing in computeScroll"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 983
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  :L0
  .line 994
    return-void
  :L1
  .line 987
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->computeScrollOffset()Z
  .line 988
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrY()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->moveChallengeTo(I)Z
  .line 990
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-eqz v0, :L0
  .line 991
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEndScrollRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->post(Ljava/lang/Runnable;)Z
    goto :L0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 692
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 694
    if-nez v2, :L0
  .line 696
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
  :L0
  .line 698
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWidgetsView:Landroid/view/View;
    if-eqz v0, :L6
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-nez v0, :L6
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
    if-nez v0, :L1
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isEdgeSwipeBeginEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L6
  :L1
  .line 706
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWidgetsView:Landroid/view/View;
    invoke-virtual { v3, p1 }, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v3
    or-int/2addr v0, v3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
  :L2
  .line 709
    if-nez v0, :L3
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
    if-nez v3, :L3
  .line 710
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L3
  .line 713
    const/4 v3, 1
    if-eq v2, v3, :L4
    const/4 v3, 3
    if-ne v2, v3, :L5
  :L4
  .line 714
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEdgeCaptured:Z
  :L5
  .line 717
    return v0
  :L6
    move v0, v1
    goto :L2
.end method

.method distanceInfluenceForSnapDuration(F)F
  .registers 6
  .prologue
  .line 342
    const/high16 v0, 0x3f000000
    sub-float v0, p1, v0
  .line 343
    float-to-double v0, v0
    const-wide v2, 4602160705557665991L
    mul-double/2addr v0, v2
    double-to-float v0, v0
  .line 344
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 2
  .prologue
  .line 963
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V
  .line 974
    return-void
.end method

.method public fadeChallenge(Z)V
  .registers 8
  .prologue
  .line 1015
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L2
  .line 1017
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->cancelTransitionsInProgress()V
  .line 1018
    if-eqz p1, :L3
    const/high16 v0, 0x3f800000
    move v1, v0
  :L0
  .line 1019
    if-eqz p1, :L4
    const/16 v0, 160
  :L1
  .line 1020
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const-string v3, "alpha"
    const/4 v4, 1
    new-array v4, v4, [F
    const/4 v5, 0
    aput v1, v4, v5
    invoke-static { v2, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
  .line 1021
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$9;
    invoke-direct { v2, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$9;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;Z)V
    invoke-virtual { v1, v2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1031
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
    int-to-long v2, v0
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 1032
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mFader:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L2
  .line 1034
    return-void
  :L3
  .line 1018
    const/4 v0, 0
    move v1, v0
    goto :L0
  :L4
  .line 1019
    const/16 v0, 100
    goto :L1
.end method

.method public fadeInChallenge()V
  .registers 2
  .prologue
  .line 1007
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->fadeChallenge(Z)V
  .line 1008
    return-void
.end method

.method public fadeOutChallenge()V
  .registers 2
  .prologue
  .line 1011
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->fadeChallenge(Z)V
  .line 1012
    return-void
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .prologue
  .line 1191
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>()V
    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .prologue
  .line 1179
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .prologue
  .line 1184
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    if-eqz v0, :L1
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;)V
  :L0
    return-object v0
  :L1
  .line 1185
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :L2
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    goto :L0
  :L2
  .line 1186
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L0
.end method

.method public getBouncerAnimationDuration()I
  .registers 2
  .prologue
  .line 472
    const/16 v0, 250
    return v0
.end method

.method public getMaxChallengeTop()I
  .registers 3
  .prologue
  .line 1074
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v0, :L1
    const/4 v0, 0
  :L0
  .line 1078
    return v0
  :L1
  .line 1076
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v0
  .line 1077
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getMeasuredHeight()I
    move-result v1
  .line 1078
    sub-int/2addr v0, v1
    goto :L0
.end method

.method public hideBouncer()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 503
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-nez v0, :L1
  :L0
  .line 524
    return-void
  :L1
  .line 504
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWasChallengeShowing:Z
    if-nez v0, :L2
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(Z)V
  :L2
  .line 505
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
  .line 507
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    if-eqz v0, :L3
  .line 508
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    const-string v1, "alpha"
    const/4 v2, 1
    new-array v2, v2, [F
    const/4 v3, 0
    aput v3, v2, v4
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 509
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 510
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$8;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$8;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 516
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L3
  .line 518
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L4
  .line 519
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/16 v1, 250
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->hideBouncer(I)V
  :L4
  .line 521
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
    if-eqz v0, :L0
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
    invoke-interface { v0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;->onBouncerStateChanged(Z)V
    goto :L0
.end method

.method public isBouncing()Z
  .registers 2
  .prologue
  .line 467
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    return v0
.end method

.method public isChallengeOverlapping()Z
  .registers 2
  .prologue
  .line 462
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    return v0
.end method

.method public isChallengeShowing()Z
  .registers 2
  .prologue
  .line 457
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    return v0
.end method

.method public onAttachedToWindow()V
  .registers 2
  .prologue
  .line 314
    invoke-super { p0 }, Landroid/view/ViewGroup;->onAttachedToWindow()V
  .line 316
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
  .line 317
    return-void
.end method

.method public onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 321
    invoke-super { p0 }, Landroid/view/ViewGroup;->onDetachedFromWindow()V
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mEndScrollRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 324
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
  .line 325
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 11
  .prologue
    const/4 v8, 2
    const/4 v7, 1
    const/4 v6, -1
    const/4 v1, 0
  .line 544
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 545
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 547
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 549
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 550
    packed-switch v0, :L11
  :L1
  .line 584
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
    if-nez v0, :L2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeInteractionBlocked()Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 585
    iput v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
  .line 586
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
  :L3
  .line 589
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
    return v0
  :L4
  .line 552
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartX:F
  .line 553
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
  .line 554
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
    goto :L1
  :L5
  .line 559
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->resetTouch()V
    goto :L1
  :L6
  .line 563
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v2
    move v0, v1
  :L7
  .line 564
    if-ge v0, v2, :L1
  .line 565
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 566
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v4
  .line 567
    iget-boolean v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-nez v5, :L10
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
    if-ne v5, v6, :L10
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
  .line 568
    invoke-direct { p0, v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->crossedDragHandle(FFF)Z
    move-result v5
    if-nez v5, :L8
  .line 569
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isInChallengeView(FF)Z
    move-result v5
    if-eqz v5, :L10
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollState:I
    if-ne v5, v8, :L10
  :L8
  .line 571
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v5
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
  .line 572
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartX:F
  .line 573
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
  .line 574
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChallengeBottom()I
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartChallengeBottom:I
  .line 575
    iput-boolean v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
  .line 576
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/4 v4, 0
    invoke-virtual { v3, v8, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  :L9
  .line 564
    add-int/lit8 v0, v0, 1
    goto :L7
  :L10
  .line 577
    iget-boolean v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v5, :L9
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isInChallengeView(FF)Z
    move-result v3
    if-eqz v3, :L9
  .line 578
    iput-boolean v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
    goto :L9
  .line 550
  :L11
  .packed-switch 0
    :L4
    :L5
    :L6
    :L5
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 23
  .prologue
  .line 911
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getPaddingLeft()I
    move-result v3
  .line 912
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getPaddingTop()I
    move-result v4
  .line 913
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getPaddingRight()I
    move-result v5
  .line 914
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getPaddingBottom()I
    move-result v6
  .line 915
    sub-int v7, p4, p2
  .line 916
    sub-int v8, p5, p3
  .line 918
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChildCount()I
    move-result v9
  .line 919
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v9, :L5
  .line 920
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChildAt(I)Landroid/view/View;
    move-result-object v10
  .line 922
    invoke-virtual { v10 }, Landroid/view/View;->getVisibility()I
    move-result v1
    const/16 v11, 8
    if-ne v1, v11, :L2
  :L1
  .line 919
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L0
  :L2
  .line 924
    invoke-virtual { v10 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
  .line 926
    iget v11, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    const/4 v12, 2
    if-ne v11, v12, :L3
  .line 929
    add-int v11, v3, v7
    sub-int/2addr v11, v5
    div-int/lit8 v11, v11, 2
  .line 930
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v12
  .line 931
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v13
  .line 932
    div-int/lit8 v14, v12, 2
    sub-int/2addr v11, v14
  .line 933
    sub-int v14, v8, v6
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->bottomMargin:I
    sub-int v1, v14, v1
  .line 936
    move-object/from16 v0, p0
    iget v14, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
    sub-int v14, v13, v14
    int-to-float v14, v14
    const/high16 v15, 0x3f800000
    move-object/from16 v0, p0
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeOffset:F
    move/from16 v16, v0
    sub-float v15, v15, v16
    mul-float/2addr v14, v15
    float-to-int v14, v14
    add-int/2addr v1, v14
  .line 938
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChallengeAlpha()F
    move-result v14
    invoke-virtual { v10, v14 }, Landroid/view/View;->setAlpha(F)V
  .line 939
    sub-int v13, v1, v13
    add-int/2addr v12, v11
    invoke-virtual { v10, v11, v13, v12, v1 }, Landroid/view/View;->layout(IIII)V
    goto :L1
  :L3
  .line 940
    iget v11, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    const/4 v12, 6
    if-ne v11, v12, :L4
  .line 941
    add-int v11, v3, v7
    sub-int/2addr v11, v5
    div-int/lit8 v11, v11, 2
  .line 942
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v12
    div-int/lit8 v12, v12, 2
    sub-int/2addr v11, v12
  .line 943
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v12
    add-int/2addr v12, v11
  .line 944
    sub-int v13, v8, v6
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->bottomMargin:I
    sub-int v1, v13, v1
  .line 945
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v13
    sub-int v13, v1, v13
  .line 946
    invoke-virtual { v10, v11, v13, v12, v1 }, Landroid/view/View;->layout(IIII)V
    goto :L1
  :L4
  .line 949
    iget v11, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->leftMargin:I
    add-int/2addr v11, v3
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->topMargin:I
    add-int/2addr v1, v4
  .line 951
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v12
    add-int/2addr v12, v3
  .line 952
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v13
    add-int/2addr v13, v4
  .line 949
    invoke-virtual { v10, v11, v1, v12, v13 }, Landroid/view/View;->layout(IIII)V
    goto :L1
  :L5
  .line 956
    move-object/from16 v0, p0
    iget-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
    if-nez v1, :L6
  .line 957
    const/4 v1, 1
    move-object/from16 v0, p0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
  :L6
  .line 959
    return-void
.end method

.method protected onMeasure(II)V
  .registers 16
  .prologue
    const/4 v12, 5
    const/4 v5, 1
    const/4 v4, 4
    const/high16 v11, 0x40000000
    const/4 v3, 0
  .line 794
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    if-ne v0, v11, :L0
  .line 795
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    if-eq v0, v11, :L1
  :L0
  .line 796
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "SlidingChallengeLayout44 must be measured with an exact size"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 800
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 801
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 802
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setMeasuredDimension(II)V
  .line 805
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
  .line 806
    iget-object v8, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
  .line 807
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
  .line 808
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
  .line 809
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChildCount()I
    move-result v9
    move v6, v3
  :L2
  .line 813
    if-ge v6, v9, :L17
  .line 814
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 815
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
  .line 816
    iget v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    const/4 v10, 2
    if-ne v1, v10, :L11
  .line 817
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v1, :L3
  .line 818
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "There may only be one child with layout_isChallenge=\"true\""
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 821
    instance-of v1, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-nez v1, :L4
  .line 822
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Challenge must be a KeyguardSecurityContainer44"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    move-object v1, v2
  .line 825
    check-cast v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
  .line 826
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eq v1, v7, :L6
  .line 827
    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v1, :L9
    move v1, v3
  :L5
    invoke-virtual { v10, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setVisibility(I)V
  :L6
  .line 830
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
    if-nez v1, :L8
  .line 832
    const-string v1, "keyguard_selector_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L10
    move v1, v5
  :L7
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasGlowpad:Z
  .line 833
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChallengeMargin(Z)I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->rightMargin:I
    iput v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->leftMargin:I
  :L8
  .line 813
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L2
  :L9
    move v1, v4
  .line 827
    goto :L5
  :L10
    move v1, v3
  .line 832
    goto :L7
  :L11
  .line 835
    iget v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    const/4 v10, 6
    if-ne v1, v10, :L15
  .line 836
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    if-eqz v0, :L12
  .line 837
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "There may only be one child with layout_childType=\"expandChallengeHandle\""
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L12
  .line 841
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
  .line 842
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    if-eq v0, v8, :L8
  .line 843
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-eqz v0, :L14
    move v0, v4
  :L13
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 844
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L8
  :L14
    move v0, v3
  .line 843
    goto :L13
  :L15
  .line 846
    iget v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    if-ne v1, v4, :L16
  .line 847
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrimView(Landroid/view/View;)V
    goto :L8
  :L16
  .line 848
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    if-ne v0, v12, :L8
  .line 849
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWidgetsView:Landroid/view/View;
    goto :L8
  :L17
  .line 856
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L19
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getVisibility()I
    move-result v0
    const/16 v1, 8
    if-eq v0, v1, :L19
  .line 864
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getRootView()Landroid/view/View;
    move-result-object v1
  .line 865
    if-eqz v1, :L26
  .line 866
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
  .line 867
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v2
  .line 868
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDisplayMetrics:Landroid/util/DisplayMetrics;
    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-virtual { v1 }, Landroid/view/View;->getPaddingTop()I
    move-result v1
    sub-int v1, v4, v1
  .line 869
    sub-int/2addr v1, v2
  .line 870
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->maxHeight:I
    sub-int v1, v2, v1
  .line 871
    if-lez v1, :L26
  .line 872
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->height:I
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->makeChildMeasureSpec(II)I
    move-result v4
  :L18
  .line 875
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    move-object v0, p0
    move v2, p1
    move v5, v3
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->measureChildWithMargins(Landroid/view/View;IIII)V
  :L19
    move v6, v3
  :L20
  .line 879
    if-ge v6, v9, :L24
  .line 880
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 881
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/16 v2, 8
    if-ne v0, v2, :L22
  :L21
  .line 879
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto :L20
  :L22
  .line 885
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eq v1, v0, :L21
  .line 890
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
  .line 891
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    if-ne v0, v12, :L25
  .line 892
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getRootView()Landroid/view/View;
    move-result-object v0
  .line 893
    if-eqz v0, :L25
  .line 897
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDisplayMetrics:Landroid/util/DisplayMetrics;
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I
  .line 898
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDisplayMetrics:Landroid/util/DisplayMetrics;
    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result v0
    sub-int v0, v4, v0
  .line 899
    invoke-static { v2, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 901
    invoke-static { v0, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  :L23
    move-object v0, p0
    move v5, v3
  .line 905
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->measureChildWithMargins(Landroid/view/View;IIII)V
    goto :L21
  :L24
  .line 907
    return-void
  :L25
    move v4, p2
    move v2, p1
    goto :L23
  :L26
    move v4, p2
    goto :L18
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 11
  .prologue
    const/4 v8, 2
    const/4 v7, 1
    const/4 v1, 0
  .line 605
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 606
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 608
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 610
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 611
    packed-switch v0, :L14
  :L1
  .line 680
    return v7
  :L2
  .line 613
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
  .line 614
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartX:F
  .line 615
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
    goto :L1
  :L3
  .line 619
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
    if-eqz v0, :L4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeInteractionBlocked()Z
    move-result v0
    if-nez v0, :L4
  .line 620
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(I)V
  :L4
  .line 622
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->resetTouch()V
    goto :L1
  :L5
  .line 626
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    if-ne v0, v1, :L1
  :L6
  .line 630
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
    if-eqz v0, :L7
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeInteractionBlocked()Z
    move-result v0
    if-nez v0, :L7
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mMaxVelocity:I
    int-to-float v2, v2
    invoke-virtual { v0, v1, v2 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 632
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mVelocityTracker:Landroid/view/VelocityTracker;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(I)V
  :L7
  .line 634
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->resetTouch()V
    goto :L1
  :L8
  .line 638
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
    if-nez v0, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
    if-nez v0, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-nez v0, :L11
  .line 639
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v2
    move v0, v1
  :L9
  .line 640
    if-ge v0, v2, :L11
  .line 641
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 642
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v4
  .line 644
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isInDragHandle(FF)Z
    move-result v5
    if-nez v5, :L10
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
    invoke-direct { p0, v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->crossedDragHandle(FFF)Z
    move-result v5
    if-nez v5, :L10
  .line 645
    invoke-direct { p0, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isInChallengeView(FF)Z
    move-result v5
    if-eqz v5, :L12
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollState:I
    if-ne v5, v8, :L12
  :L10
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
    const/4 v6, -1
    if-ne v5, v6, :L12
  .line 647
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeInteractionBlocked()Z
    move-result v5
    if-nez v5, :L12
  .line 648
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartX:F
  .line 649
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
  .line 650
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
  .line 651
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getChallengeBottom()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartChallengeBottom:I
  .line 652
    iput-boolean v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
  .line 653
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/4 v2, 0
    invoke-virtual { v0, v8, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->setLayerType(ILandroid/graphics/Paint;)V
  :L11
  .line 659
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mDragging:Z
    if-eqz v0, :L1
  .line 662
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setScrollState(I)V
  .line 664
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 665
    if-gez v0, :L13
  .line 668
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->resetTouch()V
  .line 669
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(I)V
    goto/16 :L1
  :L12
  .line 640
    add-int/lit8 v0, v0, 1
    goto :L9
  :L13
  .line 672
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 673
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartY:F
    sub-float/2addr v0, v1
  .line 674
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->getLayoutBottom()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeBottomBound:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
  .line 673
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 676
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mGestureStartChallengeBottom:I
    float-to-int v0, v0
    add-int/2addr v0, v1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->moveChallengeTo(I)Z
    goto/16 :L1
  .line 611
  :L14
  .packed-switch 0
    :L2
    :L6
    :L8
    :L3
    :L1
    :L1
    :L5
  .end packed-switch
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 329
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eq p1, v0, :L0
  .line 332
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->hideBouncer()V
  :L0
  .line 334
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 335
    return-void
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 2
  .prologue
  .line 540
    return-void
.end method

.method public setChallengeInteractive(Z)V
  .registers 3
  .prologue
  .line 272
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeInteractiveExternal:Z
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    if-eqz v0, :L0
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 276
    return-void
.end method

.method public setHandleAlpha(F)V
  .registers 3
  .prologue
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    if-eqz v0, :L0
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mExpandChallengeView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 269
    return-void
.end method

.method public setOnBouncerStateChangedListener(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;)V
  .registers 2
  .prologue
  .line 309
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
  .line 310
    return-void
.end method

.method public setOnChallengeScrolledListener(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;)V
  .registers 3
  .prologue
  .line 302
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
  .line 303
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mHasLayout:Z
    if-eqz v0, :L0
  .line 304
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->sendInitialListenerUpdates()V
  :L0
  .line 306
    return-void
.end method

.method setScrimView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    if-eqz v0, :L0
  .line 368
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 370
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
  .line 371
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-eqz v0, :L2
    const/4 v0, 0
  :L1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setFocusable(Z)V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 374
    return-void
  :L2
  .line 371
    const/16 v0, 8
    goto :L1
.end method

.method setScrollState(I)V
  .registers 3
  .prologue
  .line 348
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollState:I
    if-eq v0, p1, :L1
  .line 349
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollState:I
  .line 351
    if-nez p1, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    if-nez v0, :L2
    const/4 v0, 1
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->animateHandle(Z)V
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    if-eqz v0, :L1
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrollListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;->onScrollStateChanged(I)V
  :L1
  .line 356
    return-void
  :L2
  .line 351
    const/4 v0, 0
    goto :L0
.end method

.method public showBouncer()V
  .registers 7
  .prologue
    const/4 v5, 1
  .line 477
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
    if-eqz v0, :L1
  :L0
  .line 499
    return-void
  :L1
  .line 478
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeShowing:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mWasChallengeShowing:Z
  .line 479
    iput-boolean v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mIsBouncing:Z
  .line 480
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(Z)V
  .line 481
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    if-eqz v0, :L2
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mScrimView:Landroid/view/View;
    const-string v1, "alpha"
    new-array v2, v5, [F
    const/4 v3, 0
    const/high16 v4, 0x3f800000
    aput v4, v2, v3
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 483
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 484
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$7;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$7;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 490
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L2
  .line 492
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    if-eqz v0, :L3
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mChallengeView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
    const/16 v1, 250
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->showBouncer(I)V
  :L3
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
    if-eqz v0, :L0
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBouncerListener:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
    invoke-interface { v0, v5 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;->onBouncerStateChanged(Z)V
    goto :L0
.end method

.method public showChallenge(Z)V
  .registers 3
  .prologue
  .line 1145
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(ZI)V
  .line 1146
    if-nez p1, :L0
  .line 1149
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->mBlockDrag:Z
  :L0
  .line 1151
    return-void
.end method
