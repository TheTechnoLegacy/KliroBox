.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
.super Landroid/view/ViewGroup;
.implements Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
.implements Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
.source "NotificationStackScrollLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;,
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;,
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;,
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static INVALID_POINTER:I = -1

.field private final static RUBBER_BAND_FACTOR_AFTER_EXPAND:F = 0.15F

.field private final static RUBBER_BAND_FACTOR_NORMAL:F = 0.35F

.field private final static RUBBER_BAND_FACTOR_ON_PANEL_EXPAND:F = 0.21F

.field private final static TAG:Ljava/lang/String; = "NotificationStackScrollLayout"

.field private mActivateNeedsAnimation:Z

.field private mActivePointerId:I

.field private mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;

.field private mAnimationEvents:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;"
    }
  .end annotation
.end field

.field private mAnimationsEnabled:Z

.field private mBottomStackPeekSize:I

.field private mBottomStackSlowDownHeight:I

.field private mChangePositionInProgress:Z

.field private mChildrenChangingPositions:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mChildrenToAddAnimated:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mChildrenToRemoveAnimated:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mChildrenUpdateRequested:Z

.field private mChildrenUpdater:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private mCollapseSecondCardPadding:I

.field private mCollapsedSize:I

.field private mContentHeight:I

.field private mCurrentStackHeight:I

.field private mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;

.field private mDarkAnimationOriginIndex:I

.field private mDarkNeedsAnimation:Z

.field private mDebugPaint:Landroid/graphics/Paint;

.field private mDelegateToScrollView:Z

.field private mDimmedNeedsAnimation:Z

.field private mDisallowScrollingInThisMotion:Z

.field private mDismissAllInProgress:Z

.field private mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;

.field private mDontReportNextOverScroll:Z

.field private mDownX:I

.field private mDragAnimPendingChildren:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;

.field private mEverythingNeedsAnimation:Z

.field private mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;

.field private mExpandedInThisMotion:Z

.field private mExpandingNotification:Z

.field private mFromMoreCardAdditions:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mGoToFullShadeDelay:J

.field private mGoToFullShadeNeedsAnimation:Z

.field private mHideSensitiveNeedsAnimation:Z

.field private mInitialTouchX:F

.field private mInitialTouchY:F

.field private mInterceptDelegateEnabled:Z

.field private mIntrinsicPadding:I

.field private mIsBeingDragged:Z

.field private mIsExpanded:Z

.field private mIsExpansionChanging:Z

.field private mLastMotionY:I

.field private mLastSetStackHeight:F

.field private mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;

.field private mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;

.field private mMaxLayoutHeight:I

.field private mMaxOverScroll:F

.field private mMaxScrollAfterExpand:I

.field private mMaximumVelocity:I

.field private mMinTopOverScrollToEscape:F

.field private mMinimumVelocity:I

.field private mNeedViewResizeAnimation:Z

.field private mNeedsAnimation:Z

.field private mNotificationTopPadding:I

.field private mOnEmptySpaceClickListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;

.field private mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;

.field private mOnlyScrollingInThisMotion:Z

.field private mOverScrolledBottomPixels:F

.field private mOverScrolledTopPixels:F

.field private mOverflingDistance:I

.field private mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;

.field private mOwnScrollY:I

.field private mPaddingBetweenElements:I

.field private mPaddingBetweenElementsDimmed:I

.field private mPaddingBetweenElementsNormal:I

.field private mPhoneStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;

.field private mRequestViewResizeAnimationOnLayout:Z

.field private mScrollView:Landroid/view/ViewGroup;

.field private mScrolledToTopOnFirstDown:Z

.field private mScroller:Landroid/widget/OverScroller;

.field private mScrollingEnabled:Z

.field private mSidePaddings:I

.field private mSnappedBackChildren:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;

.field private mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;

.field private final mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;

.field private mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;

.field private mSwipedOutViews:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mSwipingInProgress:Z

.field private mTempInt2:[I

.field private mTopPadding:I

.field private mTopPaddingNeedsAnimation:Z

.field private mTopPaddingOverflow:F

.field private mTouchIsClick:Z

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 219
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 220
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 223
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 224
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 227
    const/4 v0, 0
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 228
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 9
  .prologue
  .line 232
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 75
    const v0, 2147483647
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackHeight:I
  .line 120
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;-><init>(Landroid/view/ViewGroup;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
  .line 121
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
  .line 122
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
  .line 123
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToRemoveAnimated:Ljava/util/ArrayList;
  .line 124
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSnappedBackChildren:Ljava/util/ArrayList;
  .line 125
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
  .line 126
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenChangingPositions:Ljava/util/ArrayList;
  .line 127
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mFromMoreCardAdditions:Ljava/util/HashSet;
  .line 128
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
  .line 130
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipedOutViews:Ljava/util/ArrayList;
  .line 131
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
  .line 157
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
  .line 205
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenUpdater:Landroid/view/ViewTreeObserver$OnPreDrawListener;
  .line 216
    const/4 v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
  .line 233
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_max_height:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 235
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v2, v3, p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;II)V
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->setEventSource(Landroid/view/View;)V
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->setScrollAdapter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/ScrollAdapter;)V
  .line 240
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    const/4 v1, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v1, p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;-><init>(ILcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setLongPressListener(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;)V
  .line 242
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initView(Landroid/content/Context;)V
  .line 250
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .registers 1
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateChildren()V
    return-void
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;Z)Z
  .registers 2
  .prologue
  .line 57
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenUpdateRequested:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
  .registers 2
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .registers 1
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
  .registers 2
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 2
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
    return-void
.end method

.method private applyCurrentState()V
  .registers 2
  .prologue
  .line 2155
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->apply()V
  .line 2156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;
    if-eqz v0, :L0
  .line 2157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;->onChildLocationsChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  :L0
  .line 2159
    return-void
.end method

.method private clampPadding(I)I
  .registers 3
  .prologue
  .line 1440
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIntrinsicPadding:I
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method private clampScrollPosition()V
  .registers 3
  .prologue
  .line 436
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v0
  .line 437
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-ge v0, v1, :L0
  .line 438
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  :L0
  .line 440
    return-void
.end method

.method private customScrollTo(I)V
  .registers 2
  .prologue
  .line 1176
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1177
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateChildren()V
  .line 1178
    return-void
.end method

.method private dispatchDownEventToScroller(Landroid/view/MotionEvent;)V
  .registers 4
  .prologue
  .line 769
    invoke-static { p1 }, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    move-result-object v0
  .line 770
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/MotionEvent;->setAction(I)V
  .line 771
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onScrollTouch(Landroid/view/MotionEvent;)Z
  .line 772
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->recycle()V
  .line 773
    return-void
.end method

.method private endDrag()V
  .registers 5
  .prologue
    const/4 v3, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 1468
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 1470
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->recycleVelocityTracker()V
  .line 1472
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 1473
    invoke-virtual { p0, v1, v2, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  :L0
  .line 1475
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
    cmpl-float v0, v0, v1
    if-lez v0, :L1
  .line 1476
    invoke-virtual { p0, v1, v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  :L1
  .line 1478
    return-void
.end method

.method private findDarkAnimationOriginIndex(Landroid/graphics/PointF;)I
  .registers 6
  .prologue
    const/4 v0, -1
  .line 2229
    if-eqz p1, :L0
    iget v1, p1, Landroid/graphics/PointF;->y:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    add-float/2addr v2, v3
    cmpg-float v1, v1, v2
    if-gez v1, :L1
  :L0
  .line 2239
    return v0
  :L1
  .line 2232
    iget v1, p1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getBottomMostNotificationBottom()F
    move-result v2
    cmpl-float v1, v1, v2
    if-lez v1, :L2
  .line 2233
    const/4 v0, -2
    goto :L0
  :L2
  .line 2235
    iget v1, p1, Landroid/graphics/PointF;->x:F
    iget v2, p1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getClosestChildAtRawPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v1
  .line 2236
    if-eqz v1, :L0
  .line 2237
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneIndex(Landroid/view/View;)I
    move-result v0
    goto :L0
.end method

.method private fling(I)V
  .registers 13
  .prologue
    const/high16 v7, 0x447a0000
    const/4 v3, 1
    const/4 v6, 0
    const/4 v5, 0
  .line 1353
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1354
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v4
  .line 1356
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
  .line 1357
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v1
  .line 1358
    if-gez p1, :L2
    cmpl-float v2, v0, v6
    if-lez v2, :L2
  .line 1359
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    float-to-int v2, v0
    sub-int/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1360
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDontReportNextOverScroll:Z
  .line 1361
    invoke-virtual { p0, v6, v3, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  .line 1362
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v7
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getRubberBandFactor(Z)F
    move-result v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverflingDistance:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxOverScroll:F
  :L0
  .line 1374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1375
    invoke-static { v5, v4 }, Ljava/lang/Math;->max(II)I
    move-result v8
    const v10, 1073741823
    move v4, p1
    move v6, v5
    move v7, v5
    move v9, v5
  .line 1374
    invoke-virtual/range { v0 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  .line 1377
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->postInvalidateOnAnimation()V
  :L1
  .line 1379
    return-void
  :L2
  .line 1364
    if-lez p1, :L3
    cmpl-float v0, v1, v6
    if-lez v0, :L3
  .line 1365
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    int-to-float v0, v0
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1366
    invoke-virtual { p0, v6, v5, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  .line 1367
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v7
  .line 1368
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getRubberBandFactor(Z)F
    move-result v2
    mul-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverflingDistance:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxOverScroll:F
    goto :L0
  :L3
  .line 1372
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxOverScroll:F
    goto :L0
.end method

.method private generateActivateEvent()V
  .registers 5
  .prologue
  .line 1820
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivateNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1821
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/4 v3, 6
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1824
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivateNeedsAnimation:Z
  .line 1825
    return-void
.end method

.method private generateAnimateEverythingEvent()V
  .registers 5
  .prologue
  .line 1828
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEverythingNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1829
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/16 v3, 13
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1832
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEverythingNeedsAnimation:Z
  .line 1833
    return-void
.end method

.method private generateChildAdditionEvents()V
  .registers 8
  .prologue
    const/4 v6, 0
  .line 1797
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1798
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mFromMoreCardAdditions:Ljava/util/HashSet;
    invoke-virtual { v2, v0 }, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 1799
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const-wide/16 v4, 360
    invoke-direct { v3, v0, v6, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;IJ)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 1803
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    invoke-direct { v3, v0, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 1807
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1808
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mFromMoreCardAdditions:Ljava/util/HashSet;
    invoke-virtual { v0 }, Ljava/util/HashSet;->clear()V
  .line 1809
    return-void
.end method

.method private generateChildHierarchyEvents()V
  .registers 2
  .prologue
  .line 1732
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateChildRemovalEvents()V
  .line 1733
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateChildAdditionEvents()V
  .line 1734
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generatePositionChangeEvents()V
  .line 1735
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateSnapBackEvents()V
  .line 1736
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateDragEvents()V
  .line 1737
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateTopPaddingEvent()V
  .line 1738
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateActivateEvent()V
  .line 1739
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateDimmedEvent()V
  .line 1740
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateHideSensitiveEvent()V
  .line 1741
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateDarkEvent()V
  .line 1742
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateGoToFullShadeEvent()V
  .line 1743
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateViewResizeEvent()V
  .line 1744
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateAnimateEverythingEvent()V
  .line 1745
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  .line 1746
    return-void
.end method

.method private generateChildRemovalEvents()V
  .registers 5
  .prologue
  .line 1773
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToRemoveAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1774
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipedOutViews:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v1
  .line 1775
    if-eqz v1, :L2
  .line 1776
    const/4 v1, 2
  :L1
  .line 1778
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    invoke-direct { v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
  .line 1781
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getFirstChildBelowTranlsationY(F)Landroid/view/View;
    move-result-object v0
    iput-object v0, v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->viewAfterChangingView:Landroid/view/View;
  .line 1782
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 1777
    const/4 v1, 1
    goto :L1
  :L3
  .line 1784
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipedOutViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1785
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToRemoveAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1786
    return-void
.end method

.method private generateDarkEvent()V
  .registers 4
  .prologue
  .line 1852
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDarkNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1853
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v1, 0
    const/16 v2, 9
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
  .line 1854
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDarkAnimationOriginIndex:I
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->darkAnimationOriginIndex:I
  .line 1855
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1857
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDarkNeedsAnimation:Z
  .line 1858
    return-void
.end method

.method private generateDimmedEvent()V
  .registers 5
  .prologue
  .line 1836
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDimmedNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1837
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/4 v3, 7
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1840
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDimmedNeedsAnimation:Z
  .line 1841
    return-void
.end method

.method private generateDragEvents()V
  .registers 6
  .prologue
  .line 1765
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1766
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v4, 4
    invoke-direct { v3, v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 1769
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1770
    return-void
.end method

.method private generateGoToFullShadeEvent()V
  .registers 5
  .prologue
  .line 1861
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1862
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/16 v3, 10
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1865
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeNeedsAnimation:Z
  .line 1866
    return-void
.end method

.method private generateHideSensitiveEvent()V
  .registers 5
  .prologue
  .line 1844
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mHideSensitiveNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1845
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/16 v3, 11
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1848
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mHideSensitiveNeedsAnimation:Z
  .line 1849
    return-void
.end method

.method private generatePositionChangeEvents()V
  .registers 6
  .prologue
  .line 1789
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenChangingPositions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1790
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/16 v4, 8
    invoke-direct { v3, v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 1793
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenChangingPositions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1794
    return-void
.end method

.method private generateRemoveAnimation(Landroid/view/View;)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 1574
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v2, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v2, :L2
  .line 1575
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L1
  .line 1577
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToRemoveAnimated:Ljava/util/ArrayList;
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1578
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 1586
    return v0
  :L1
  .line 1581
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 1582
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mFromMoreCardAdditions:Ljava/util/HashSet;
    invoke-virtual { v0, p1 }, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    move v0, v1
  .line 1583
    goto :L0
  :L2
    move v0, v1
  .line 1586
    goto :L0
.end method

.method private generateSnapBackEvents()V
  .registers 6
  .prologue
  .line 1757
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSnappedBackChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 1758
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v4, 5
    invoke-direct { v3, v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 1761
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSnappedBackChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1762
    return-void
.end method

.method private generateTopPaddingEvent()V
  .registers 5
  .prologue
  .line 1812
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1813
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/4 v3, 3
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1816
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingNeedsAnimation:Z
  .line 1817
    return-void
.end method

.method private generateViewResizeEvent()V
  .registers 5
  .prologue
  .line 1749
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedViewResizeAnimation:Z
    if-eqz v0, :L0
  .line 1750
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    const/4 v2, 0
    const/16 v3, 12
    invoke-direct { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;-><init>(Landroid/view/View;I)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 1753
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedViewResizeAnimation:Z
  .line 1754
    return-void
.end method

.method private getFirstChildBelowTranlsationY(F)Landroid/view/View;
  .registers 7
  .prologue
  .line 1267
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
  .line 1268
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 1269
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1270
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v3
    cmpl-float v3, v3, p1
    if-ltz v3, :L2
  :L1
  .line 1274
    return-object v0
  :L2
  .line 1268
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1274
    const/4 v0, 0
    goto :L1
.end method

.method private getFirstChildNotGone()Landroid/view/View;
  .registers 6
  .prologue
  .line 1252
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
  .line 1253
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 1254
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1255
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
  :L1
  .line 1259
    return-object v0
  :L2
  .line 1253
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1259
    const/4 v0, 0
    goto :L1
.end method

.method private getIntrinsicHeight(Landroid/view/View;)I
  .registers 3
  .prologue
  .line 1610
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v0, :L1
  .line 1611
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 1612
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getIntrinsicHeight()I
    move-result v0
  :L0
  .line 1614
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    goto :L0
.end method

.method private getLayoutHeight()I
  .registers 3
  .prologue
  .line 504
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackHeight:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
.end method

.method private getMaxExpandHeight(Landroid/view/View;)I
  .registers 3
  .prologue
  .line 1313
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L1
  .line 1314
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 1315
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v0
  :L0
  .line 1317
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    goto :L0
.end method

.method private getNotGoneIndex(Landroid/view/View;)I
  .registers 7
  .prologue
    const/4 v2, 0
  .line 2244
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    move v1, v2
    move v0, v2
  :L0
  .line 2246
    if-ge v1, v3, :L4
  .line 2247
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2248
    if-ne p1, v2, :L2
  :L1
  .line 2255
    return v0
  :L2
  .line 2251
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v2
    const/16 v4, 8
    if-eq v2, v4, :L3
  .line 2252
    add-int/lit8 v0, v0, 1
  :L3
  .line 2246
    add-int/lit8 v1, v1, 1
    goto :L0
  :L4
  .line 2255
    const/4 v0, -1
    goto :L1
.end method

.method private getPositionInLinearLayout(Landroid/view/View;)I
  .registers 8
  .prologue
    const/4 v1, 0
  .line 1618
    move v0, v1
    move v2, v1
  :L0
  .line 1619
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L4
  .line 1620
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 1621
    if-ne v3, p1, :L2
  :L1
  .line 1631
    return v2
  :L2
  .line 1624
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-eq v4, v5, :L3
  .line 1625
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getIntrinsicHeight(Landroid/view/View;)I
    move-result v3
    add-int/2addr v2, v3
  .line 1626
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-ge v0, v3, :L3
  .line 1627
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElements:I
    add-int/2addr v2, v3
  :L3
  .line 1619
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
    move v2, v1
  .line 1631
    goto :L1
.end method

.method private getRubberBandFactor(Z)F
  .registers 4
  .prologue
    const v0, 1051931443
  .line 1444
    if-nez p1, :L1
  :L0
  .line 1454
    return v0
  :L1
  .line 1447
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-eqz v1, :L2
  .line 1448
    const v0, 1041865114
    goto :L0
  :L2
  .line 1449
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpansionChanging:Z
    if-eqz v1, :L3
  .line 1450
    const v0, 1045891645
    goto :L0
  :L3
  .line 1451
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrolledToTopOnFirstDown:Z
    if-eqz v1, :L0
  .line 1452
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method private getScrollRange()I
  .registers 5
  .prologue
    const/4 v1, 0
  .line 1231
  .line 1232
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getFirstChildNotGone()Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 1233
    if-eqz v0, :L1
  .line 1234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContentHeight()I
    move-result v2
  .line 1235
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getMaxExpandHeight(Landroid/view/View;)I
    move-result v3
  .line 1236
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
    sub-int v0, v2, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    add-int/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackSlowDownHeight:I
    add-int/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1238
    if-lez v0, :L0
  .line 1239
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLastChildNotGone()Landroid/view/View;
  .line 1242
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapsedSize:I
    sub-int v1, v3, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 1245
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method private handleEmptySpaceClick(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 1517
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 1531
    return-void
  :L1
  .line 1519
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchIsClick:Z
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchY:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-gtz v0, :L2
  .line 1520
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchX:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  :L2
  .line 1521
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchIsClick:Z
    goto :L0
  :L3
  .line 1525
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPhoneStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchIsClick:Z
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchX:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchY:F
  .line 1526
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isBelowLastNotification(FF)Z
    move-result v0
    if-eqz v0, :L0
  .line 1527
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnEmptySpaceClickListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchX:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchY:F
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;->onEmptySpaceClicked(FF)V
    goto :L0
  .line 1517
  :L4
  .packed-switch 1
    :L3
    :L1
  .end packed-switch
.end method

.method private initDownStates(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 1534
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L1
  .line 1535
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
  .line 1536
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L2
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnlyScrollingInThisMotion:Z
  .line 1537
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDisallowScrollingInThisMotion:Z
  .line 1538
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchIsClick:Z
  .line 1539
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchX:F
  .line 1540
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInitialTouchY:F
  :L1
  .line 1542
    return-void
  :L2
    move v0, v2
  .line 1536
    goto :L0
.end method

.method private initOrResetVelocityTracker()V
  .registers 2
  .prologue
  .line 1010
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 1011
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 1015
    return-void
  :L1
  .line 1013
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
    goto :L0
.end method

.method private initVelocityTrackerIfNotExists()V
  .registers 2
  .prologue
  .line 997
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 998
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 1000
    return-void
.end method

.method private initView(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 270
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
  .line 271
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setFocusable(Z)V
  .line 272
    const/high16 v0, 0x40000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setDescendantFocusability(I)V
  .line 273
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setClipChildren(Z)V
  .line 274
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 275
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
  .line 276
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMinimumVelocity:I
  .line 277
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaximumVelocity:I
  .line 278
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverflingDistance:I
  .line 280
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_side_padding:I
  .line 281
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSidePaddings:I
  .line 282
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
  .line 283
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapsedSize:I
  .line 284
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->bottom_stack_peek_amount:I
  .line 285
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
  .line 286
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isDimmed()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->setDimmed(Z)V
  .line 288
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_padding_dimmed:I
  .line 289
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElementsDimmed:I
  .line 290
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_padding:I
  .line 291
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElementsNormal:I
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isDimmed()Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updatePadding(Z)V
  .line 293
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->min_top_overscroll_to_qs:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMinTopOverScrollToEscape:F
  .line 295
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notifications_top_padding:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNotificationTopPadding:I
  .line 297
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_collapse_second_card_padding:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
  .line 299
    return-void
.end method

.method private isBelowLastNotification(FF)Z
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 2403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLastChildNotGone()Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 2404
    if-nez v0, :L3
  .line 2405
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIntrinsicPadding:I
    int-to-float v0, v0
    cmpl-float v0, p2, v0
    if-lez v0, :L2
    move v0, v1
  :L0
    move v1, v0
  :L1
  .line 2414
    return v1
  :L2
    move v0, v2
  .line 2405
    goto :L0
  :L3
  .line 2407
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    if-eq v0, v3, :L4
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    if-eq v0, v3, :L4
  .line 2408
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getY()F
    move-result v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, v3
    cmpl-float v0, p2, v0
    if-gtz v0, :L1
    move v1, v2
    goto :L1
  :L4
  .line 2409
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    if-ne v0, v3, :L5
  .line 2410
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->getY()F
    move-result v0
    cmpl-float v0, p2, v0
    if-gtz v0, :L1
    move v1, v2
    goto :L1
  :L5
  .line 2412
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getY()F
    move-result v3
  .line 2413
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getActualHeight()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, v3
    cmpl-float v0, p2, v0
    if-lez v0, :L9
    move v0, v1
  :L6
  .line 2414
    if-nez v0, :L7
    cmpl-float v0, p2, v3
    if-lez v0, :L8
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
  .line 2415
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getX()F
    move-result v4
    sub-float v4, p1, v4
    sub-float v3, p2, v3
    invoke-virtual { v0, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->isOnEmptySpace(FF)Z
    move-result v0
    if-eqz v0, :L8
  :L7
    move v2, v1
  :L8
    move v1, v2
  .line 2414
    goto :L1
  :L9
    move v0, v2
  .line 2413
    goto :L6
.end method

.method private isCurrentlyAnimating()Z
  .registers 2
  .prologue
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->isRunning()Z
    move-result v0
    return v0
.end method

.method private isInContentBounds(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 1981
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isInContentBounds(F)Z
    move-result v0
    return v0
.end method

.method private isRubberbanded(Z)Z
  .registers 3
  .prologue
  .line 1463
    if-eqz p1, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpansionChanging:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrolledToTopOnFirstDown:Z
    if-nez v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private isScrollingEnabled()Z
  .registers 2
  .prologue
  .line 691
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollingEnabled:Z
    return v0
.end method

.method private needsHeightAdaption()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 406
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v1
    if-le v1, v0, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 3
  .prologue
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    if-eqz v0, :L0
  .line 312
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;->onHeightChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L0
  .line 314
    return-void
.end method

.method private notifyOverscrollTopListener(FZ)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1144
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    const/high16 v0, 0x3f800000
    cmpl-float v0, p1, v0
    if-lez v0, :L2
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->onlyObserveMovements(Z)V
  .line 1145
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDontReportNextOverScroll:Z
    if-eqz v0, :L3
  .line 1146
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDontReportNextOverScroll:Z
  :L1
  .line 1152
    return-void
  :L2
    move v0, v1
  .line 1144
    goto :L0
  :L3
  .line 1149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
    if-eqz v0, :L1
  .line 1150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
    invoke-interface { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;->onOverscrollTopChanged(FZ)V
    goto :L1
.end method

.method private onInterceptTouchEventScroll(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v0, 1
    const/4 v4, -1
    const/4 v3, 0
  .line 1869
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrollingEnabled()Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 1974
    return v3
  :L1
  .line 1883
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
  .line 1884
    const/4 v2, 2
    if-ne v1, v2, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-eqz v2, :L2
    move v3, v0
  .line 1885
    goto :L0
  :L2
  .line 1888
    and-int/lit16 v1, v1, 255
    packed-switch v1, :L11
  :L3
  .line 1974
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    goto :L0
  :L4
  .line 1899
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 1900
    if-eq v1, v4, :L3
  .line 1905
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v2
  .line 1906
    if-ne v2, v4, :L5
  .line 1907
    const-string v0, "NotificationStackScrollLayout"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Invalid pointerId="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " in onInterceptTouchEvent"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L3
  :L5
  .line 1912
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
  .line 1913
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    float-to-int v2, v2
  .line 1914
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
    sub-int v3, v1, v3
    invoke-static { v3 }, Ljava/lang/Math;->abs(I)I
    move-result v3
  .line 1915
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
    sub-int v4, v2, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v4
  .line 1916
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    if-le v3, v5, :L3
    if-le v3, v4, :L3
  .line 1917
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 1918
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 1919
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
  .line 1920
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initVelocityTrackerIfNotExists()V
  .line 1921
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    goto :L3
  :L6
  .line 1927
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 1928
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    int-to-float v4, v1
    invoke-virtual { p0, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v2
    if-nez v2, :L7
  .line 1929
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 1930
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->recycleVelocityTracker()V
    goto :L3
  :L7
  .line 1938
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 1939
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
  .line 1940
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 1941
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrolledToTop()Z
    move-result v1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrolledToTopOnFirstDown:Z
  .line 1943
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initOrResetVelocityTracker()V
  .line 1944
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 1950
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v1
    if-nez v1, :L8
    move v3, v0
  :L8
  .line 1951
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
    goto/16 :L3
  :L9
  .line 1958
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 1959
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 1960
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->recycleVelocityTracker()V
  .line 1961
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L3
  .line 1962
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->postInvalidateOnAnimation()V
    goto/16 :L3
  :L10
  .line 1966
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L3
  .line 1888
  :L11
  .packed-switch 0
    :L6
    :L9
    :L4
    :L9
    :L3
    :L3
    :L10
  .end packed-switch
.end method

.method private onOverScrollFling(ZI)V
  .registers 6
  .prologue
    const/4 v2, 1
  .line 908
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
    if-eqz v0, :L0
  .line 909
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
    int-to-float v1, p2
    invoke-interface { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;->flingTopOverscroll(FZ)V
  :L0
  .line 911
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDontReportNextOverScroll:Z
  .line 912
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  .line 913
    return-void
.end method

.method private onScrollTouch(Landroid/view/MotionEvent;)Z
  .registers 13
  .prologue
    const/4 v7, 0
    const/4 v10, -1
    const/4 v9, 1
    const/4 v1, 0
  .line 776
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrollingEnabled()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 904
    return v1
  :L1
  .line 779
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initVelocityTrackerIfNotExists()V
  .line 780
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 782
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 784
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L24
  :L2
    move v1, v9
  .line 904
    goto :L0
  :L3
  .line 786
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isInContentBounds(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L0
  .line 789
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L6
    move v0, v9
  :L4
  .line 790
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 796
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L5
  .line 797
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0, v9 }, Landroid/widget/OverScroller;->forceFinished(Z)V
  :L5
  .line 801
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 802
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
  .line 803
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    goto :L2
  :L6
    move v0, v1
  .line 789
    goto :L4
  :L7
  .line 807
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 808
    if-ne v0, v10, :L8
  .line 809
    const-string v0, "NotificationStackScrollLayout"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Invalid pointerId="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " in onTouchEvent"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L2
  :L8
  .line 813
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
    float-to-int v2, v2
  .line 814
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    float-to-int v3, v0
  .line 815
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
    sub-int/2addr v0, v2
  .line 816
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
    sub-int/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->abs(I)I
    move-result v3
  .line 817
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v4
  .line 818
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-nez v5, :L9
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    if-le v4, v5, :L9
    if-le v4, v3, :L9
  .line 819
    invoke-direct { p0, v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsBeingDragged(Z)V
  .line 820
    if-lez v0, :L12
  .line 821
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    sub-int/2addr v0, v3
  :L9
  .line 826
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-eqz v3, :L2
  .line 828
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 829
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v6
  .line 830
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-eqz v2, :L10
  .line 831
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxScrollAfterExpand:I
    invoke-static { v6, v2 }, Ljava/lang/Math;->min(II)I
    move-result v6
  :L10
  .line 835
    if-gez v0, :L13
  .line 836
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->overScrollDown(I)F
    move-result v0
  :L11
  .line 843
    cmpl-float v2, v0, v7
    if-eqz v2, :L2
  .line 846
    float-to-int v2, v0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 847
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v0
    div-int/lit8 v8, v0, 2
    move-object v0, p0
    move v3, v1
    move v5, v1
    move v7, v1
  .line 846
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->overScrollBy(IIIIIIIIZ)Z
    goto/16 :L2
  :L12
  .line 823
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTouchSlop:I
    add-int/2addr v0, v3
    goto :L9
  :L13
  .line 838
    invoke-direct { p0, v0, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->overScrollUp(II)F
    move-result v0
    goto :L11
  :L14
  .line 852
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-eqz v0, :L2
  .line 853
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 854
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 855
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
  .line 857
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->shouldOverScrollFling(I)Z
    move-result v2
    if-eqz v2, :L16
  .line 858
    invoke-direct { p0, v9, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onOverScrollFling(ZI)V
  :L15
  .line 877
    iput v10, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 878
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->endDrag()V
    goto/16 :L2
  :L16
  .line 860
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
    if-lez v2, :L15
  .line 861
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMinimumVelocity:I
    if-le v2, v3, :L19
  .line 862
    invoke-virtual { p0, v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v2
  .line 863
    cmpl-float v2, v2, v7
    if-eqz v2, :L17
    if-lez v0, :L18
  :L17
  .line 864
    neg-int v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->fling(I)V
    goto :L15
  :L18
  .line 866
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onOverScrollFling(ZI)V
    goto :L15
  :L19
  .line 869
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 870
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
  .line 869
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L15
  .line 871
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->postInvalidateOnAnimation()V
    goto :L15
  :L20
  .line 883
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
    if-lez v0, :L2
  .line 884
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L21
  .line 885
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->postInvalidateOnAnimation()V
  :L21
  .line 887
    iput v10, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 888
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->endDrag()V
    goto/16 :L2
  :L22
  .line 892
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 893
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 894
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
  .line 895
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    goto/16 :L2
  :L23
  .line 899
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .line 900
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 901
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDownX:I
    goto/16 :L2
  .line 784
  :L24
  .packed-switch 0
    :L3
    :L14
    :L7
    :L20
    :L2
    :L22
    :L23
  .end packed-switch
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 980
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 982
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 983
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 987
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 988
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastMotionY:I
  .line 989
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivePointerId:I
  .line 990
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 991
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 994
    return-void
  :L2
  .line 987
    const/4 v0, 0
    goto :L0
.end method

.method private overScrollDown(I)F
  .registers 8
  .prologue
    const/4 v5, 1
    const/4 v1, 0
    const/4 v4, 0
  .line 956
    invoke-static { p1, v4 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 957
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v2
  .line 958
    int-to-float v0, v0
    add-float/2addr v0, v2
  .line 959
    cmpl-float v2, v2, v1
    if-lez v2, :L0
  .line 960
    invoke-virtual { p0, v0, v4, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  :L0
  .line 965
    cmpg-float v2, v0, v1
    if-gez v2, :L3
  :L1
  .line 966
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    int-to-float v2, v2
    add-float/2addr v2, v0
  .line 967
    cmpg-float v3, v2, v1
    if-gez v3, :L4
  .line 968
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrolledPixels(Z)F
    move-result v0
  .line 970
    sub-float/2addr v0, v2
    invoke-virtual { p0, v0, v5, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrolledPixels(FZZ)V
  .line 973
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  :L2
  .line 976
    return v1
  :L3
    move v0, v1
  .line 965
    goto :L1
  :L4
    move v1, v0
    goto :L2
.end method

.method private overScrollUp(II)F
  .registers 8
  .prologue
    const/4 v3, 1
    const/4 v1, 0
    const/4 v4, 0
  .line 923
    invoke-static { p1, v4 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 924
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v2
  .line 925
    int-to-float v0, v0
    sub-float v0, v2, v0
  .line 926
    cmpl-float v2, v2, v1
    if-lez v2, :L0
  .line 927
    invoke-virtual { p0, v0, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  :L0
  .line 932
    cmpg-float v2, v0, v1
    if-gez v2, :L4
    neg-float v0, v0
  :L1
  .line 933
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    int-to-float v2, v2
    add-float/2addr v2, v0
  .line 934
    int-to-float v3, p2
    cmpl-float v3, v2, v3
    if-lez v3, :L5
  .line 935
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v0, :L2
  .line 936
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrolledPixels(Z)F
    move-result v0
  .line 938
    add-float/2addr v0, v2
    int-to-float v2, p2
    sub-float/2addr v0, v2
    invoke-virtual { p0, v0, v4, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrolledPixels(FZZ)V
  :L2
  .line 942
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  :L3
  .line 945
    return v1
  :L4
    move v0, v1
  .line 932
    goto :L1
  :L5
    move v1, v0
    goto :L3
.end method

.method private recycleVelocityTracker()V
  .registers 2
  .prologue
  .line 1003
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 1004
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 1005
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 1007
    return-void
.end method

.method private requestAnimationOnViewResize()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 347
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mRequestViewResizeAnimationOnLayout:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 348
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedViewResizeAnimation:Z
  .line 349
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 351
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mRequestViewResizeAnimationOnLayout:Z
  .line 352
    return-void
.end method

.method private requestChildrenUpdate()V
  .registers 3
  .prologue
  .line 424
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenUpdateRequested:Z
    if-nez v0, :L0
  .line 425
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenUpdater:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 426
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenUpdateRequested:Z
  .line 427
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->invalidate()V
  :L0
  .line 429
    return-void
.end method

.method private setIsBeingDragged(Z)V
  .registers 3
  .prologue
  .line 1992
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
  .line 1993
    if-eqz p1, :L0
  .line 1994
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 1995
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
  :L0
  .line 1997
    return-void
.end method

.method private setIsExpanded(Z)V
  .registers 4
  .prologue
  .line 2053
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eq p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 2054
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
  .line 2055
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->setIsExpanded(Z)V
  .line 2056
    if-eqz v0, :L1
  .line 2057
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateNotificationAnimationStates()V
  :L1
  .line 2059
    return-void
  :L2
  .line 2053
    const/4 v0, 0
    goto :L0
.end method

.method private setMaxLayoutHeight(I)V
  .registers 2
  .prologue
  .line 392
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
  .line 393
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAlgorithmHeightAndPadding()V
  .line 394
    return-void
.end method

.method private setOverScrollAmountInternal(FZZZ)V
  .registers 7
  .prologue
  .line 1130
    const/4 v0, 0
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 1131
    if-eqz p3, :L1
  .line 1132
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    invoke-virtual { v1, v0, p2, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->animateOverScrollToAmount(FZZ)V
  :L0
  .line 1141
    return-void
  :L1
  .line 1134
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getRubberBandFactor(Z)F
    move-result v1
    div-float v1, v0, v1
    invoke-direct { p0, v1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrolledPixels(FZ)V
  .line 1135
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v1, v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setOverScrollAmount(FZ)V
  .line 1136
    if-eqz p2, :L2
  .line 1137
    invoke-direct { p0, v0, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyOverscrollTopListener(FZ)V
  :L2
  .line 1139
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
    goto :L0
.end method

.method private setOverScrolledPixels(FZ)V
  .registers 3
  .prologue
  .line 1168
    if-eqz p2, :L1
  .line 1169
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverScrolledTopPixels:F
  :L0
  .line 1173
    return-void
  :L1
  .line 1171
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverScrolledBottomPixels:F
    goto :L0
.end method

.method private setSwipingInProgress(Z)V
  .registers 3
  .prologue
  .line 709
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipingInProgress:Z
  .line 710
    if-eqz p1, :L0
  .line 711
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestDisallowInterceptTouchEvent(Z)V
  :L0
  .line 713
    return-void
.end method

.method private setTopPadding(IZ)V
  .registers 5
  .prologue
    const/4 v1, 1
  .line 447
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    if-eq v0, p1, :L1
  .line 448
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
  .line 449
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAlgorithmHeightAndPadding()V
  .line 450
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 451
    if-eqz p2, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L0
  .line 452
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingNeedsAnimation:Z
  .line 453
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 455
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 456
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L1
  .line 458
    return-void
.end method

.method private shouldOverScrollFling(I)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 1386
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v1
  .line 1387
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrolledToTopOnFirstDown:Z
    if-eqz v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v2, :L1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMinTopOverScrollToEscape:F
    cmpl-float v1, v1, v2
    if-lez v1, :L1
    if-lez p1, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private springBack()V
  .registers 6
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 1208
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v4
  .line 1209
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-gtz v0, :L5
    move v0, v1
  :L0
  .line 1210
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-lt v3, v4, :L6
    move v3, v1
  :L1
  .line 1211
    if-nez v0, :L2
    if-eqz v3, :L4
  :L2
  .line 1214
    if-eqz v0, :L7
  .line 1216
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    neg-int v0, v0
    int-to-float v0, v0
  .line 1217
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1218
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDontReportNextOverScroll:Z
    move v3, v1
  :L3
  .line 1224
    invoke-virtual { p0, v0, v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  .line 1225
    const/4 v0, 0
    invoke-virtual { p0, v0, v3, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
  .line 1226
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0, v1 }, Landroid/widget/OverScroller;->forceFinished(Z)V
  :L4
  .line 1228
    return-void
  :L5
    move v0, v2
  .line 1209
    goto :L0
  :L6
    move v3, v2
  .line 1210
    goto :L1
  :L7
  .line 1221
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    sub-int/2addr v0, v4
    int-to-float v0, v0
  .line 1222
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    move v3, v2
    goto :L3
.end method

.method private startAnimationToState()V
  .registers 7
  .prologue
  .line 1717
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
    if-eqz v0, :L0
  .line 1718
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateChildHierarchyEvents()V
  .line 1719
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 1721
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isCurrentlyAnimating()Z
    move-result v0
    if-eqz v0, :L3
  :L1
  .line 1722
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    iget-wide v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeDelay:J
    invoke-virtual { v0, v1, v2, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAnimationForEvents(Ljava/util/ArrayList;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;J)V
  .line 1724
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationEvents:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L2
  .line 1728
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeDelay:J
  .line 1729
    return-void
  :L3
  .line 1726
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->applyCurrentState()V
    goto :L2
.end method

.method private transformTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;Landroid/view/View;)V
  .registers 6
  .prologue
  .line 1481
    invoke-virtual { p2 }, Landroid/view/View;->getX()F
    move-result v0
    invoke-virtual { p2 }, Landroid/view/View;->getY()F
    move-result v1
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 1482
    invoke-virtual { p3 }, Landroid/view/View;->getX()F
    move-result v0
    neg-float v0, v0
    invoke-virtual { p3 }, Landroid/view/View;->getY()F
    move-result v1
    neg-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 1483
    return-void
.end method

.method private updateAlgorithmHeightAndPadding()V
  .registers 3
  .prologue
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLayoutHeight()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->setLayoutHeight(I)V
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->setTopPadding(I)V
  .line 399
    return-void
.end method

.method private updateAnimationState(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 1664
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAnimationState(ZLandroid/view/View;)V
  .line 1665
    return-void
  :L1
  .line 1664
    const/4 v0, 0
    goto :L0
.end method

.method private updateAnimationState(ZLandroid/view/View;)V
  .registers 4
  .prologue
  .line 1669
    instance-of v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L0
  .line 1670
    check-cast p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 1671
    invoke-virtual { p2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconAnimationRunning(Z)V
  :L0
  .line 1673
    return-void
.end method

.method private updateChildren()V
  .registers 4
  .prologue
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setScrollY(I)V
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getStackScrollState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .line 416
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isCurrentlyAnimating()Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
    if-nez v0, :L1
  .line 417
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->applyCurrentState()V
  :L0
  .line 421
    return-void
  :L1
  .line 419
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->startAnimationToState()V
    goto :L0
.end method

.method private updateContentHeight()V
  .registers 6
  .prologue
    const/4 v0, 0
  .line 1325
    move v1, v0
    move v2, v0
  :L0
  .line 1326
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L4
  .line 1327
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1328
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
  .line 1329
    if-eqz v2, :L1
  .line 1331
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElements:I
    add-int/2addr v2, v3
  :L1
  .line 1333
    instance-of v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v3, :L3
  .line 1334
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 1335
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v0
    add-int/2addr v2, v0
  :L2
  .line 1326
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1336
    instance-of v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v3, :L2
  .line 1337
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 1338
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    add-int/2addr v2, v0
    goto :L2
  :L4
  .line 1342
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    add-int/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mContentHeight:I
  .line 1343
    return-void
.end method

.method private updateNotificationAnimationStates()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 1655
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L2
    const/4 v0, 1
  :L0
  .line 1656
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
  :L1
  .line 1657
    if-ge v1, v2, :L3
  .line 1658
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 1659
    invoke-direct { p0, v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAnimationState(ZLandroid/view/View;)V
  .line 1657
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    move v0, v1
  .line 1655
    goto :L0
  :L3
  .line 1661
    return-void
.end method

.method private updatePadding(Z)V
  .registers 3
  .prologue
  .line 302
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->shouldScaleDimmed()Z
    move-result v0
    if-eqz v0, :L1
  .line 303
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElementsDimmed:I
  :L0
  .line 304
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElements:I
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getBottomStackSlowDownLength()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackSlowDownHeight:I
  .line 306
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 307
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 308
    return-void
  :L1
  .line 304
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElementsNormal:I
    goto :L0
.end method

.method private updateScrollPositionOnExpandInBottom(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 5
  .prologue
  .line 2080
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L0
  .line 2081
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 2082
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isUserLocked()Z
    move-result v0
    if-eqz v0, :L0
  .line 2084
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getTranslationY()F
    move-result v0
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getActualHeight()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
  .line 2085
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    sub-int/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackSlowDownHeight:I
    sub-int/2addr v1, v2
  .line 2087
    int-to-float v2, v1
    cmpl-float v2, v0, v2
    if-lez v2, :L0
  .line 2088
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    int-to-float v2, v2
    int-to-float v1, v1
    sub-float/2addr v0, v1
    add-float/2addr v0, v2
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 2089
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDisallowScrollingInThisMotion:Z
  :L0
  .line 2093
    return-void
.end method

.method private updateScrollStateForRemovedChild(Landroid/view/View;)V
  .registers 6
  .prologue
  .line 1595
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getPositionInLinearLayout(Landroid/view/View;)I
    move-result v0
  .line 1596
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getIntrinsicHeight(Landroid/view/View;)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElements:I
    add-int/2addr v1, v2
  .line 1597
    add-int v2, v0, v1
  .line 1598
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-gt v2, v3, :L1
  .line 1601
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  :L0
  .line 1607
    return-void
  :L1
  .line 1602
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-ge v0, v1, :L0
  .line 1605
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    goto :L0
.end method

.method private updateSpeedBump(Z)V
  .registers 5
  .prologue
    const/16 v1, 8
    const/4 v0, 0
  .line 2167
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->getVisibility()I
    move-result v2
    if-eq v2, v1, :L3
    const/4 v2, 1
  :L0
  .line 2168
    if-eq p1, v2, :L2
  .line 2169
    if-eqz p1, :L4
  :L1
  .line 2170
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->setVisibility(I)V
  .line 2171
    if-eqz p1, :L5
  .line 2173
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->setInvisible()V
  :L2
  .line 2179
    return-void
  :L3
    move v2, v0
  .line 2167
    goto :L0
  :L4
    move v0, v1
  .line 2169
    goto :L1
  :L5
  .line 2176
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateRemoveAnimation(Landroid/view/View;)Z
    goto :L2
.end method

.method public canChildBeDismissed(Landroid/view/View;)Z
  .registers 4
  .prologue
  .line 699
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->veto:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 700
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/16 v1, 8
    if-eq v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public canChildBeExpanded(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 655
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L1
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 656
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpandable()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 655
    return v0
  :L1
  .line 656
    const/4 v0, 0
    goto :L0
.end method

.method public cancelExpandHelper()V
  .registers 2
  .prologue
  .line 2192
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->cancel()V
  .line 2193
    return-void
.end method

.method public changeViewPosition(Landroid/view/View;I)V
  .registers 6
  .prologue
    const/4 v2, 1
  .line 1703
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->indexOfChild(Landroid/view/View;)I
    move-result v0
  .line 1704
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-ne v1, p0, :L0
    if-eq v0, p2, :L0
  .line 1705
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChangePositionInProgress:Z
  .line 1706
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeView(Landroid/view/View;)V
  .line 1707
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;I)V
  .line 1708
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChangePositionInProgress:Z
  .line 1709
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/16 v1, 8
    if-eq v0, v1, :L0
  .line 1710
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenChangingPositions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1711
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 1714
    return-void
.end method

.method public computeScroll()V
  .registers 11
  .prologue
    const/4 v5, 0
  .line 1019
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L5
  .line 1021
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v3
  .line 1022
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1023
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v0
  .line 1024
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v2
  .line 1026
    if-ne v3, v0, :L0
    if-eq v4, v2, :L4
  :L0
  .line 1027
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v6
  .line 1028
    if-gez v2, :L1
    if-gez v4, :L2
  :L1
    if-le v2, v6, :L3
    if-gt v4, v6, :L3
  :L2
  .line 1029
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
  .line 1030
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMinimumVelocity:I
    int-to-float v7, v7
    cmpl-float v7, v1, v7
    if-ltz v7, :L3
  .line 1031
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const/high16 v7, 0x447a0000
    div-float/2addr v1, v7
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverflingDistance:I
    int-to-float v7, v7
    mul-float/2addr v1, v7
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxOverScroll:F
  :L3
  .line 1035
    sub-int v1, v0, v3
    sub-int/2addr v2, v4
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxOverScroll:F
    float-to-int v8, v0
    move-object v0, p0
    move v7, v5
    move v9, v5
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->overScrollBy(IIIIIIIIZ)Z
  .line 1037
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-virtual { p0, v0, v1, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onScrollChanged(IIII)V
  :L4
  .line 1041
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->postInvalidateOnAnimation()V
  :L5
  .line 1043
    return-void
.end method

.method public dismissViewAnimated(Landroid/view/View;Ljava/lang/Runnable;IJ)V
  .registers 16
  .prologue
  .line 726
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V
  .line 727
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    const/4 v2, 0
    int-to-long v4, p3
    const/4 v6, 1
    move-object v1, p1
    move-object v3, p2
    move-wide v7, p4
    invoke-virtual/range { v0 .. v8 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->dismissChild(Landroid/view/View;FLjava/lang/Runnable;JZJ)V
  .line 728
    return-void
.end method

.method public expansionStateChanged(Z)V
  .registers 3
  .prologue
  .line 675
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
  .line 676
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v0, :L0
  .line 677
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxScrollAfterExpand:I
  .line 678
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
  :L0
  .line 680
    return-void
.end method

.method public generateAddAnimation(Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 1686
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChangePositionInProgress:Z
    if-nez v0, :L1
  .line 1688
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1689
    if-eqz p2, :L0
  .line 1690
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mFromMoreCardAdditions:Ljava/util/HashSet;
    invoke-virtual { v0, p1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L0
  .line 1692
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L1
  .line 1694
    return-void
.end method

.method public getActivatedChild()Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
  .registers 2
  .prologue
  .line 2151
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getActivatedChild()Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    move-result-object v0
    return-object v0
.end method

.method public getBottomMostNotificationBottom()F
  .registers 7
  .prologue
  .line 2368
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
  .line 2369
    const/4 v1, 0
  .line 2370
    const/4 v0, 0
    move v2, v0
  :L0
    if-ge v2, v3, :L3
  .line 2371
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 2372
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-ne v4, v5, :L2
    move v0, v1
  :L1
  .line 2370
    add-int/lit8 v2, v2, 1
    move v1, v0
    goto :L0
  :L2
  .line 2375
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v4
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, v4
  .line 2376
    cmpl-float v4, v0, v1
    if-gtz v4, :L1
    move v0, v1
    goto :L1
  :L3
  .line 2380
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getTranslationY()F
    move-result v0
    add-float/2addr v0, v1
    return v0
.end method

.method public getBottomStackPeekSize()I
  .registers 2
  .prologue
  .line 512
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    return v0
.end method

.method public getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
  .registers 4
  .prologue
  .line 591
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    return-object v0
.end method

.method public getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 10
  .prologue
    const/4 v2, 0
  .line 630
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    move v1, v2
  :L0
  .line 631
    if-ge v1, v3, :L4
  .line 632
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 633
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-eq v4, v5, :L1
    instance-of v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
    if-nez v4, :L1
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    if-ne v0, v4, :L2
  :L1
  .line 631
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 638
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v4
  .line 639
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v5
    int-to-float v5, v5
    add-float/2addr v5, v4
  .line 640
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v6
    int-to-float v6, v6
    add-float/2addr v4, v6
  .line 645
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getWidth()I
    move-result v6
  .line 647
    cmpl-float v5, p2, v5
    if-ltz v5, :L1
    cmpg-float v4, p2, v4
    if-gtz v4, :L1
    int-to-float v4, v2
    cmpl-float v4, p1, v4
    if-ltz v4, :L1
    int-to-float v4, v6
    cmpg-float v4, p1, v4
    if-gtz v4, :L1
  :L3
  .line 651
    return-object v0
  :L4
    const/4 v0, 0
    goto :L3
.end method

.method public getChildAtRawPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 6
  .prologue
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLocationOnScreen([I)V
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
    const/4 v1, 0
    aget v0, v0, v1
    int-to-float v0, v0
    sub-float v0, p1, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
    const/4 v2, 1
    aget v1, v1, v2
    int-to-float v1, v1
    sub-float v1, p2, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    return-object v0
.end method

.method public getChildContentView(Landroid/view/View;)Landroid/view/View;
  .registers 2
  .prologue
  .line 695
    return-object p1
.end method

.method public getChildLocation(Landroid/view/View;)I
  .registers 4
  .prologue
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v0
  .line 382
    if-nez v0, :L1
  .line 383
    const/4 v0, 0
  :L0
  .line 388
    return v0
  :L1
  .line 385
    iget-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->gone:Z
    if-eqz v1, :L2
  .line 386
    const/16 v0, 64
    goto :L0
  :L2
  .line 388
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
    goto :L0
.end method

.method public getClosestChildAtRawPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 12
  .prologue
  .line 595
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLocationOnScreen([I)V
  .line 596
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTempInt2:[I
    const/4 v1, 1
    aget v0, v0, v1
    int-to-float v0, v0
    sub-float v5, p2, v0
  .line 598
    const/4 v3, 0
  .line 599
    const v1, 2139095039
  .line 602
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v6
  .line 603
    const/4 v0, 0
    move v4, v0
  :L0
    if-ge v4, v6, :L3
  .line 604
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 605
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v2
    const/16 v7, 8
    if-eq v2, v7, :L4
    instance-of v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
    if-nez v2, :L4
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    if-ne v0, v2, :L2
    move-object v0, v3
  :L1
  .line 603
    add-int/lit8 v2, v4, 1
    move v4, v2
    move-object v3, v0
    goto :L0
  :L2
  .line 610
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v2
  .line 611
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v7
    int-to-float v7, v7
    add-float/2addr v7, v2
  .line 612
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v8
    int-to-float v8, v8
    add-float/2addr v2, v8
  .line 614
    sub-float/2addr v7, v5
    invoke-static { v7 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    sub-float/2addr v2, v5
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    invoke-static { v7, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  .line 615
    cmpg-float v7, v2, v1
    if-gez v7, :L4
    move v1, v2
  .line 617
    goto :L1
  :L3
  .line 620
    return-object v3
  :L4
    move-object v0, v3
    goto :L1
.end method

.method public getCollapseSecondCardPadding()I
  .registers 2
  .prologue
  .line 516
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    return v0
.end method

.method public getContentHeight()I
  .registers 2
  .prologue
  .line 1321
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mContentHeight:I
    return v0
.end method

.method public getCurrentOverScrollAmount(Z)F
  .registers 3
  .prologue
  .line 1160
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getOverScrollAmount(Z)F
    move-result v0
    return v0
.end method

.method public getCurrentOverScrolledPixels(Z)F
  .registers 3
  .prologue
  .line 1164
    if-eqz p1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverScrolledTopPixels:F
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverScrolledBottomPixels:F
    goto :L0
.end method

.method public getDismissViewHeight()I
  .registers 4
  .prologue
  .line 2352
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPaddingBetweenElementsNormal:I
    add-int/2addr v0, v1
  .line 2356
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v1
    const/4 v2, 2
    if-ne v1, v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLastChildNotGone()Landroid/view/View;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    if-ne v1, v2, :L0
  .line 2357
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getFirstChildNotGone()Landroid/view/View;
    move-result-object v1
    instance-of v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    if-eqz v1, :L0
  .line 2358
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    add-int/2addr v0, v1
  :L0
  .line 2360
    return v0
.end method

.method public getEmptyBottomMargin()I
  .registers 3
  .prologue
  .line 2027
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mContentHeight:I
    sub-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    sub-int/2addr v0, v1
  .line 2028
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->needsHeightAdaption()Z
    move-result v1
    if-eqz v1, :L1
  .line 2029
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackSlowDownHeight:I
    sub-int/2addr v0, v1
  :L0
  .line 2033
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
  :L1
  .line 2031
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    sub-int/2addr v0, v1
    goto :L0
.end method

.method public getEmptyShadeViewHeight()I
  .registers 2
  .prologue
  .line 2364
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->getHeight()I
    move-result v0
    return v0
.end method

.method public getFalsingThresholdFactor()F
  .registers 2
  .prologue
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPhoneStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
    return v0
  :L1
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method public getHostView()Landroid/view/View;
  .registers 1
  .prologue
  .line 2023
    return-object p0
.end method

.method public getIntrinsicPadding()I
  .registers 2
  .prologue
  .line 2200
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIntrinsicPadding:I
    return v0
.end method

.method public getItemHeight()I
  .registers 2
  .prologue
  .line 508
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapsedSize:I
    return v0
.end method

.method public getLastChildNotGone()Landroid/view/View;
  .registers 5
  .prologue
  .line 1281
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v0
  .line 1282
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L3
  .line 1283
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1284
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v2
    const/16 v3, 8
    if-eq v2, v3, :L2
  :L1
  .line 1288
    return-object v0
  :L2
  .line 1282
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L3
  .line 1288
    const/4 v0, 0
    goto :L1
.end method

.method public getMinStackHeight()I
  .registers 3
  .prologue
  .line 1427
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapsedSize:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    add-int/2addr v0, v1
    return v0
.end method

.method public getNotGoneChildCount()I
  .registers 6
  .prologue
    const/4 v2, 0
  .line 1295
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    move v1, v2
    move v0, v2
  :L0
  .line 1297
    if-ge v1, v3, :L2
  .line 1298
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 1299
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v2
    const/16 v4, 8
    if-eq v2, v4, :L1
  .line 1300
    add-int/lit8 v0, v0, 1
  :L1
  .line 1297
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 1303
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->willBeGone()Z
    move-result v1
    if-eqz v1, :L3
  .line 1304
    add-int/lit8 v0, v0, -1
  :L3
  .line 1306
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->willBeGone()Z
    move-result v1
    if-eqz v1, :L4
  .line 1307
    add-int/lit8 v0, v0, -1
  :L4
  .line 1309
    return v0
.end method

.method public getNotificationTopPadding()I
  .registers 2
  .prologue
  .line 1423
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNotificationTopPadding:I
    return v0
.end method

.method public getNotificationsTopY()F
  .registers 3
  .prologue
  .line 2207
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getTranslationY()F
    move-result v1
    add-float/2addr v0, v1
    return v0
.end method

.method public getPeekHeight()I
  .registers 3
  .prologue
  .line 1435
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIntrinsicPadding:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapsedSize:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    add-int/2addr v0, v1
    return v0
.end method

.method public getTopPadding()I
  .registers 2
  .prologue
  .line 443
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    return v0
.end method

.method public getTopPaddingOverflow()F
  .registers 2
  .prologue
  .line 1431
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    return v0
.end method

.method public goToFullShade(J)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 2182
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateSpeedBump(Z)V
  .line 2183
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setInvisible()V
  .line 2184
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setInvisible()V
  .line 2185
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeNeedsAnimation:Z
  .line 2186
    iput-wide p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mGoToFullShadeDelay:J
  .line 2187
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  .line 2188
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2189
    return-void
.end method

.method public isAddOrRemoveAnimationPending()Z
  .registers 2
  .prologue
  .line 1676
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToAddAnimated:Ljava/util/ArrayList;
  .line 1677
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChildrenToRemoveAnimated:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 1676
    return v0
  :L2
  .line 1677
    const/4 v0, 0
    goto :L1
.end method

.method public isAntiFalsingNeeded()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 705
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPhoneStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    if-ne v1, v0, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isDismissViewNotGone()Z
  .registers 3
  .prologue
  .line 2344
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getVisibility()I
    move-result v0
    const/16 v1, 8
    if-eq v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->willBeGone()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isDismissViewVisible()Z
  .registers 2
  .prologue
  .line 2348
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->isVisible()Z
    move-result v0
    return v0
.end method

.method public isInContentBounds(F)Z
  .registers 4
  .prologue
  .line 1988
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getEmptyBottomMargin()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    cmpg-float v0, p1, v0
    if-gez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isScrolledToBottom()Z
  .registers 3
  .prologue
  .line 2018
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollRange()I
    move-result v1
    if-lt v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isScrolledToTop()Z
  .registers 2
  .prologue
  .line 2013
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onBeginDrag(Landroid/view/View;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 577
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setSwipingInProgress(Z)V
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->onBeginDrag(Landroid/view/View;)V
  .line 579
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 580
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 581
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 583
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 584
    return-void
.end method

.method public onChildAnimationFinished()V
  .registers 1
  .prologue
  .line 2105
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2106
    return-void
.end method

.method public onChildDismissed(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 533
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissAllInProgress:Z
    if-eqz v0, :L1
  :L0
  .line 549
    return-void
  :L1
  .line 537
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->veto:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 538
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    const/16 v2, 8
    if-eq v1, v2, :L2
  .line 539
    invoke-virtual { v0 }, Landroid/view/View;->performClick()Z
  :L2
  .line 541
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setSwipingInProgress(Z)V
  .line 542
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 545
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  :L3
  .line 547
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipedOutViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 548
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->onDragFinished(Landroid/view/View;)V
    goto :L0
.end method

.method public onChildSnappedBack(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->onDragFinished(Landroid/view/View;)V
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  .line 555
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSnappedBackChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 557
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 559
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  :L1
  .line 564
    return-void
  :L2
  .line 562
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDragAnimPendingChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto :L1
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 717
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 718
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 719
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setDensityScale(F)V
  .line 720
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v0
    int-to-float v0, v0
  .line 721
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setPagingTouchSlop(F)V
  .line 722
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initView(Landroid/content/Context;)V
  .line 723
    return-void
.end method

.method public onDragCancelled(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 587
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setSwipingInProgress(Z)V
  .line 588
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 2
  .prologue
  .line 267
    return-void
.end method

.method public onExpansionStarted()V
  .registers 3
  .prologue
  .line 2037
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpansionChanging:Z
  .line 2038
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->onExpansionStarted(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .line 2039
    return-void
.end method

.method public onExpansionStopped()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 2042
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpansionChanging:Z
  .line 2043
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->onExpansionStopped()V
  .line 2044
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-nez v0, :L0
  .line 2045
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 2048
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewGroupOverlay;->clear()V
  :L0
  .line 2050
    return-void
.end method

.method public onGoToKeyguard()V
  .registers 2
  .prologue
  .line 2396
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 2397
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEverythingNeedsAnimation:Z
  .line 2398
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  :L0
  .line 2400
    return-void
.end method

.method public onHeightChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 2
  .prologue
  .line 2063
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 2064
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateScrollPositionOnExpandInBottom(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 2065
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->clampScrollPosition()V
  .line 2066
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 2067
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2068
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v1, 0
  .line 1487
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInterceptDelegateEnabled:Z
    if-eqz v0, :L2
  .line 1488
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
    invoke-direct { p0, p1, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->transformTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;Landroid/view/View;)V
  .line 1489
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
  .line 1490
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDelegateToScrollView:Z
  .line 1491
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
  :L0
  .line 1513
    return v3
  :L1
  .line 1494
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
    invoke-direct { p0, p1, v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->transformTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;Landroid/view/View;)V
  :L2
  .line 1496
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->initDownStates(Landroid/view/MotionEvent;)V
  .line 1497
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->handleEmptySpaceClick(Landroid/view/MotionEvent;)V
  .line 1499
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipingInProgress:Z
    if-nez v0, :L10
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnlyScrollingInThisMotion:Z
    if-nez v0, :L10
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrollingEnabled()Z
    move-result v0
    if-eqz v0, :L10
  .line 1500
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L3
  .line 1503
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipingInProgress:Z
    if-nez v2, :L9
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
    if-nez v2, :L9
  .line 1504
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onInterceptTouchEventScroll(Landroid/view/MotionEvent;)Z
    move-result v2
  :L4
  .line 1507
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-nez v4, :L8
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
    if-nez v4, :L8
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v4, :L8
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnlyScrollingInThisMotion:Z
    if-nez v4, :L8
  .line 1511
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v4, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v4
  :L5
  .line 1513
    if-nez v4, :L6
    if-nez v2, :L6
    if-nez v0, :L6
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L7
  :L6
    move v1, v3
  :L7
    move v3, v1
    goto :L0
  :L8
    move v4, v1
    goto :L5
  :L9
    move v2, v1
    goto :L4
  :L10
    move v0, v1
    goto :L3
.end method

.method protected onLayout(ZIIII)V
  .registers 14
  .prologue
    const/4 v1, 0
    const/high16 v7, 0x40000000
  .line 329
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getWidth()I
    move-result v0
    int-to-float v0, v0
    div-float v2, v0, v7
    move v0, v1
  :L0
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L1
  .line 331
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 332
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    int-to-float v4, v4
  .line 333
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    int-to-float v5, v5
  .line 334
    div-float v6, v4, v7
    sub-float v6, v2, v6
    float-to-int v6, v6
    div-float/2addr v4, v7
    add-float/2addr v4, v2
    float-to-int v4, v4
    float-to-int v5, v5
    invoke-virtual { v3, v6, v1, v4, v5 }, Landroid/view/View;->layout(IIII)V
  .line 330
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 339
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setMaxLayoutHeight(I)V
  .line 340
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 341
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->clampScrollPosition()V
  .line 342
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestAnimationOnViewResize()V
  .line 343
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 344
    return-void
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
  .line 318
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onMeasure(II)V
  .line 319
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 320
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 321
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSidePaddings:I
    mul-int/lit8 v2, v2, 2
    sub-int/2addr v1, v2
    invoke-static { v1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 322
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->measureChildren(II)V
  .line 323
    return-void
.end method

.method protected onOverScrolled(IIZZ)V
  .registers 10
  .prologue
    const/4 v4, 1
  .line 1183
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L3
  .line 1184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v0
  .line 1185
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1186
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setScrollX(I)V
  .line 1187
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
  .line 1188
    if-eqz p4, :L1
  .line 1189
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->springBack()V
  :L0
  .line 1205
    return-void
  :L1
  .line 1191
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollX()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    invoke-virtual { p0, v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onScrollChanged(IIII)V
  .line 1193
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateChildren()V
  .line 1194
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
  .line 1195
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    if-gez v1, :L2
  .line 1196
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOwnScrollY:I
    neg-int v0, v0
    int-to-float v0, v0
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isRubberbanded(Z)Z
    move-result v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyOverscrollTopListener(FZ)V
    goto :L0
  :L2
  .line 1198
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isRubberbanded(Z)Z
    move-result v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyOverscrollTopListener(FZ)V
    goto :L0
  :L3
  .line 1202
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->customScrollTo(I)V
  .line 1203
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getScrollY()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->scrollTo(II)V
    goto :L0
.end method

.method public onReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 3
  .prologue
  .line 2072
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 2073
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mRequestViewResizeAnimationOnLayout:Z
  :L0
  .line 2075
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->onReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .line 2076
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAnimationState(Landroid/view/View;)V
  .line 2077
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 732
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v3, 3
    if-eq v0, v3, :L0
  .line 733
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-ne v0, v2, :L4
  :L0
    move v0, v2
  :L1
  .line 734
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDelegateToScrollView:Z
    if-eqz v3, :L5
  .line 735
    if-eqz v0, :L2
  .line 736
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDelegateToScrollView:Z
  :L2
  .line 738
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
    invoke-direct { p0, p1, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->transformTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;Landroid/view/View;)V
  .line 739
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  :L3
  .line 765
    return v1
  :L4
    move v0, v1
  .line 733
    goto :L1
  :L5
  .line 741
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->handleEmptySpaceClick(Landroid/view/MotionEvent;)V
  .line 743
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipingInProgress:Z
    if-nez v3, :L13
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnlyScrollingInThisMotion:Z
    if-nez v3, :L13
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrollingEnabled()Z
    move-result v3
    if-eqz v3, :L13
  .line 744
    if-eqz v0, :L6
  .line 745
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->onlyObserveMovements(Z)V
  :L6
  .line 747
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
  .line 748
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 749
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-eqz v4, :L7
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
    if-nez v4, :L7
    if-eqz v3, :L7
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDisallowScrollingInThisMotion:Z
    if-nez v3, :L7
  .line 751
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->dispatchDownEventToScroller(Landroid/view/MotionEvent;)V
  :L7
  .line 755
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipingInProgress:Z
    if-nez v3, :L12
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
    if-nez v3, :L12
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDisallowScrollingInThisMotion:Z
    if-nez v3, :L12
  .line 756
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onScrollTouch(Landroid/view/MotionEvent;)Z
    move-result v3
  :L8
  .line 759
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsBeingDragged:Z
    if-nez v4, :L11
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandingNotification:Z
    if-nez v4, :L11
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandedInThisMotion:Z
    if-nez v4, :L11
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnlyScrollingInThisMotion:Z
    if-nez v4, :L11
  .line 763
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v4, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v4
  :L9
  .line 765
    if-nez v4, :L10
    if-nez v3, :L10
    if-nez v0, :L10
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L3
  :L10
    move v1, v2
    goto :L3
  :L11
    move v4, v1
    goto :L9
  :L12
    move v3, v1
    goto :L8
  :L13
    move v0, v1
    goto :L7
.end method

.method public onViewAdded(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 1636
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onViewAdded(Landroid/view/View;)V
  .line 1637
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->notifyChildrenChanged(Landroid/view/ViewGroup;)V
    move-object v0, p1
  .line 1638
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .line 1639
    const/4 v0, 0
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateAddAnimation(Landroid/view/View;Z)V
  .line 1640
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAnimationState(Landroid/view/View;)V
  .line 1641
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1645
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->showClearButton()V
  :L0
  .line 1647
    return-void
.end method

.method public onViewRemoved(Landroid/view/View;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1546
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onViewRemoved(Landroid/view/View;)V
  .line 1547
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->notifyChildrenChanged(Landroid/view/ViewGroup;)V
  .line 1548
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mChangePositionInProgress:Z
    if-eqz v0, :L1
  :L0
  .line 1565
    return-void
  :L1
    move-object v0, p1
  .line 1552
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .line 1553
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackScrollState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->removeViewStateForView(Landroid/view/View;)V
  .line 1554
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateScrollStateForRemovedChild(Landroid/view/View;)V
  .line 1555
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->generateRemoveAnimation(Landroid/view/View;)Z
    move-result v0
  .line 1556
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipedOutViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  .line 1559
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V
  :L2
  .line 1561
    const/4 v0, 0
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAnimationState(ZLandroid/view/View;)V
  .line 1564
    invoke-virtual { p1, v1 }, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V
    goto :L0
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
  .prologue
  .line 2001
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onWindowFocusChanged(Z)V
  .line 2002
    if-nez p1, :L0
  .line 2003
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
  :L0
  .line 2005
    return-void
.end method

.method protected overScrollBy(IIIIIIIIZ)Z
  .registers 15
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 1052
    add-int v4, p4, p2
  .line 1054
    neg-int v3, p8
  .line 1055
    add-int v2, p8, p6
  .line 1058
    if-le v4, v2, :L1
  :L0
  .line 1066
    invoke-virtual { p0, v1, v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onOverScrolled(IIZZ)V
  .line 1068
    return v0
  :L1
  .line 1061
    if-ge v4, v3, :L2
    move v2, v3
  .line 1063
    goto :L0
  :L2
    move v0, v1
    move v2, v4
    goto :L0
.end method

.method public removeLongPressCallback()V
  .registers 2
  .prologue
  .line 2008
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->removeLongPressCallback()V
  .line 2009
    return-void
.end method

.method public setActivatedChild(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 2142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setActivatedChild(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .line 2143
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 2144
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mActivateNeedsAnimation:Z
  .line 2145
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 2147
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2148
    return-void
.end method

.method public setAnimationsEnabled(Z)V
  .registers 2
  .prologue
  .line 1650
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
  .line 1651
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateNotificationAnimationStates()V
  .line 1652
    return-void
.end method

.method public setChildLocationsChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;)V
  .registers 2
  .prologue
  .line 371
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnChildLocationsChangedListener;
  .line 372
    return-void
.end method

.method public setDark(ZZLandroid/graphics/PointF;)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 2219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setDark(Z)V
  .line 2220
    if-eqz p2, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 2221
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDarkNeedsAnimation:Z
  .line 2222
    invoke-direct { p0, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->findDarkAnimationOriginIndex(Landroid/graphics/PointF;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDarkAnimationOriginIndex:I
  .line 2223
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 2225
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2226
    return-void
.end method

.method public setDimmed(ZZ)V
  .registers 5
  .prologue
    const/4 v1, 1
  .line 2112
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->setDimmed(Z)V
  .line 2113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setDimmed(Z)V
  .line 2114
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updatePadding(Z)V
  .line 2115
    if-eqz p2, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L0
  .line 2116
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDimmedNeedsAnimation:Z
  .line 2117
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L0
  .line 2119
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  .line 2120
    return-void
.end method

.method public setDismissAllInProgress(Z)V
  .registers 3
  .prologue
  .line 2339
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissAllInProgress:Z
  .line 2340
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setDismissAllInProgress(Z)V
  .line 2341
    return-void
.end method

.method public setDismissView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;)V
  .registers 3
  .prologue
  .line 2259
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
  .line 2260
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;)V
  .line 2261
    return-void
.end method

.method public setEmptyShadeView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;)V
  .registers 3
  .prologue
  .line 2264
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
  .line 2265
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;)V
  .line 2266
    return-void
.end method

.method public setExpandingEnabled(Z)V
  .registers 3
  .prologue
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mExpandHelper:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->setEnabled(Z)V
  .line 688
    return-void
.end method

.method public setHideSensitive(ZZ)V
  .registers 7
  .prologue
    const/4 v3, 1
  .line 2123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isHideSensitive()Z
    move-result v0
    if-eq p1, v0, :L3
  .line 2124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v2
  .line 2125
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 2126
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 2127
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setHideSensitiveForIntrinsicHeight(Z)V
  .line 2125
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 2129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setHideSensitive(Z)V
  .line 2130
    if-eqz p2, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v0, :L2
  .line 2131
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mHideSensitiveNeedsAnimation:Z
  .line 2132
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNeedsAnimation:Z
  :L2
  .line 2134
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  :L3
  .line 2136
    return-void
.end method

.method public setInterceptDelegateEnabled(Z)V
  .registers 2
  .prologue
  .line 529
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mInterceptDelegateEnabled:Z
  .line 530
    return-void
.end method

.method public setIntrinsicPadding(I)V
  .registers 2
  .prologue
  .line 2196
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIntrinsicPadding:I
  .line 2197
    return-void
.end method

.method public setLongPressListener(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;)V
  .registers 3
  .prologue
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSwipeHelper:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setLongPressListener(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;)V
  .line 521
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
  .line 522
    return-void
.end method

.method public setOnEmptySpaceClickListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;)V
  .registers 2
  .prologue
  .line 2101
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnEmptySpaceClickListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;
  .line 2102
    return-void
.end method

.method public setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .registers 2
  .prologue
  .line 2097
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOnHeightChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
  .line 2098
    return-void
.end method

.method public setOverScrollAmount(FZZ)V
  .registers 5
  .prologue
  .line 1094
    const/4 v0, 1
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZZ)V
  .line 1095
    return-void
.end method

.method public setOverScrollAmount(FZZZ)V
  .registers 11
  .prologue
  .line 1107
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isRubberbanded(Z)Z
    move-result v5
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZZZ)V
  .line 1108
    return-void
.end method

.method public setOverScrollAmount(FZZZZ)V
  .registers 7
  .prologue
  .line 1122
    if-eqz p4, :L0
  .line 1123
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStateAnimator:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->cancelOverScrollAnimators(Z)V
  :L0
  .line 1125
    invoke-direct { p0, p1, p2, p3, p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmountInternal(FZZZ)V
  .line 1126
    return-void
.end method

.method public setOverScrolledPixels(FZZ)V
  .registers 6
  .prologue
  .line 1082
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getRubberBandFactor(Z)F
    move-result v0
    mul-float/2addr v0, p1
    const/4 v1, 1
    invoke-virtual { p0, v0, p2, p3, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZZ)V
  .line 1083
    return-void
.end method

.method public setOverscrollTopChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;)V
  .registers 2
  .prologue
  .line 1156
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mOverscrollTopChangedListener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
  .line 1157
    return-void
.end method

.method public setPhoneStatusBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;)V
  .registers 2
  .prologue
  .line 2392
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mPhoneStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 2393
    return-void
.end method

.method public setScrollView(Landroid/view/ViewGroup;)V
  .registers 2
  .prologue
  .line 525
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollView:Landroid/view/ViewGroup;
  .line 526
    return-void
.end method

.method public setScrollingEnabled(Z)V
  .registers 2
  .prologue
  .line 683
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mScrollingEnabled:Z
  .line 684
    return-void
.end method

.method public setSpeedBumpView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;)V
  .registers 2
  .prologue
  .line 2162
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
  .line 2163
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->addView(Landroid/view/View;)V
  .line 2164
    return-void
.end method

.method public setStackHeight(F)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 466
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastSetStackHeight:F
  .line 467
    cmpl-float v0, p1, v4
    if-lez v0, :L4
    const/4 v0, 1
  :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIsExpanded(Z)V
  .line 468
    float-to-int v0, p1
  .line 469
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getMinStackHeight()I
    move-result v1
  .line 471
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    sub-int v2, v0, v2
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    sub-float/2addr v2, v3
    int-to-float v3, v1
    cmpl-float v2, v2, v3
    if-gez v2, :L1
  .line 472
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v2
    if-nez v2, :L5
  :L1
  .line 473
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setTranslationY(F)V
  :L2
  .line 490
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackHeight:I
    if-eq v0, v1, :L3
  .line 491
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCurrentStackHeight:I
  .line 492
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateAlgorithmHeightAndPadding()V
  .line 493
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestChildrenUpdate()V
  :L3
  .line 495
    return-void
  :L4
  .line 467
    const/4 v0, 0
    goto :L0
  :L5
  .line 479
    sub-int v2, v0, v1
  .line 482
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    sub-int/2addr v0, v3
    int-to-float v0, v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    sub-float/2addr v0, v3
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 484
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 485
    int-to-float v1, v2
    const/high16 v2, 0x3f800000
    sub-float v0, v2, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mBottomStackPeekSize:I
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mCollapseSecondCardPadding:I
    add-int/2addr v2, v3
    int-to-float v2, v2
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    float-to-int v0, v0
  .line 487
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    sub-int v1, v0, v1
    int-to-float v1, v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setTranslationY(F)V
  .line 488
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPadding:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    sub-float v0, p1, v0
    float-to-int v0, v0
    goto :L2
.end method

.method public setUserExpandedChild(Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 660
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L0
  .line 661
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setUserExpanded(Z)V
  :L0
  .line 663
    return-void
.end method

.method public setUserLockedChild(Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 666
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L0
  .line 667
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    invoke-virtual { p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setUserLocked(Z)V
  :L0
  .line 669
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
  .line 670
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 671
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .prologue
  .line 2212
    const/4 v0, 1
    return v0
.end method

.method public updateDismissView(Z)V
  .registers 6
  .prologue
    const/16 v2, 8
    const/4 v1, 0
  .line 2304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->willBeGone()Z
    move-result v0
    if-eqz v0, :L4
    move v3, v2
  :L0
  .line 2305
    if-eqz p1, :L5
    move v0, v1
  :L1
  .line 2306
    if-eq v3, v0, :L3
  .line 2307
    if-eq v0, v2, :L7
  .line 2308
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->willBeGone()Z
    move-result v2
    if-eqz v2, :L6
  .line 2309
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->cancelAnimation()V
  :L2
  .line 2313
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setVisibility(I)V
  .line 2314
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setWillBeGone(Z)V
  .line 2315
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 2316
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L3
  .line 2336
    return-void
  :L4
  .line 2304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->getVisibility()I
    move-result v0
    move v3, v0
    goto :L0
  :L5
    move v0, v2
  .line 2305
    goto :L1
  :L6
  .line 2311
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setInvisible()V
    goto :L2
  :L7
  .line 2318
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .line 2327
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->isButtonVisible()Z
    move-result v2
    if-eqz v2, :L8
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mIsExpanded:Z
    if-eqz v2, :L8
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v2, :L8
  .line 2328
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setWillBeGone(Z)V
  .line 2329
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->performVisibilityAnimation(ZLjava/lang/Runnable;)V
    goto :L3
  :L8
  .line 2331
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 2332
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->showClearButton()V
    goto :L3
.end method

.method public updateEmptyShadeView(Z)V
  .registers 6
  .prologue
    const/16 v2, 8
    const/4 v1, 0
  .line 2269
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->willBeGone()Z
    move-result v0
    if-eqz v0, :L4
    move v3, v2
  :L0
  .line 2270
    if-eqz p1, :L5
    move v0, v1
  :L1
  .line 2271
    if-eq v3, v0, :L3
  .line 2272
    if-eq v0, v2, :L7
  .line 2273
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->willBeGone()Z
    move-result v2
    if-eqz v2, :L6
  .line 2274
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->cancelAnimation()V
  :L2
  .line 2278
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setVisibility(I)V
  .line 2279
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setWillBeGone(Z)V
  .line 2280
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateContentHeight()V
  .line 2281
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mDismissView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->notifyHeightChangeListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  :L3
  .line 2301
    return-void
  :L4
  .line 2269
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->getVisibility()I
    move-result v0
    move v3, v0
    goto :L0
  :L5
    move v0, v2
  .line 2270
    goto :L1
  :L6
  .line 2276
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setInvisible()V
    goto :L2
  :L7
  .line 2283
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;)V
  .line 2292
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAnimationsEnabled:Z
    if-eqz v2, :L8
  .line 2293
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setWillBeGone(Z)V
  .line 2294
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->performVisibilityAnimation(ZLjava/lang/Runnable;)V
    goto :L3
  :L8
  .line 2296
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mEmptyShadeView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->setInvisible()V
  .line 2297
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L3
.end method

.method public updateIsSmallScreen(I)V
  .registers 4
  .prologue
  .line 2388
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mStackScrollAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mMaxLayoutHeight:I
    sub-int/2addr v1, p1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateIsSmallScreen(I)V
  .line 2389
    return-void
.end method

.method public updateSpeedBumpIndex(I)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->indexOfChild(Landroid/view/View;)I
    move-result v2
  .line 358
    if-lez p1, :L3
    const/4 v0, 1
  :L0
  .line 359
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getChildCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-le p1, v3, :L4
  .line 361
    const/4 p1, -1
  :L1
  .line 363
    if-eqz v1, :L2
    if-eq v2, p1, :L2
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mSpeedBumpView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->changeViewPosition(Landroid/view/View;I)V
  :L2
  .line 366
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateSpeedBump(Z)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mAmbientState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->setSpeedBumpIndex(I)V
  .line 368
    return-void
  :L3
    move v0, v1
  .line 358
    goto :L0
  :L4
    move v1, v0
    goto :L1
.end method

.method public updateSwipeProgress(Landroid/view/View;ZF)Z
  .registers 5
  .prologue
  .line 568
    const/4 v0, 0
    return v0
.end method

.method public updateTopPadding(FIZZ)V
  .registers 9
  .prologue
  .line 1406
    int-to-float v0, p2
    sub-float v0, p1, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mNotificationTopPadding:I
    int-to-float v1, v1
    add-float/2addr v0, v1
  .line 1407
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    sub-float/2addr v1, v0
  .line 1408
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getMinStackHeight()I
    move-result v2
  .line 1409
    int-to-float v3, v2
    cmpg-float v3, v1, v3
    if-gtz v3, :L2
  .line 1410
    int-to-float v0, v2
    sub-float v1, v0, v1
  .line 1411
    int-to-float v0, v2
  .line 1412
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float v0, v2, v0
  .line 1413
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
  :L0
  .line 1417
    if-eqz p4, :L3
    float-to-int v0, v0
  :L1
    invoke-direct { p0, v0, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setTopPadding(IZ)V
  .line 1419
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mLastSetStackHeight:F
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setStackHeight(F)V
  .line 1420
    return-void
  :L2
  .line 1415
    const/4 v1, 0
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->mTopPaddingOverflow:F
    goto :L0
  :L3
  .line 1417
    float-to-int v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->clampPadding(I)I
    move-result v0
    goto :L1
.end method
