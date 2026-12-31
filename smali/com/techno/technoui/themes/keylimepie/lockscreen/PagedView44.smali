.class public abstract Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
.super Landroid/view/ViewGroup;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$ScrollInterpolator;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$SavedState;
  }
.end annotation

.field protected final static ALPHA_QUANTIZE_LEVEL:F = 1.0E-4F

.field final static AUTOMATIC_PAGE_SPACING:I = -1

.field private final static DEBUG:Z = false

.field private final static DISABLE_FLING_TO_DELETE:Z = false

.field private final static DISABLE_TOUCH_INTERACTION:Z = false

.field private final static DISABLE_TOUCH_SIDE_PAGES:Z = true

.field private final static FLING_THRESHOLD_VELOCITY:I = 500

.field protected final static INVALID_PAGE:I = -1

.field protected final static INVALID_POINTER:I = -1

.field private final static MIN_FLING_VELOCITY:I = 250

.field private final static MIN_LENGTH_FOR_FLING:I = 25

.field private final static MIN_SNAP_VELOCITY:I = 1500

.field protected final static NANOTIME_DIV:F = 1.0E9F

.field private final static OVERSCROLL_ACCELERATE_FACTOR:F = 2.0F

.field private final static OVERSCROLL_DAMP_FACTOR:F = 0.14F

.field protected final static PAGE_SNAP_ANIMATION_DURATION:I = 750

.field private final static RETURN_TO_ORIGINAL_PAGE_THRESHOLD:F = 0.33F

.field private final static SIGNIFICANT_MOVE_THRESHOLD:F = 0.4F

.field protected final static SLOW_PAGE_SNAP_ANIMATION_DURATION:I = 950

.field private final static TAG:Ljava/lang/String; = "WidgetPagedView"

.field protected final static TOUCH_STATE_NEXT_PAGE:I = 3

.field protected final static TOUCH_STATE_PREV_PAGE:I = 2

.field protected final static TOUCH_STATE_REORDERING:I = 4

.field protected final static TOUCH_STATE_REST:I = 0

.field protected final static TOUCH_STATE_SCROLLING:I = 1

.field protected final static sScrollIndicatorFadeInDuration:I = 150

.field protected final static sScrollIndicatorFadeOutDuration:I = 650

.field protected final static sScrollIndicatorFlashDuration:I = 650

.field private DELETE_SLIDE_IN_SIDE_PAGE_DURATION:I

.field private DRAG_TO_DELETE_FADE_OUT_DURATION:I

.field private FLING_TO_DELETE_FADE_OUT_DURATION:I

.field private FLING_TO_DELETE_FRICTION:F

.field private FLING_TO_DELETE_MAX_FLING_DEGREES:F

.field private NUM_ANIMATIONS_RUNNING_BEFORE_ZOOM_OUT:I

.field private REORDERING_DELETE_DROP_TARGET_FADE_DURATION:J

.field private REORDERING_DROP_REPOSITION_DURATION:I

.field protected REORDERING_REORDER_REPOSITION_DURATION:I

.field private REORDERING_SIDE_PAGE_BUFFER_PERCENTAGE:F

.field private REORDERING_SIDE_PAGE_HOVER_TIMEOUT:I

.field protected REORDERING_ZOOM_IN_OUT_DURATION:I

.field hideScrollingIndicatorRunnable:Ljava/lang/Runnable;

.field protected mActivePointerId:I

.field protected mAllowOverScroll:Z

.field private mAltTmpRect:Landroid/graphics/Rect;

.field protected mCellCountX:I

.field protected mCellCountY:I

.field protected mChildCountOnLastMeasure:I

.field private mChildOffsets:[I

.field private mChildOffsetsWithLayoutScale:[I

.field private mChildRelativeOffsets:[I

.field protected mContentIsRefreshable:Z

.field protected mCurrentPage:I

.field protected mDeferScrollUpdate:Z

.field private mDeferringForDelete:Z

.field private mDeleteDropTarget:Landroid/view/View;

.field protected mDensity:F

.field protected mDirtyPageContent:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
.end field

.field private mDownEventOnEdge:Z

.field private mDownMotionX:F

.field private mDownMotionY:F

.field private mDownScrollX:F

.field protected mDragView:Landroid/view/View;

.field private mEdgeSwipeRegionSize:I

.field protected mFadeInAdjacentScreens:Z

.field protected mFirstLayout:Z

.field protected mFlingThresholdVelocity:I

.field protected mFlingToDeleteThresholdVelocity:I

.field protected mForceDrawAllChildrenNextFrame:Z

.field protected mForceScreenScrolled:Z

.field protected mIsDataReady:Z

.field protected mIsPageMoving:Z

.field private mIsReordering:Z

.field protected mLastMotionX:F

.field protected mLastMotionXRemainder:F

.field protected mLastMotionY:F

.field private mLastScreenCenter:I

.field protected mLayoutScale:F

.field protected mLongClickListener:Landroid/view/View$OnLongClickListener;

.field protected mMaxScrollX:I

.field private mMaximumVelocity:I

.field protected mMinFlingVelocity:I

.field private mMinScale:F

.field protected mMinSnapVelocity:I

.field private mMinimumWidth:I

.field protected mNextPage:I

.field private mOnlyAllowEdgeSwipes:Z

.field protected mOverScrollX:I

.field protected mPageSpacing:I

.field private mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;

.field private mPagingTouchSlop:I

.field private mParentDownMotionX:F

.field private mParentDownMotionY:F

.field private mPostReorderingPreZoomInRemainingAnimationCount:I

.field private mPostReorderingPreZoomInRunnable:Ljava/lang/Runnable;

.field private mReorderingStarted:Z

.field private mScrollIndicator:Landroid/view/View;

.field private mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;

.field private mScrollIndicatorPaddingLeft:I

.field private mScrollIndicatorPaddingRight:I

.field protected mScroller:Landroid/widget/Scroller;

.field private mShouldShowScrollIndicator:Z

.field private mShouldShowScrollIndicatorImmediately:Z

.field private mSidePageHoverIndex:I

.field private mSidePageHoverRunnable:Ljava/lang/Runnable;

.field protected mSmoothingTime:F

.field protected mTempVisiblePagesRange:[I

.field private mTmpInvMatrix:Landroid/graphics/Matrix;

.field private mTmpPoint:[F

.field private mTmpRect:Landroid/graphics/Rect;

.field private mTopAlignPageWhenShrinkingForBouncer:Z

.field protected mTotalMotionX:F

.field protected mTouchSlop:I

.field protected mTouchState:I

.field protected mTouchX:F

.field protected mUnboundedScrollX:I

.field protected mUsePagingTouchSlop:Z

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mViewport:Landroid/graphics/Rect;

.field protected mZoomInOutAnim:Landroid/animation/AnimatorSet;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 261
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 262
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 265
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 266
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 10
  .prologue
    const/high16 v5, 0x3f800000
    const/4 v4, 2
    const/4 v3, -1
    const/4 v1, 1
    const/4 v2, 0
  .line 269
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 104
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFirstLayout:Z
  .line 109
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
  .line 123
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastScreenCenter:I
  .line 136
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
  .line 137
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 146
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCellCountX:I
  .line 147
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCellCountY:I
  .line 148
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAllowOverScroll:Z
  .line 150
    new-array v0, v4, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
  .line 159
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLayoutScale:F
  .line 163
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 170
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mContentIsRefreshable:Z
  .line 173
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFadeInAdjacentScreens:Z
  .line 177
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUsePagingTouchSlop:Z
  .line 181
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferScrollUpdate:Z
  .line 183
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
  .line 186
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsDataReady:Z
  .line 193
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicator:Z
  .line 194
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicatorImmediately:Z
  .line 201
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
  .line 206
    const/16 v0, 200
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_DROP_REPOSITION_DURATION:I
  .line 207
    const/16 v0, 300
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_REORDER_REPOSITION_DURATION:I
  .line 208
    const/16 v0, 250
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_ZOOM_IN_OUT_DURATION:I
  .line 209
    const/16 v0, 300
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_SIDE_PAGE_HOVER_TIMEOUT:I
  .line 210
    const v0, 1036831949
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_SIDE_PAGE_BUFFER_PERCENTAGE:F
  .line 211
    const-wide/16 v0, 150
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_DELETE_DROP_TARGET_FADE_DURATION:J
  .line 212
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
  .line 216
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverIndex:I
  .line 218
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mReorderingStarted:Z
  .line 223
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->NUM_ANIMATIONS_RUNNING_BEFORE_ZOOM_OUT:I
  .line 228
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOnlyAllowEdgeSwipes:Z
  .line 229
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownEventOnEdge:Z
  .line 230
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
  .line 233
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpInvMatrix:Landroid/graphics/Matrix;
  .line 234
    new-array v0, v4, [F
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
  .line 235
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
  .line 236
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAltTmpRect:Landroid/graphics/Rect;
  .line 239
    const/16 v0, 350
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_FADE_OUT_DURATION:I
  .line 240
    const v0, 1024416809
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_FRICTION:F
  .line 242
    const/high16 v0, 0x42820000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_MAX_FLING_DEGREES:F
  .line 243
    const/16 v0, -1400
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingToDeleteThresholdVelocity:I
  .line 245
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
  .line 246
    const/16 v0, 250
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->DELETE_SLIDE_IN_SIDE_PAGE_DURATION:I
  .line 247
    const/16 v0, 350
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->DRAG_TO_DELETE_FADE_OUT_DURATION:I
  .line 253
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTopAlignPageWhenShrinkingForBouncer:Z
  .line 1913
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->hideScrollingIndicatorRunnable:Ljava/lang/Runnable;
  .line 270
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 271
    const/high16 v1, 0x41200000
    mul-float/2addr v1, v0
    float-to-int v1, v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setPageSpacing(I)V
  .line 272
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorPaddingLeft:I
  .line 273
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorPaddingRight:I
  .line 274
    const/high16 v1, 0x41c00000
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
  .line 275
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTopAlignPageWhenShrinkingForBouncer:Z
  .line 277
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setHapticFeedbackEnabled(Z)V
  .line 278
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->init()V
  .line 279
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;F)F
  .registers 2
  .prologue
  .line 64
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownScrollX:F
    return p1
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;I)I
  .registers 2
  .prologue
  .line 64
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverIndex:I
    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
  .registers 2
  .prologue
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
  .registers 1
  .prologue
  .line 64
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onPostReorderingAnimationCompleted()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
  .registers 2
  .prologue
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeleteDropTarget:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)J
  .registers 3
  .prologue
  .line 64
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_DELETE_DROP_TARGET_FADE_DURATION:J
    return-wide v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)I
  .registers 2
  .prologue
  .line 64
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->DELETE_SLIDE_IN_SIDE_PAGE_DURATION:I
    return v0
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Z)Z
  .registers 2
  .prologue
  .line 64
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
    return p1
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)I
  .registers 2
  .prologue
  .line 64
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_FADE_OUT_DURATION:I
    return v0
.end method

.method private acquireVelocityTrackerAndAddMovement(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 1634
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 1635
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 1637
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 1638
    return-void
.end method

.method private createPostDeleteAnimationRunnable(Landroid/view/View;)Ljava/lang/Runnable;
  .registers 3
  .prologue
  .line 2308
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Landroid/view/View;)V
    return-object v0
.end method

.method private isFlingingToDelete()Landroid/graphics/PointF;
  .registers 7
  .prologue
  .line 2249
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 2250
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v2, 1000
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { v1, v2, v0 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 2252
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingToDeleteThresholdVelocity:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 2254
    new-instance v0, Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 2255
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PointF;-><init>(FF)V
  .line 2256
    new-instance v1, Landroid/graphics/PointF;
    const/4 v2, 0
    const/high16 v3, 0xbf800000
    invoke-direct { v1, v2, v3 }, Landroid/graphics/PointF;-><init>(FF)V
  .line 2257
    iget v2, v0, Landroid/graphics/PointF;->x:F
    iget v3, v1, Landroid/graphics/PointF;->x:F
    mul-float/2addr v2, v3
    iget v3, v0, Landroid/graphics/PointF;->y:F
    iget v4, v1, Landroid/graphics/PointF;->y:F
    mul-float/2addr v3, v4
    add-float/2addr v2, v3
  .line 2258
    invoke-virtual { v0 }, Landroid/graphics/PointF;->length()F
    move-result v3
    invoke-virtual { v1 }, Landroid/graphics/PointF;->length()F
    move-result v1
    mul-float/2addr v1, v3
    div-float v1, v2, v1
    float-to-double v2, v1
  .line 2257
    invoke-static { v2, v3 }, Ljava/lang/Math;->acos(D)D
    move-result-wide v2
    double-to-float v1, v2
  .line 2259
    float-to-double v2, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_MAX_FLING_DEGREES:F
    float-to-double v4, v1
    invoke-static { v4, v5 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v4
    cmpg-double v1, v2, v4
    if-gtz v1, :L1
  :L0
  .line 2263
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private isHoveringOverDeleteDropTarget(II)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 2454
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
  .line 2455
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    if-eqz v0, :L1
    move v0, v1
  :L0
  .line 2468
    return v0
  :L1
  .line 2458
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeleteDropTarget:Landroid/view/View;
    if-eqz v0, :L3
  .line 2459
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAltTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 2460
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeleteDropTarget:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 2461
    if-eqz v0, :L2
  .line 2462
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAltTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z
  :L2
  .line 2464
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeleteDropTarget:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z
  .line 2465
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAltTmpRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    neg-int v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAltTmpRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    neg-int v2, v2
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Rect;->offset(II)V
  .line 2466
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Rect;->contains(II)Z
    move-result v0
    goto :L0
  :L3
    move v0, v1
  .line 2468
    goto :L0
.end method

.method private isTouchPointInCurrentPage(II)Z
  .registers 9
  .prologue
    const/4 v0, 0
  .line 1024
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
  .line 1025
    if-eqz v1, :L0
  .line 1026
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v4
    sub-int/2addr v3, v4
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v5
    sub-int/2addr v4, v5
  .line 1027
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
  .line 1026
    invoke-virtual { v2, v3, v0, v4, v1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 1028
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Rect;->contains(II)Z
    move-result v0
  :L0
  .line 1030
    return v0
.end method

.method private isTouchPointInViewportWithBuffer(II)Z
  .registers 8
  .prologue
  .line 1017
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v2
    div-int/lit8 v2, v2, 2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
  .line 1018
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v4
    div-int/lit8 v4, v4, 2
    add-int/2addr v3, v4
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
  .line 1017
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 1019
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Rect;->contains(II)Z
    move-result v0
    return v0
.end method

.method private onDropToDelete()V
  .registers 10
  .prologue
    const/4 v8, 0
    const/4 v7, 0
    const/4 v6, 1
  .line 2474
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
  .line 2480
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 2481
    new-instance v2, Landroid/animation/AnimatorSet;
    invoke-direct { v2 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2482
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v4, 0x40000000
    invoke-direct { v3, v4 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 2483
    const/4 v3, 2
    new-array v3, v3, [Landroid/animation/Animator;
    const-string v4, "scaleX"
    new-array v5, v6, [F
    aput v8, v5, v7
  .line 2484
    invoke-static { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v7
    const-string v4, "scaleY"
    new-array v5, v6, [F
    aput v8, v5, v7
  .line 2485
    invoke-static { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v6
  .line 2483
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2486
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 2488
    new-instance v2, Landroid/animation/AnimatorSet;
    invoke-direct { v2 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2489
    new-instance v3, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v3 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 2490
    new-array v3, v6, [Landroid/animation/Animator;
    const-string v4, "alpha"
    new-array v5, v6, [F
    aput v8, v5, v7
  .line 2491
    invoke-static { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v7
  .line 2490
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2492
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 2494
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->createPostDeleteAnimationRunnable(Landroid/view/View;)Ljava/lang/Runnable;
    move-result-object v0
  .line 2496
    new-instance v2, Landroid/animation/AnimatorSet;
    invoke-direct { v2 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2497
    invoke-virtual { v2, v1 }, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V
  .line 2498
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->DRAG_TO_DELETE_FADE_OUT_DURATION:I
    int-to-long v4, v1
    invoke-virtual { v2, v4, v5 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 2499
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$12;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$12;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
    invoke-virtual { v2, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2504
    invoke-virtual { v2 }, Landroid/animation/AnimatorSet;->start()V
  .line 2506
    iput-boolean v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
  .line 2507
    return-void
.end method

.method private onPostReorderingAnimationCompleted()V
  .registers 2
  .prologue
  .line 2113
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRemainingAnimationCount:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRemainingAnimationCount:I
  .line 2114
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRemainingAnimationCount:I
    if-nez v0, :L0
  .line 2116
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 2117
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRunnable:Ljava/lang/Runnable;
  :L0
  .line 2119
    return-void
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 1648
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 1650
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 1651
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 1655
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 1656
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1657
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 1658
    const/4 v1, 0
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
  .line 1659
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 1660
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 1661
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 1664
    return-void
  :L2
  .line 1655
    const/4 v0, 0
    goto :L0
.end method

.method private overScrollInfluenceCurve(F)F
  .registers 5
  .prologue
    const/high16 v2, 0x3f800000
  .line 1229
    sub-float v0, p1, v2
  .line 1230
    mul-float v1, v0, v0
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    return v0
.end method

.method private releaseVelocityTracker()V
  .registers 2
  .prologue
  .line 1641
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 1642
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 1643
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 1645
    return-void
.end method

.method private resetTouchState()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 1595
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->releaseVelocityTracker()V
  .line 1596
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->endReordering()V
  .line 1597
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
  .line 1598
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 1599
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownEventOnEdge:Z
  .line 1600
    return-void
.end method

.method private updateScrollingIndicator()V
  .registers 3
  .prologue
  .line 1997
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L1
  :L0
  .line 2007
    return-void
  :L1
  .line 1998
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isScrollingIndicatorEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 2000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollingIndicator()Landroid/view/View;
  .line 2001
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    if-eqz v0, :L2
  .line 2002
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateScrollingIndicatorPosition()V
  :L2
  .line 2004
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicator:Z
    if-eqz v0, :L0
  .line 2005
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicatorImmediately:Z
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->showScrollingIndicator(Z)V
    goto :L0
.end method

.method private updateScrollingIndicatorPosition()V
  .registers 8
  .prologue
  .line 2010
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isScrollingIndicatorEnabled()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 2033
    return-void
  :L1
  .line 2011
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    if-eqz v0, :L0
  .line 2012
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
  .line 2013
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
  .line 2014
    const/4 v2, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 2015
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v3
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v2
    sub-int v2, v3, v2
  .line 2016
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorPaddingLeft:I
    sub-int/2addr v1, v3
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorPaddingRight:I
    sub-int/2addr v1, v3
  .line 2017
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
  .line 2018
    invoke-virtual { v4 }, Landroid/view/View;->getPaddingLeft()I
    move-result v4
    sub-int/2addr v3, v4
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getPaddingRight()I
    move-result v4
    sub-int/2addr v3, v4
  .line 2020
    const/4 v4, 0
    const/high16 v5, 0x3f800000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v6
    int-to-float v6, v6
    int-to-float v2, v2
    div-float v2, v6, v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v4, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 2021
    div-int v4, v1, v0
  .line 2022
    sub-int v0, v1, v4
    int-to-float v0, v0
    mul-float/2addr v0, v2
    float-to-int v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorPaddingLeft:I
    add-int/2addr v0, v1
  .line 2023
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->hasElasticScrollIndicator()Z
    move-result v1
    if-eqz v1, :L3
  .line 2024
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    if-eq v1, v4, :L2
  .line 2025
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 2026
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->requestLayout()V
  :L2
  .line 2032
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    int-to-float v0, v0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setTranslationX(F)V
    goto :L0
  :L3
  .line 2029
    div-int/lit8 v1, v4, 2
    div-int/lit8 v2, v3, 2
    sub-int/2addr v1, v2
  .line 2030
    add-int/2addr v0, v1
    goto :L2
.end method

.method protected acceleratedOverScroll(F)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 1234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
  .line 1238
    const/high16 v0, 0x40000000
    int-to-float v2, v1
    div-float v2, p1, v2
    mul-float/2addr v0, v2
  .line 1240
    cmpl-float v2, v0, v4
    if-nez v2, :L1
  :L0
  .line 1256
    return-void
  :L1
  .line 1243
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x3f800000
    cmpl-float v2, v2, v3
    if-ltz v2, :L2
  .line 1244
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    div-float/2addr v0, v2
  :L2
  .line 1247
    int-to-float v1, v1
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 1248
    cmpg-float v1, p1, v4
    if-gez v1, :L4
  .line 1249
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
  .line 1250
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    invoke-super { p0, v0, v1 }, Landroid/view/ViewGroup;->scrollTo(II)V
  :L3
  .line 1255
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
    goto :L0
  :L4
  .line 1252
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
  .line 1253
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    invoke-super { p0, v0, v1 }, Landroid/view/ViewGroup;->scrollTo(II)V
    goto :L3
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;II)V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 959
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-ltz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    if-ge v0, v1, :L0
  .line 960
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V
  :L0
  .line 962
    const/16 v0, 17
    if-ne p2, v0, :L2
  .line 963
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-lez v0, :L1
  .line 964
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V
  :L1
  .line 971
    return-void
  :L2
  .line 966
    const/16 v0, 66
    if-ne p2, v0, :L1
  .line 967
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L1
  .line 968
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V
    goto :L1
.end method

.method animateDragViewToOriginalPosition()V
  .registers 9
  .prologue
    const/4 v7, 0
    const/4 v6, 1
    const/4 v5, 0
  .line 2037
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    if-eqz v0, :L0
  .line 2038
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2039
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_DROP_REPOSITION_DURATION:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 2040
    const/4 v1, 2
    new-array v1, v1, [Landroid/animation/Animator;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    const-string v3, "translationX"
    new-array v4, v6, [F
    aput v7, v4, v5
  .line 2041
    invoke-static { v2, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v5
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    const-string v3, "translationY"
    new-array v4, v6, [F
    aput v7, v4, v5
  .line 2042
    invoke-static { v2, v3, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v6
  .line 2040
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2043
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2049
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  :L0
  .line 2051
    return-void
.end method

.method boundByReorderablePages(Z[I)V
  .registers 3
  .prologue
  .line 823
    return-void
.end method

.method protected cancelScrollingIndicatorAnimations()V
  .registers 2
  .prologue
  .line 1950
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 1951
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 1953
    return-void
.end method

.method public computeScroll()V
  .registers 1
  .prologue
  .line 572
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->computeScrollHelper()Z
  .line 573
    return-void
.end method

.method protected computeScrollHelper()Z
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
    const/4 v4, -1
  .line 544
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->computeScrollOffset()Z
    move-result v2
    if-eqz v2, :L3
  .line 546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getCurrX()I
    move-result v2
    if-ne v1, v2, :L0
  .line 547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getCurrY()I
    move-result v2
    if-ne v1, v2, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
  .line 548
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getCurrX()I
    move-result v2
    if-eq v1, v2, :L1
  :L0
  .line 549
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v1 }, Landroid/widget/Scroller;->getCurrX()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getCurrY()I
    move-result v2
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollTo(II)V
  :L1
  .line 551
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
  :L2
  .line 567
    return v0
  :L3
  .line 553
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    if-eq v2, v4, :L5
  .line 554
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  .line 555
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
  .line 556
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->notifyPageSwitched()V
  .line 560
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-nez v1, :L4
  .line 561
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->pageEndMoving()V
  :L4
  .line 564
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onPostReorderingAnimationCompleted()V
    goto :L2
  :L5
    move v0, v1
  .line 567
    goto :L2
.end method

.method protected dampedOverScroll(F)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 1259
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
  .line 1261
    int-to-float v0, v1
    div-float v0, p1, v0
  .line 1263
    cmpl-float v2, v0, v4
    if-nez v2, :L1
  :L0
  .line 1280
    return-void
  :L1
  .line 1264
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    div-float v2, v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->overScrollInfluenceCurve(F)F
    move-result v0
    mul-float/2addr v0, v2
  .line 1267
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x3f800000
    cmpl-float v2, v2, v3
    if-ltz v2, :L2
  .line 1268
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    div-float/2addr v0, v2
  :L2
  .line 1271
    const v2, 1041194025
    mul-float/2addr v0, v2
    int-to-float v1, v1
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 1272
    cmpg-float v1, p1, v4
    if-gez v1, :L4
  .line 1273
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
  .line 1274
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    invoke-super { p0, v0, v1 }, Landroid/view/ViewGroup;->scrollTo(II)V
  :L3
  .line 1279
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
    goto :L0
  :L4
  .line 1276
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
  .line 1277
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    invoke-super { p0, v0, v1 }, Landroid/view/ViewGroup;->scrollTo(II)V
    goto :L3
.end method

.method protected determineScrollingStart(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 1157
    const/high16 v0, 0x3f800000
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->determineScrollingStart(Landroid/view/MotionEvent;F)V
  .line 1158
    return-void
.end method

.method protected determineScrollingStart(Landroid/view/MotionEvent;F)V
  .registers 11
  .prologue
    const/4 v0, 0
    const/4 v1, 1
  .line 1166
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v2
  .line 1167
    const/4 v3, -1
    if-ne v2, v3, :L1
  :L0
  .line 1198
    return-void
  :L1
  .line 1170
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v4
  .line 1171
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
  .line 1172
    float-to-int v3, v4
    float-to-int v5, v2
    invoke-direct { p0, v3, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isTouchPointInViewportWithBuffer(II)Z
    move-result v3
    if-eqz v3, :L0
  .line 1176
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOnlyAllowEdgeSwipes:Z
    if-eqz v3, :L2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownEventOnEdge:Z
    if-eqz v3, :L0
  :L2
  .line 1178
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    sub-float v3, v4, v3
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    float-to-int v5, v3
  .line 1179
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    sub-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    float-to-int v6, v2
  .line 1181
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchSlop:I
    int-to-float v2, v2
    mul-float/2addr v2, p2
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v7
  .line 1182
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPagingTouchSlop:I
    if-le v5, v2, :L8
    move v3, v1
  :L3
  .line 1183
    if-le v5, v7, :L9
    move v2, v1
  :L4
  .line 1184
    if-le v6, v7, :L5
    move v0, v1
  :L5
  .line 1186
    if-nez v2, :L6
    if-nez v3, :L6
    if-eqz v0, :L0
  :L6
  .line 1187
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUsePagingTouchSlop:Z
    if-eqz v0, :L10
    if-eqz v3, :L0
  :L7
  .line 1189
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
  .line 1190
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    sub-float/2addr v1, v4
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
  .line 1191
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1192
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
  .line 1193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v1
    add-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchX:F
  .line 1194
    invoke-static { }, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    long-to-float v0, v0
    const v1, 1315859240
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSmoothingTime:F
  .line 1195
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->pageBeginMoving()V
    goto :L0
  :L8
    move v3, v0
  .line 1182
    goto :L3
  :L9
    move v2, v0
  .line 1183
    goto :L4
  :L10
  .line 1187
    if-eqz v2, :L0
    goto :L7
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 13
  .prologue
    const/4 v4, -1
    const/4 v10, 0
  .line 870
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 873
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
    add-int/2addr v0, v1
  .line 875
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastScreenCenter:I
    if-ne v0, v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
    if-eqz v1, :L1
  :L0
  .line 878
    iput-boolean v10, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 879
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->screenScrolled(I)V
  .line 880
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastScreenCenter:I
  :L1
  .line 884
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
  .line 885
    if-lez v0, :L8
  .line 886
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getVisiblePages([I)V
  .line 887
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v1, v1, v10
  .line 888
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    const/4 v3, 1
    aget v2, v2, v3
  .line 889
    if-eq v1, v4, :L8
    if-eq v2, v4, :L8
  .line 890
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getDrawingTime()J
    move-result-wide v4
  .line 892
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 893
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v7
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRight()I
    move-result v8
    add-int/2addr v7, v8
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getLeft()I
    move-result v8
    sub-int/2addr v7, v8
  .line 894
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v8
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getBottom()I
    move-result v9
    add-int/2addr v8, v9
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getTop()I
    move-result v9
    sub-int/2addr v8, v9
  .line 893
    invoke-virtual { p1, v3, v6, v7, v8 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
  .line 897
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L6
  .line 898
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v3
  .line 899
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    if-ne v3, v6, :L4
  :L3
  .line 897
    add-int/lit8 v0, v0, -1
    goto :L2
  :L4
  .line 900
    iget-boolean v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceDrawAllChildrenNextFrame:Z
    if-nez v6, :L5
    if-gt v1, v0, :L3
    if-gt v0, v2, :L3
  .line 901
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->shouldDrawChild(Landroid/view/View;)Z
    move-result v6
    if-eqz v6, :L3
  :L5
  .line 902
    invoke-virtual { p0, p1, v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    goto :L3
  :L6
  .line 906
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    if-eqz v0, :L7
  .line 907
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { p0, p1, v0, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  :L7
  .line 910
    iput-boolean v10, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceDrawAllChildrenNextFrame:Z
  .line 911
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L8
  .line 914
    return-void
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
  .registers 6
  .prologue
    const/4 v0, 1
  .line 943
    const/16 v1, 17
    if-ne p2, v1, :L1
  .line 944
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    if-lez v1, :L2
  .line 945
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  :L0
  .line 954
    return v0
  :L1
  .line 948
    const/16 v1, 66
    if-ne p2, v1, :L2
  .line 949
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ge v1, v2, :L2
  .line 950
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    add-int/lit8 v1, v1, 1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
    goto :L0
  :L2
  .line 954
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->dispatchUnhandledMove(Landroid/view/View;I)Z
    move-result v0
    goto :L0
.end method

.method distanceInfluenceForSnapDuration(F)F
  .registers 6
  .prologue
  .line 1747
    const/high16 v0, 0x3f000000
    sub-float v0, p1, v0
  .line 1748
    float-to-double v0, v0
    const-wide v2, 4602160705557665991L
    mul-double/2addr v0, v2
    double-to-float v0, v0
  .line 1749
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method endReordering()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 2168
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mReorderingStarted:Z
    if-nez v0, :L1
  :L0
  .line 2195
    return-void
  :L1
  .line 2169
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mReorderingStarted:Z
  .line 2173
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$6;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
  .line 2179
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
    if-nez v1, :L0
  .line 2180
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRunnable:Ljava/lang/Runnable;
  .line 2186
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->NUM_ANIMATIONS_RUNNING_BEFORE_ZOOM_OUT:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPostReorderingPreZoomInRemainingAnimationCount:I
  .line 2189
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexOfChild(Landroid/view/View;)I
    move-result v0
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(II)V
  .line 2191
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->animateDragViewToOriginalPosition()V
    goto :L0
.end method

.method protected flashScrollingIndicator(Z)V
  .registers 6
  .prologue
  .line 1921
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->hideScrollingIndicatorRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 1922
    if-nez p1, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->showScrollingIndicator(Z)V
  .line 1923
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->hideScrollingIndicatorRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 650
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 1924
    return-void
  :L1
  .line 1922
    const/4 v0, 0
    goto :L0
.end method

.method public focusableViewAvailable(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 982
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
    move-object v0, p1
  :L0
  .line 985
    if-ne v0, v1, :L2
  .line 986
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V
  :L1
  .line 996
    return-void
  :L2
  .line 989
    if-eq v0, p0, :L1
  .line 992
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
  .line 993
    instance-of v2, v2, Landroid/view/View;
    if-eqz v2, :L1
  .line 994
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    goto :L0
.end method

.method protected getBoundedScrollProgress(ILandroid/view/View;I)F
  .registers 6
  .prologue
  .line 1205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 1207
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v1
    add-int/2addr v1, v0
    invoke-static { v1, p1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 1208
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1210
    invoke-virtual { p0, v0, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollProgress(ILandroid/view/View;I)F
    move-result v0
    return v0
.end method

.method protected getChildIndexForRelativeOffset(I)I
  .registers 6
  .prologue
  .line 1676
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
  .line 1679
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 1680
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v2
  .line 1681
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v3
    add-int/2addr v3, v2
  .line 1682
    if-gt v2, p1, :L2
    if-gt p1, v3, :L2
  :L1
  .line 1686
    return v0
  :L2
  .line 1679
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 1686
    const/4 v0, -1
    goto :L1
.end method

.method protected getChildOffset(I)I
  .registers 7
  .prologue
    const/4 v0, 0
  .line 774
    if-ltz p1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-le p1, v1, :L1
  :L0
  .line 792
    return v0
  :L1
  .line 776
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLayoutScale:F
    const/high16 v2, 0x3f800000
    invoke-static { v1, v2 }, Ljava/lang/Float;->compare(FF)I
    move-result v1
    if-nez v1, :L3
  .line 777
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsets:[I
    move-object v2, v1
  :L2
  .line 779
    if-eqz v2, :L4
    aget v1, v2, p1
    const/4 v3, -1
    if-eq v1, v3, :L4
  .line 780
    aget v0, v2, p1
    goto :L0
  :L3
  .line 777
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsetsWithLayoutScale:[I
    move-object v2, v1
    goto :L2
  :L4
  .line 782
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    if-eqz v1, :L0
  .line 785
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
  :L5
  .line 786
    if-ge v0, p1, :L6
  .line 787
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    add-int/2addr v3, v4
    add-int/2addr v1, v3
  .line 786
    add-int/lit8 v0, v0, 1
    goto :L5
  :L6
  .line 789
    if-eqz v2, :L7
  .line 790
    aput v1, v2, p1
  :L7
    move v0, v1
  .line 792
    goto :L0
.end method

.method protected getChildWidth(I)I
  .registers 4
  .prologue
  .line 1692
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
  .line 1693
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinimumWidth:I
  .line 1694
    if-le v0, v1, :L1
  :L0
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method getCurrentPage()I
  .registers 2
  .prologue
  .line 395
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    return v0
.end method

.method protected getMaxScrollProgress()F
  .registers 2
  .prologue
  .line 1201
    const/high16 v0, 0x3f800000
    return v0
.end method

.method getNextPage()I
  .registers 3
  .prologue
  .line 399
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    goto :L0
.end method

.method getPageAt(I)Landroid/view/View;
  .registers 3
  .prologue
  .line 407
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method getPageCount()I
  .registers 2
  .prologue
  .line 403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    return v0
.end method

.method public getPageForView(Landroid/view/View;)I
  .registers 7
  .prologue
  .line 1862
    const/4 v1, -1
  .line 1863
    if-eqz p1, :L3
  .line 1864
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
  .line 1865
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v3
  .line 1866
    const/4 v0, 0
  :L0
    if-ge v0, v3, :L3
  .line 1867
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v4
    if-ne v2, v4, :L2
  :L1
  .line 1872
    return v0
  :L2
  .line 1866
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    move v0, v1
  .line 1872
    goto :L1
.end method

.method getPageNearestToCenterOfScreen()I
  .registers 9
  .prologue
  .line 1710
    const v3, 2147483647
  .line 1711
    const/4 v0, -1
  .line 1712
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v2
    add-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    add-int v4, v1, v2
  .line 1713
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v5
  .line 1714
    const/4 v1, 0
  :L0
    if-ge v1, v5, :L2
  .line 1715
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v2
  .line 1716
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v2
  .line 1717
    div-int/lit8 v2, v2, 2
  .line 1718
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v6
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v7
    add-int/2addr v6, v7
    add-int/2addr v2, v6
  .line 1719
    sub-int/2addr v2, v4
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 1720
    if-ge v2, v3, :L3
    move v0, v1
  :L1
  .line 1714
    add-int/lit8 v1, v1, 1
    move v3, v2
    goto :L0
  :L2
  .line 1725
    return v0
  :L3
    move v2, v3
    goto :L1
.end method

.method getPageNearestToPoint(F)I
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1698
    move v0, v1
    move v2, v1
  :L0
  .line 1699
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 1700
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v3
    sub-int/2addr v1, v3
    int-to-float v1, v1
    cmpg-float v1, p1, v1
    if-gez v1, :L2
  :L1
  .line 1706
    return v2
  :L2
  .line 1703
    add-int/lit8 v1, v2, 1
  .line 1699
    add-int/lit8 v0, v0, 1
    move v2, v1
    goto :L0
  :L3
  .line 1706
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v2
    goto :L1
.end method

.method protected getRelativeChildOffset(I)I
  .registers 5
  .prologue
  .line 797
    if-ltz p1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-le p1, v0, :L2
  :L0
    const/4 v0, 0
  :L1
  .line 808
    return v0
  :L2
  .line 799
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    aget v0, v0, p1
    const/4 v1, -1
    if-eq v0, v1, :L3
  .line 800
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    aget v0, v0, p1
    goto :L1
  :L3
  .line 802
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingRight()I
    move-result v1
    add-int/2addr v0, v1
  .line 803
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingLeft()I
    move-result v1
  .line 804
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v2
    sub-int v0, v2, v0
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildWidth(I)I
    move-result v2
    sub-int/2addr v0, v2
    div-int/lit8 v0, v0, 2
    add-int/2addr v0, v1
  .line 805
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    if-eqz v1, :L1
  .line 806
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    aput v0, v1, p1
    goto :L1
.end method

.method protected getScaledMeasuredWidth(Landroid/view/View;)I
  .registers 4
  .prologue
  .line 815
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
  .line 816
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinimumWidth:I
  .line 817
    if-le v0, v1, :L1
  :L0
  .line 818
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLayoutScale:F
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
  :L1
    move v0, v1
  .line 817
    goto :L0
.end method

.method protected getScrollProgress(ILandroid/view/View;I)F
  .registers 8
  .prologue
  .line 1214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 1216
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    add-int/2addr v1, v2
  .line 1217
    invoke-virtual { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v2
  .line 1218
    invoke-virtual { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v3
    sub-int/2addr v2, v3
    add-int/2addr v0, v2
    sub-int v0, p1, v0
  .line 1220
    int-to-float v0, v0
    int-to-float v1, v1
    const/high16 v2, 0x3f800000
    mul-float/2addr v1, v2
    div-float/2addr v0, v1
  .line 1221
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMaxScrollProgress()F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 1222
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMaxScrollProgress()F
    move-result v1
    neg-float v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 1223
    return v0
.end method

.method protected getScrollingIndicator()Landroid/view/View;
  .registers 2
  .prologue
  .line 1906
    const/4 v0, 0
    return-object v0
.end method

.method getViewportHeight()I
  .registers 2
  .prologue
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    return v0
.end method

.method getViewportOffsetX()I
  .registers 3
  .prologue
  .line 364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
    sub-int/2addr v0, v1
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method getViewportOffsetY()I
  .registers 3
  .prologue
  .line 367
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMeasuredHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportHeight()I
    move-result v1
    sub-int/2addr v0, v1
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method getViewportWidth()I
  .registers 2
  .prologue
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    return v0
.end method

.method protected getVisiblePages([I)V
  .registers 4
  .prologue
    const/4 v0, 0
  .line 827
    aput v0, p1, v0
  .line 828
    const/4 v0, 1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    aput v1, p1, v0
  .line 862
    return-void
.end method

.method protected hasElasticScrollIndicator()Z
  .registers 2
  .prologue
  .line 1993
    const/4 v0, 1
    return v0
.end method

.method protected hideScrollingIndicator(Z)V
  .registers 7
  .prologue
    const/4 v2, 1
    const/4 v4, 0
  .line 1956
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-gt v0, v2, :L1
  :L0
  .line 1986
    return-void
  :L1
  .line 1957
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isScrollingIndicatorEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 1959
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollingIndicator()Landroid/view/View;
  .line 1960
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    if-eqz v0, :L0
  .line 1962
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateScrollingIndicatorPosition()V
  .line 1963
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->cancelScrollingIndicatorAnimations()V
  .line 1964
    if-eqz p1, :L2
  .line 1965
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 1966
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v0, v4 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L2
  .line 1968
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    const-string v1, "alpha"
    new-array v2, v2, [F
    const/4 v3, 0
    aput v4, v2, v3
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
  .line 1969
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 650
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1970
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1983
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
.end method

.method protected hitsNextPage(FF)Z
  .registers 5
  .prologue
  .line 1012
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
    sub-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    add-int/2addr v0, v1
    int-to-float v0, v0
    cmpl-float v0, p1, v0
    if-lez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected hitsPreviousPage(FF)Z
  .registers 5
  .prologue
  .line 1005
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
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

.method protected indexToPage(I)I
  .registers 2
  .prologue
  .line 411
    return p1
.end method

.method protected init()V
  .registers 4
  .prologue
  .line 285
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDirtyPageContent:Ljava/util/ArrayList;
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDirtyPageContent:Ljava/util/ArrayList;
    const/16 v1, 32
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->ensureCapacity(I)V
  .line 287
    new-instance v0, Landroid/widget/Scroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$ScrollInterpolator;
    invoke-direct { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$ScrollInterpolator;-><init>()V
    invoke-direct { v0, v1, v2 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
  .line 288
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  .line 290
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 291
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchSlop:I
  .line 292
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPagingTouchSlop:I
  .line 293
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaximumVelocity:I
  .line 294
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDensity:F
  .line 297
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingToDeleteThresholdVelocity:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingToDeleteThresholdVelocity:I
  .line 300
    const/high16 v0, 0x43fa0000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingThresholdVelocity:I
  .line 301
    const/high16 v0, 0x437a0000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinFlingVelocity:I
  .line 302
    const v0, 1153138688
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinSnapVelocity:I
  .line 303
    invoke-virtual { p0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V
  .line 304
    return-void
.end method

.method protected invalidateCachedOffsets()V
  .registers 5
  .prologue
    const/4 v0, 0
    const/4 v3, -1
  .line 755
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
  .line 756
    if-nez v1, :L1
  .line 757
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsets:[I
  .line 758
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
  .line 759
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsetsWithLayoutScale:[I
  :L0
  .line 771
    return-void
  :L1
  .line 763
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsets:[I
  .line 764
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
  .line 765
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsetsWithLayoutScale:[I
  .line 766
    const/4 v0, 0
  :L2
    if-ge v0, v1, :L0
  .line 767
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsets:[I
    aput v3, v2, v0
  .line 768
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildRelativeOffsets:[I
    aput v3, v2, v0
  .line 769
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildOffsetsWithLayoutScale:[I
    aput v3, v2, v0
  .line 766
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method protected isDataReady()Z
  .registers 2
  .prologue
  .line 386
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsDataReady:Z
    return v0
.end method

.method protected isPageMoving()Z
  .registers 2
  .prologue
  .line 481
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
    return v0
.end method

.method isReordering(Z)Z
  .registers 5
  .prologue
  .line 2159
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsReordering:Z
  .line 2160
    if-eqz p1, :L3
  .line 2161
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    const/4 v2, 4
    if-ne v0, v2, :L2
    const/4 v0, 1
  :L0
    and-int/2addr v0, v1
  :L1
  .line 2163
    return v0
  :L2
  .line 2161
    const/4 v0, 0
    goto :L0
  :L3
    move v0, v1
    goto :L1
.end method

.method protected isScrollingIndicatorEnabled()Z
  .registers 2
  .prologue
  .line 1910
    const/4 v0, 0
    return v0
.end method

.method mapPointFromParentToView(Landroid/view/View;FF)[F
  .registers 7
  .prologue
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    const/4 v1, 0
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v2
    int-to-float v2, v2
    sub-float v2, p2, v2
    aput v2, v0, v1
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    const/4 v1, 1
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v2
    int-to-float v2, v2
    sub-float v2, p3, v2
    aput v2, v0, v1
  .line 322
    invoke-virtual { p1 }, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpInvMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpInvMatrix:Landroid/graphics/Matrix;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    return-object v0
.end method

.method mapPointFromViewToParent(Landroid/view/View;FF)[F
  .registers 9
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 312
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    aput p2, v0, v3
  .line 313
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    aput p3, v0, v4
  .line 314
    invoke-virtual { p1 }, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    aget v1, v0, v3
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    aput v1, v0, v3
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    aget v1, v0, v4
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    aput v1, v0, v4
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTmpPoint:[F
    return-object v0
.end method

.method protected maxOverScroll()F
  .registers 3
  .prologue
  .line 1289
    const/high16 v0, 0x3f800000
  .line 1290
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    div-float v1, v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->overScrollInfluenceCurve(F)F
    move-result v0
    mul-float/2addr v0, v1
  .line 1291
    const v1, 1041194025
    mul-float/2addr v0, v1
    return v0
.end method

.method protected notifyPageSwitched()V
  .registers 4
  .prologue
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    if-eqz v0, :L0
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;->onPageSwitched(Landroid/view/View;I)V
  :L0
  .line 464
    return-void
.end method

.method protected notifyPageSwitching(I)V
  .registers 4
  .prologue
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    if-eqz v0, :L0
  .line 456
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
    invoke-interface { v0, v1, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;->onPageSwitching(Landroid/view/View;I)V
  :L0
  .line 458
    return-void
.end method

.method public abstract onAddView(Landroid/view/View;I)V
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 744
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 745
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
  .line 746
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidateCachedOffsets()V
  .line 747
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 751
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 752
    return-void
.end method

.method protected onEndReordering()V
  .registers 6
  .prologue
    const/4 v4, 1
    const/4 v1, 0
  .line 2122
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "accessibility"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 2123
    const-string v0, "Widget reordering ended"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L0
  .line 2125
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsReordering:Z
  .line 2128
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getVisiblePages([I)V
  .line 2129
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v4, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->boundByReorderablePages(Z[I)V
    move v0, v1
  :L1
  .line 2130
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v2
    if-ge v0, v2, :L4
  .line 2131
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v1
    if-lt v0, v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v4
    if-le v0, v2, :L3
  :L2
  .line 2132
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v2
    const/high16 v3, 0x3f800000
    invoke-virtual { v2, v3 }, Landroid/view/View;->setAlpha(F)V
  :L3
  .line 2130
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
  .line 2135
    return-void
.end method

.method public onFlingToDelete(Landroid/graphics/PointF;)V
  .registers 10
  .prologue
  .line 2400
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v4
  .line 2407
    new-instance v7, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;
    invoke-direct { v7, p0, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;J)V
  .line 2428
    new-instance v3, Landroid/graphics/Rect;
    invoke-direct { v3 }, Landroid/graphics/Rect;-><init>()V
  .line 2429
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
  .line 2430
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    float-to-int v0, v0
    iput v0, v3, Landroid/graphics/Rect;->left:I
  .line 2431
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    float-to-int v0, v0
    iput v0, v3, Landroid/graphics/Rect;->top:I
  .line 2432
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_FRICTION:F
    move-object v2, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$FlingAlongVectorAnimatorUpdateListener;-><init>(Landroid/view/View;Landroid/graphics/PointF;Landroid/graphics/Rect;JF)V
  .line 2435
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->createPostDeleteAnimationRunnable(Landroid/view/View;)Ljava/lang/Runnable;
    move-result-object v1
  .line 2438
    new-instance v2, Landroid/animation/ValueAnimator;
    invoke-direct { v2 }, Landroid/animation/ValueAnimator;-><init>()V
  .line 2439
    invoke-virtual { v2, v7 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 2440
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->FLING_TO_DELETE_FADE_OUT_DURATION:I
    int-to-long v4, v3
    invoke-virtual { v2, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 2441
    const/4 v3, 2
    new-array v3, v3, [F
    fill-array-data v3, :L0
    invoke-virtual { v2, v3 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 2442
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 2443
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2448
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->start()V
  .line 2449
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
  .line 2450
    return-void
  .line 2441
  :L0
  .array-data 4
    0x0
    0x3f800000
  .end array-data
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/16 v1, 9
    const/4 v2, 0
  .line 1606
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
  .line 1607
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L9
  :L0
  .line 1630
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L1
    return v0
  :L2
  .line 1612
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getMetaState()I
    move-result v0
    and-int/lit8 v0, v0, 1
    if-eqz v0, :L7
  .line 1614
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
    move v1, v2
  :L3
  .line 1619
    cmpl-float v3, v0, v2
    if-nez v3, :L4
    cmpl-float v3, v1, v2
    if-eqz v3, :L0
  :L4
  .line 1620
    cmpl-float v0, v0, v2
    if-gtz v0, :L5
    cmpl-float v0, v1, v2
    if-lez v0, :L8
  :L5
  .line 1621
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollRight()V
  :L6
  .line 1625
    const/4 v0, 1
    goto :L1
  :L7
  .line 1616
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
    neg-float v1, v0
  .line 1617
    const/16 v0, 10
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
    goto :L3
  :L8
  .line 1623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollLeft()V
    goto :L6
  .line 1607
  :L9
  .packed-switch 8
    :L2
  .end packed-switch
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 2557
    const/4 v0, 1
    return v0
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 4
  .prologue
  .line 2524
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 2525
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V
  .line 2526
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I
    move-result v0
    const/16 v1, 4096
    if-ne v0, v1, :L0
  .line 2527
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V
  .line 2528
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V
  .line 2529
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setItemCount(I)V
  :L0
  .line 2531
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 4
  .prologue
    const/4 v0, 1
  .line 2512
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 2513
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    if-le v1, v0, :L3
  :L0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V
  .line 2514
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L1
  .line 2515
    const/16 v0, 4096
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L1
  .line 2517
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v0
    if-lez v0, :L2
  .line 2518
    const/16 v0, 8192
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L2
  .line 2520
    return-void
  :L3
  .line 2513
    const/4 v0, 0
    goto :L0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v5, 0
    const/4 v1, 0
    const/4 v0, 1
  .line 1044
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->acquireVelocityTrackerAndAddMovement(Landroid/view/MotionEvent;)V
  .line 1047
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v2
    if-gtz v2, :L1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L0
  .line 1153
    return v0
  :L1
  .line 1054
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 1055
    const/4 v3, 2
    if-ne v2, v3, :L2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-eq v3, v0, :L0
  :L2
  .line 1060
    and-int/lit16 v2, v2, 255
    packed-switch v2, :L15
  :L3
  .line 1153
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-nez v2, :L0
    move v0, v1
    goto :L0
  :L4
  .line 1066
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
    const/4 v3, -1
    if-eq v2, v3, :L5
  .line 1067
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->determineScrollingStart(Landroid/view/MotionEvent;)V
    goto :L3
  :L5
  .line 1078
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
  .line 1079
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
  .line 1081
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
  .line 1082
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionY:F
  .line 1083
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v4
    int-to-float v4, v4
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownScrollX:F
  .line 1084
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1085
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 1086
    invoke-virtual { p0, p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v2
  .line 1087
    aget v3, v2, v1
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
  .line 1088
    aget v2, v2, v0
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
  .line 1089
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
  .line 1090
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
  .line 1091
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 1094
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
    add-int/2addr v2, v3
  .line 1095
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMeasuredWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v4
    sub-int/2addr v3, v4
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
    sub-int/2addr v3, v4
  .line 1096
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    int-to-float v2, v2
    cmpg-float v2, v4, v2
    if-lez v2, :L6
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    int-to-float v3, v3
    cmpl-float v2, v2, v3
    if-ltz v2, :L7
  :L6
  .line 1097
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownEventOnEdge:Z
  :L7
  .line 1105
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getFinalX()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v3 }, Landroid/widget/Scroller;->getCurrX()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 1106
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v3 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v3
    if-nez v3, :L8
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchSlop:I
    if-ge v2, v3, :L10
  :L8
    move v2, v0
  :L9
  .line 1107
    if-eqz v2, :L11
  .line 1108
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
  .line 1109
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->abortAnimation()V
    goto/16 :L3
  :L10
    move v2, v1
  .line 1106
    goto :L9
  :L11
  .line 1111
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    float-to-int v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionY:F
    float-to-int v3, v3
    invoke-direct { p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isTouchPointInViewportWithBuffer(II)Z
    move-result v2
    if-eqz v2, :L12
  .line 1112
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    goto/16 :L3
  :L12
  .line 1114
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    goto/16 :L3
  :L13
  .line 1136
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->resetTouchState()V
  .line 1138
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    float-to-int v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    float-to-int v3, v3
    invoke-direct { p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isTouchPointInCurrentPage(II)Z
    move-result v2
    if-nez v2, :L3
    goto/16 :L0
  :L14
  .line 1144
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .line 1145
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->releaseVelocityTracker()V
    goto/16 :L3
  .line 1060
  :L15
  .packed-switch 0
    :L5
    :L13
    :L4
    :L13
    :L3
    :L3
    :L14
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 16
  .prologue
    const/4 v2, 0
  .line 701
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsDataReady:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 735
    return-void
  :L1
  .line 706
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v3
  .line 708
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
  .line 709
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetY()I
    move-result v4
  .line 712
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    invoke-virtual { v1, v0, v4 }, Landroid/graphics/Rect;->offset(II)V
  .line 714
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
    add-int/2addr v0, v1
    move v1, v2
  :L2
  .line 715
    if-ge v1, v3, :L4
  .line 716
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v5
  .line 717
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingTop()I
    move-result v6
    add-int/2addr v6, v4
  .line 718
    invoke-virtual { v5 }, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v8, 8
    if-eq v7, v8, :L3
  .line 719
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v7
  .line 720
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
  .line 724
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v9
    add-int/2addr v9, v0
    add-int/2addr v8, v6
  .line 723
    invoke-virtual { v5, v0, v6, v9, v8 }, Landroid/view/View;->layout(IIII)V
  .line 725
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    add-int/2addr v5, v7
    add-int/2addr v0, v5
  :L3
  .line 715
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
  .line 729
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFirstLayout:Z
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-ltz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L0
  .line 730
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setHorizontalScrollBarEnabled(Z)V
  .line 731
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateCurrentPageScroll()V
  .line 732
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setHorizontalScrollBarEnabled(Z)V
  .line 733
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFirstLayout:Z
    goto :L0
.end method

.method protected onMeasure(II)V
  .registers 15
  .prologue
  .line 581
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsDataReady:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-nez v0, :L2
  :L0
  .line 582
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onMeasure(II)V
  :L1
  .line 692
    return-void
  :L2
  .line 588
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 589
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 590
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v3
  .line 591
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 592
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v4
  .line 595
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 596
    iget v5, v2, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 597
    const/high16 v5, 0x3fc00000
    int-to-float v6, v2
    mul-float/2addr v5, v6
    float-to-int v5, v5
  .line 599
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
    div-float/2addr v5, v6
    float-to-int v5, v5
  .line 600
    int-to-float v2, v2
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
    div-float/2addr v2, v6
    float-to-int v6, v2
  .line 601
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v2, v7, v8, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 603
    if-eqz v0, :L3
    if-nez v1, :L4
  :L3
  .line 604
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onMeasure(II)V
    goto :L1
  :L4
  .line 609
    if-lez v3, :L5
    if-gtz v4, :L6
  :L5
  .line 610
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onMeasure(II)V
    goto :L1
  :L6
  .line 619
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingBottom()I
    move-result v1
    add-int v7, v0, v1
  .line 620
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPaddingRight()I
    move-result v1
    add-int v8, v0, v1
  .line 629
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v9
  .line 630
    const/4 v0, 0
    move v2, v0
  :L7
    if-ge v2, v9, :L12
  .line 632
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v10
  .line 633
    invoke-virtual { v10 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 636
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v11, -2
    if-ne v0, v11, :L10
  .line 637
    const/high16 v0, 0x80000000
  :L8
  .line 643
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v11, -2
    if-ne v1, v11, :L11
  .line 644
    const/high16 v1, 0x80000000
  :L9
  .line 649
    sub-int v11, v3, v8
  .line 650
    invoke-static { v11, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 651
    sub-int v11, v4, v7
  .line 652
    invoke-static { v11, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 654
    invoke-virtual { v10, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 630
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L7
  :L10
  .line 639
    const/high16 v0, 0x40000000
    goto :L8
  :L11
  .line 646
    const/high16 v1, 0x40000000
    goto :L9
  :L12
  .line 656
    invoke-virtual { p0, v5, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setMeasuredDimension(II)V
  .line 661
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidateCachedOffsets()V
  .line 663
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildCountOnLastMeasure:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    if-eq v0, v1, :L13
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferringForDelete:Z
    if-nez v0, :L13
  .line 664
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setCurrentPage(I)V
  :L13
  .line 666
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mChildCountOnLastMeasure:I
  .line 668
    if-lez v9, :L14
  .line 673
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    const/4 v1, -1
    if-ne v0, v1, :L14
  .line 678
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v0
  .line 679
    sub-int v1, v3, v0
    const/4 v2, 0
  .line 680
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    sub-int/2addr v1, v2
  .line 679
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 681
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setPageSpacing(I)V
  :L14
  .line 685
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateScrollingIndicatorPosition()V
  .line 687
    if-lez v9, :L15
  .line 688
    add-int/lit8 v0, v9, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v0
    add-int/lit8 v1, v9, -1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    goto/16 :L1
  :L15
  .line 690
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    goto/16 :L1
.end method

.method protected onPageBeginMoving()V
  .registers 1
  .prologue
  .line 486
    return-void
.end method

.method protected onPageEndMoving()V
  .registers 1
  .prologue
  .line 490
    return-void
.end method

.method public abstract onRemoveView(Landroid/view/View;Z)V
.end method

.method public abstract onRemoveViewAnimationCompleted()V
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 5
  .prologue
  .line 929
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    const/4 v1, -1
    if-eq v0, v1, :L2
  .line 930
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
  :L0
  .line 934
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
  .line 935
    if-eqz v0, :L3
  .line 936
    invoke-virtual { v0, p1, p2 }, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result v0
  :L1
  .line 938
    return v0
  :L2
  .line 932
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    goto :L0
  :L3
  .line 938
    const/4 v0, 0
    goto :L1
.end method

.method protected onStartReordering()V
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v4, 1
  .line 2089
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "accessibility"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 2090
    const-string v0, "Widget reordering started"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L0
  .line 2094
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
  .line 2095
    iput-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsReordering:Z
  .line 2098
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getVisiblePages([I)V
  .line 2099
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v4, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->boundByReorderablePages(Z[I)V
    move v0, v1
  :L1
  .line 2100
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v2
    if-ge v0, v2, :L4
  .line 2101
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v1
    if-lt v0, v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v4
    if-le v0, v2, :L3
  :L2
  .line 2102
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Landroid/view/View;->setAlpha(F)V
  :L3
  .line 2100
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
  .line 2108
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
  .line 2109
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 12
  .prologue
    const/4 v4, 4
    const/4 v3, -1
    const/4 v7, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 1301
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-gtz v0, :L1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  :L0
  .line 1586
    return v1
  :L1
  .line 1303
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->acquireVelocityTrackerAndAddMovement(Landroid/view/MotionEvent;)V
  .line 1305
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 1307
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L44
  :L2
    goto :L0
  :L3
  .line 1313
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 1314
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  :L4
  .line 1318
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
  .line 1319
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionY:F
  .line 1320
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownScrollX:F
  .line 1321
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    invoke-virtual { p0, p0, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v0
  .line 1322
    aget v3, v0, v2
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
  .line 1323
    aget v0, v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
  .line 1324
    iput v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
  .line 1325
    iput v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
  .line 1326
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 1329
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
    add-int/2addr v0, v2
  .line 1330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v3
    sub-int/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mEdgeSwipeRegionSize:I
    sub-int/2addr v2, v3
  .line 1331
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    int-to-float v0, v0
    cmpg-float v0, v3, v0
    if-lez v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    int-to-float v2, v2
    cmpl-float v0, v0, v2
    if-ltz v0, :L6
  :L5
  .line 1332
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownEventOnEdge:Z
  :L6
  .line 1335
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v1, :L0
  .line 1336
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->pageBeginMoving()V
    goto :L0
  :L7
  .line 1341
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v1, :L11
  .line 1343
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 1344
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
  .line 1345
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
    add-float/2addr v3, v4
    sub-float/2addr v3, v0
  .line 1347
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    add-float/2addr v4, v5
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
  .line 1352
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    const/high16 v5, 0x3f800000
    cmpl-float v4, v4, v5
    if-ltz v4, :L10
  .line 1353
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchX:F
    add-float/2addr v4, v3
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchX:F
  .line 1354
    invoke-static { }, Ljava/lang/System;->nanoTime()J
    move-result-wide v4
    long-to-float v4, v4
    const v5, 1315859240
    div-float/2addr v4, v5
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSmoothingTime:F
  .line 1355
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeferScrollUpdate:Z
    if-nez v4, :L9
  .line 1356
    float-to-int v4, v3
    invoke-virtual { p0, v4, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollBy(II)V
  :L8
  .line 1361
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1362
    float-to-int v0, v3
    int-to-float v0, v0
    sub-float v0, v3, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
    goto/16 :L0
  :L9
  .line 1359
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
    goto :L8
  :L10
  .line 1364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->awakenScrollBars()Z
    goto/16 :L0
  :L11
  .line 1366
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v4, :L15
  .line 1368
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1369
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 1373
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    invoke-virtual { p0, p0, v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v0
  .line 1374
    aget v4, v0, v2
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
  .line 1375
    aget v0, v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
  .line 1376
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateDragViewTranslationDuringDrag()V
  .line 1379
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexOfChild(Landroid/view/View;)I
    move-result v4
  .line 1380
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_SIDE_PAGE_BUFFER_PERCENTAGE:F
  .line 1381
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v0, v5
    float-to-int v0, v0
  .line 1382
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->left:I
    int-to-float v5, v5
    invoke-virtual { p0, p0, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v5
    aget v5, v5, v2
    int-to-float v6, v0
    add-float/2addr v5, v6
    float-to-int v5, v5
  .line 1384
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mViewport:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->right:I
    int-to-float v6, v6
    invoke-virtual { p0, p0, v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v6
    aget v6, v6, v2
    int-to-float v0, v0
    sub-float v0, v6, v0
    float-to-int v0, v0
  .line 1388
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
    float-to-int v6, v6
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
    float-to-int v7, v7
    invoke-direct { p0, v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isHoveringOverDeleteDropTarget(II)Z
    move-result v6
  .line 1390
    invoke-virtual { p0, v4, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->setPageHoveringOverDeleteDropTarget(IZ)V
  .line 1399
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
  .line 1401
    int-to-float v5, v5
    cmpg-float v5, v7, v5
    if-gez v5, :L13
    if-lez v4, :L13
  .line 1402
    add-int/lit8 v0, v4, -1
  :L12
  .line 1408
    if-le v0, v3, :L14
    if-nez v6, :L14
  .line 1409
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aput v2, v3, v2
  .line 1410
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v5
    add-int/lit8 v5, v5, -1
    aput v5, v3, v1
  .line 1411
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->boundByReorderablePages(Z[I)V
  .line 1412
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v3, v2
    if-gt v2, v0, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v1
    if-gt v0, v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverIndex:I
    if-eq v0, v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
  .line 1414
    invoke-virtual { v2 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v2
    if-eqz v2, :L0
  .line 1415
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverIndex:I
  .line 1416
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;
    invoke-direct { v2, p0, v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;II)V
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverRunnable:Ljava/lang/Runnable;
  .line 1466
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverRunnable:Ljava/lang/Runnable;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_SIDE_PAGE_HOVER_TIMEOUT:I
    int-to-long v2, v2
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
  :L13
  .line 1403
    int-to-float v0, v0
    cmpl-float v0, v7, v0
    if-lez v0, :L43
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-ge v4, v0, :L43
  .line 1404
    add-int/lit8 v0, v4, 1
    goto :L12
  :L14
  .line 1469
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 1470
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverIndex:I
    goto/16 :L0
  :L15
  .line 1473
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->determineScrollingStart(Landroid/view/MotionEvent;)V
    goto/16 :L0
  :L16
  .line 1478
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v1, :L33
  .line 1479
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mActivePointerId:I
  .line 1480
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v3
  .line 1481
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 1482
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 1483
    const/16 v5, 1000
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaximumVelocity:I
    int-to-float v6, v6
    invoke-virtual { v4, v5, v6 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 1484
    invoke-virtual { v4, v0 }, Landroid/view/VelocityTracker;->getXVelocity(I)F
    move-result v0
    float-to-int v4, v0
  .line 1485
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    sub-float v0, v3, v0
    float-to-int v5, v0
  .line 1486
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaledMeasuredWidth(Landroid/view/View;)I
    move-result v6
  .line 1487
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    int-to-float v0, v0
    int-to-float v7, v6
    const v8, 1053609165
    mul-float/2addr v7, v8
    cmpl-float v0, v0, v7
    if-lez v0, :L24
    move v0, v1
  :L17
  .line 1490
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
    iget v8, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v9, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionXRemainder:F
    add-float/2addr v8, v9
    sub-float v3, v8, v3
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    add-float/2addr v3, v7
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
  .line 1492
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTotalMotionX:F
    const/high16 v7, 0x41c80000
    cmpl-float v3, v3, v7
    if-lez v3, :L25
  .line 1493
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mFlingThresholdVelocity:I
    if-le v3, v7, :L25
    move v3, v1
  :L18
  .line 1499
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    int-to-float v7, v7
    int-to-float v6, v6
    const v8, 1051260355
    mul-float/2addr v6, v8
    cmpl-float v6, v7, v6
    if-lez v6, :L19
    int-to-float v6, v4
  .line 1500
    invoke-static { v6 }, Ljava/lang/Math;->signum(F)F
    move-result v6
    int-to-float v7, v5
    invoke-static { v7 }, Ljava/lang/Math;->signum(F)F
    move-result v7
    cmpl-float v6, v6, v7
    if-eqz v6, :L19
    if-eqz v3, :L19
    move v2, v1
  :L19
  .line 1508
    if-eqz v0, :L20
    if-lez v5, :L20
    if-eqz v3, :L21
  :L20
    if-eqz v3, :L27
    if-lez v4, :L27
  :L21
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-lez v6, :L27
  .line 1510
    if-eqz v2, :L26
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  :L22
  .line 1511
    invoke-virtual { p0, v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPageWithVelocity(II)V
  :L23
  .line 1569
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSidePageHoverRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 1571
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->resetTouchState()V
    goto/16 :L0
  :L24
    move v0, v2
  .line 1487
    goto :L17
  :L25
    move v3, v2
  .line 1493
    goto :L18
  :L26
  .line 1510
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, -1
    goto :L22
  :L27
  .line 1512
    if-eqz v0, :L28
    if-gez v5, :L28
    if-eqz v3, :L29
  :L28
    if-eqz v3, :L32
    if-gez v4, :L32
  :L29
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  .line 1514
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-ge v0, v3, :L32
  .line 1515
    if-eqz v2, :L31
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  :L30
  .line 1516
    invoke-virtual { p0, v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPageWithVelocity(II)V
    goto :L23
  :L31
  .line 1515
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, 1
    goto :L30
  :L32
  .line 1518
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToDestination()V
    goto :L23
  :L33
  .line 1520
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    const/4 v3, 2
    if-ne v0, v3, :L35
  .line 1524
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, -1
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1525
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-eq v0, v2, :L34
  .line 1526
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
    goto :L23
  :L34
  .line 1528
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToDestination()V
    goto :L23
  :L35
  .line 1530
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    const/4 v3, 3
    if-ne v0, v3, :L37
  .line 1534
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v2, v2, 1
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 1535
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-eq v0, v2, :L36
  .line 1536
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
    goto :L23
  :L36
  .line 1538
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToDestination()V
    goto :L23
  :L37
  .line 1540
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v4, :L39
  .line 1542
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 1543
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 1547
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    invoke-virtual { p0, p0, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromViewToParent(Landroid/view/View;FF)[F
    move-result-object v0
  .line 1548
    aget v3, v0, v2
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
  .line 1549
    aget v0, v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
  .line 1550
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateDragViewTranslationDuringDrag()V
  .line 1554
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isFlingingToDelete()Landroid/graphics/PointF;
    move-result-object v0
  .line 1555
    if-eqz v0, :L38
  .line 1556
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onFlingToDelete(Landroid/graphics/PointF;)V
    move v2, v1
  :L38
  .line 1560
    if-nez v2, :L23
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
    float-to-int v0, v0
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
    float-to-int v2, v2
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isHoveringOverDeleteDropTarget(II)Z
    move-result v0
    if-eqz v0, :L23
  .line 1562
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onDropToDelete()V
    goto/16 :L23
  :L39
  .line 1565
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onUnhandledTap(Landroid/view/MotionEvent;)V
    goto/16 :L23
  :L40
  .line 1575
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchState:I
    if-ne v0, v1, :L41
  .line 1576
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToDestination()V
  :L41
  .line 1578
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->resetTouchState()V
    goto/16 :L0
  :L42
  .line 1582
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L0
  :L43
    move v0, v3
    goto/16 :L12
  .line 1307
  :L44
  .packed-switch 0
    :L3
    :L16
    :L7
    :L40
    :L2
    :L2
    :L42
  .end packed-switch
.end method

.method protected onUnhandledTap(Landroid/view/MotionEvent;)V
  .registers 2
  .prologue
  .line 1602
    return-void
.end method

.method protected overScroll(F)V
  .registers 2
  .prologue
  .line 1283
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->dampedOverScroll(F)V
  .line 1284
    return-void
.end method

.method protected pageBeginMoving()V
  .registers 2
  .prologue
  .line 467
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
    if-nez v0, :L0
  .line 468
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
  .line 469
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onPageBeginMoving()V
  :L0
  .line 471
    return-void
.end method

.method protected pageEndMoving()V
  .registers 2
  .prologue
  .line 474
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
    if-eqz v0, :L0
  .line 475
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsPageMoving:Z
  .line 476
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onPageEndMoving()V
  :L0
  .line 478
    return-void
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 6
  .prologue
    const/4 v0, 1
  .line 2535
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->performAccessibilityAction(ILandroid/os/Bundle;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 2552
    return v0
  :L1
  .line 2538
    sparse-switch p1, :L5
  :L2
  .line 2552
    const/4 v0, 0
    goto :L0
  :L3
  .line 2540
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ge v1, v2, :L2
  .line 2541
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollRight()V
    goto :L0
  :L4
  .line 2546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    if-lez v1, :L2
  .line 2547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollLeft()V
    goto :L0
  .line 2538
  :L5
  .sparse-switch
    4096 -> :L3
    8192 -> :L4
  .end sparse-switch
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 1668
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 1669
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexOfChild(Landroid/view/View;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexToPage(I)I
    move-result v0
  .line 1670
    if-ltz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getCurrentPage()I
    move-result v1
    if-eq v0, v1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isInTouchMode()Z
    move-result v1
    if-nez v1, :L0
  .line 1671
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  :L0
  .line 1673
    return-void
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 6
  .prologue
  .line 918
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexOfChild(Landroid/view/View;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexToPage(I)I
    move-result v0
  .line 919
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-ne v0, v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v1 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v1
    if-nez v1, :L2
  :L0
  .line 920
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  .line 921
    const/4 v0, 1
  :L1
  .line 923
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method protected screenScrolled(I)V
  .registers 2
  .prologue
  .line 738
    return-void
.end method

.method public scrollBy(II)V
  .registers 5
  .prologue
  .line 508
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUnboundedScrollX:I
    add-int/2addr v0, p1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollY()I
    move-result v1
    add-int/2addr v1, p2
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollTo(II)V
  .line 509
    return-void
.end method

.method public scrollLeft()V
  .registers 2
  .prologue
  .line 1846
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-eqz v0, :L1
  .line 1847
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-lez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  :L0
  .line 1851
    return-void
  :L1
  .line 1849
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    if-lez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
    goto :L0
.end method

.method public scrollRight()V
  .registers 3
  .prologue
  .line 1854
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-eqz v0, :L1
  .line 1855
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  :L0
  .line 1859
    return-void
  :L1
  .line 1857
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
    goto :L0
.end method

.method public scrollTo(II)V
  .registers 7
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 513
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUnboundedScrollX:I
  .line 515
    if-gez p1, :L2
  .line 516
    invoke-super { p0, v2, p2 }, Landroid/view/ViewGroup;->scrollTo(II)V
  .line 517
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAllowOverScroll:Z
    if-eqz v0, :L0
  .line 518
    int-to-float v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->overScroll(F)V
  :L0
  .line 530
    int-to-float v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTouchX:F
  .line 531
    invoke-static { }, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    long-to-float v0, v0
    const v1, 1315859240
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mSmoothingTime:F
  .line 534
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isReordering(Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 535
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
    invoke-virtual { p0, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromParentToView(Landroid/view/View;FF)[F
    move-result-object v0
  .line 536
    aget v1, v0, v2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 537
    aget v0, v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 538
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateDragViewTranslationDuringDrag()V
  :L1
  .line 540
    return-void
  :L2
  .line 520
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    if-le p1, v0, :L3
  .line 521
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    invoke-super { p0, v0, p2 }, Landroid/view/ViewGroup;->scrollTo(II)V
  .line 522
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mAllowOverScroll:Z
    if-eqz v0, :L0
  .line 523
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMaxScrollX:I
    sub-int v0, p1, v0
    int-to-float v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->overScroll(F)V
    goto :L0
  :L3
  .line 526
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOverScrollX:I
  .line 527
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->scrollTo(II)V
    goto :L0
.end method

.method setCurrentPage(I)V
  .registers 4
  .prologue
  .line 432
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->notifyPageSwitching(I)V
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  :L0
  .line 438
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-nez v0, :L2
  :L1
  .line 448
    return-void
  :L2
  .line 442
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 443
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  .line 444
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateCurrentPageScroll()V
  .line 445
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateScrollingIndicator()V
  .line 446
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->notifyPageSwitched()V
  .line 447
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
    goto :L1
.end method

.method protected setDataIsReady()V
  .registers 2
  .prologue
  .line 382
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mIsDataReady:Z
  .line 383
    return-void
.end method

.method setDeleteDropTarget(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 307
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDeleteDropTarget:Landroid/view/View;
  .line 308
    return-void
.end method

.method public setMinScale(F)V
  .registers 2
  .prologue
  .line 337
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
  .line 338
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->requestLayout()V
  .line 339
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 5
  .prologue
  .line 499
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLongClickListener:Landroid/view/View$OnLongClickListener;
  .line 500
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
  .line 501
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 502
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, p1 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 501
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 504
    return-void
.end method

.method public setOnlyAllowEdgeSwipes(Z)V
  .registers 2
  .prologue
  .line 451
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mOnlyAllowEdgeSwipes:Z
  .line 452
    return-void
.end method

.method protected setPageHoveringOverDeleteDropTarget(IZ)V
  .registers 3
  .prologue
  .line 2471
    return-void
.end method

.method public setPageSpacing(I)V
  .registers 2
  .prologue
  .line 695
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
  .line 696
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidateCachedOffsets()V
  .line 697
    return-void
.end method

.method public setPageSwitchListener(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;)V
  .registers 5
  .prologue
  .line 371
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    if-eqz v0, :L0
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSwitchListener:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$PageSwitchListener;->onPageSwitched(Landroid/view/View;I)V
  :L0
  .line 375
    return-void
.end method

.method public setScaleX(F)V
  .registers 5
  .prologue
    const/4 v2, 1
  .line 343
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->setScaleX(F)V
  .line 344
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isReordering(Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 345
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mParentDownMotionY:F
    invoke-virtual { p0, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mapPointFromParentToView(Landroid/view/View;FF)[F
    move-result-object v0
  .line 346
    const/4 v1, 0
    aget v1, v0, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
  .line 347
    aget v0, v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
  .line 348
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateDragViewTranslationDuringDrag()V
  :L0
  .line 350
    return-void
.end method

.method protected shouldDrawChild(Landroid/view/View;)Z
  .registers 4
  .prologue
  .line 865
    invoke-virtual { p1 }, Landroid/view/View;->getAlpha()F
    move-result v0
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected shouldSetTopAlignedPivotForWidget(I)Z
  .registers 3
  .prologue
  .line 576
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTopAlignPageWhenShrinkingForBouncer:Z
    return v0
.end method

.method protected showScrollingIndicator(Z)V
  .registers 7
  .prologue
    const/high16 v4, 0x3f800000
    const/4 v3, 0
    const/4 v2, 1
  .line 1927
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicator:Z
  .line 1928
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicatorImmediately:Z
  .line 1929
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v0
    if-gt v0, v2, :L1
  :L0
  .line 1947
    return-void
  :L1
  .line 1930
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->isScrollingIndicatorEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 1932
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mShouldShowScrollIndicator:Z
  .line 1933
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollingIndicator()Landroid/view/View;
  .line 1934
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    if-eqz v0, :L0
  .line 1936
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->updateScrollingIndicatorPosition()V
  .line 1937
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  .line 1938
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->cancelScrollingIndicatorAnimations()V
  .line 1939
    if-eqz p1, :L2
  .line 1940
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    invoke-virtual { v0, v4 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L2
  .line 1942
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicator:Landroid/view/View;
    const-string v1, "alpha"
    new-array v2, v2, [F
    aput v4, v2, v3
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
  .line 1943
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1944
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScrollIndicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
.end method

.method protected snapToDestination()V
  .registers 3
  .prologue
  .line 1729
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageNearestToCenterOfScreen()I
    move-result v0
    const/16 v1, 750
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(II)V
  .line 1730
    return-void
.end method

.method protected snapToPage(I)V
  .registers 3
  .prologue
  .line 1790
    const/16 v0, 750
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(II)V
  .line 1791
    return-void
.end method

.method protected snapToPage(II)V
  .registers 4
  .prologue
  .line 1797
    const/4 v0, 0
    invoke-virtual { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(IIZ)V
  .line 1798
    return-void
.end method

.method protected snapToPage(III)V
  .registers 5
  .prologue
  .line 1812
    const/4 v0, 0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(IIIZ)V
  .line 1813
    return-void
.end method

.method protected snapToPage(IIIZ)V
  .registers 11
  .prologue
    const/4 v2, 0
  .line 1815
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mNextPage:I
  .line 1816
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->notifyPageSwitching(I)V
  .line 1817
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getFocusedChild()Landroid/view/View;
    move-result-object v0
  .line 1818
    if-eqz v0, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    if-eq p1, v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
  .line 1819
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageAt(I)Landroid/view/View;
    move-result-object v1
    if-ne v0, v1, :L0
  .line 1820
    invoke-virtual { v0 }, Landroid/view/View;->clearFocus()V
  :L0
  .line 1823
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->pageBeginMoving()V
  .line 1824
    invoke-virtual { p0, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->awakenScrollBars(I)Z
  .line 1825
    if-eqz p4, :L4
    move v5, v2
  :L1
  .line 1831
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  :L2
  .line 1832
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUnboundedScrollX:I
    move v3, p2
    move v4, v2
    invoke-virtual/range { v0 .. v5 }, Landroid/widget/Scroller;->startScroll(IIIII)V
  .line 1834
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->notifyPageSwitched()V
  .line 1837
    if-eqz p4, :L3
  .line 1838
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->computeScroll()V
  :L3
  .line 1841
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mForceScreenScrolled:Z
  .line 1842
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->invalidate()V
  .line 1843
    return-void
  :L4
  .line 1827
    if-nez p3, :L5
  .line 1828
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v5
    goto :L1
  :L5
    move v5, p3
    goto :L1
.end method

.method protected snapToPage(IIZ)V
  .registers 7
  .prologue
  .line 1800
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1805
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v2
    sub-int/2addr v1, v2
  .line 1806
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUnboundedScrollX:I
  .line 1807
    sub-int/2addr v1, v2
  .line 1808
    invoke-virtual { p0, v0, v1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(IIIZ)V
  .line 1809
    return-void
.end method

.method protected snapToPageImmediately(I)V
  .registers 4
  .prologue
  .line 1793
    const/16 v0, 750
    const/4 v1, 1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(IIZ)V
  .line 1794
    return-void
.end method

.method protected snapToPageWithVelocity(II)V
  .registers 9
  .prologue
    const/high16 v5, 0x3f800000
  .line 1753
    const/4 v0, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1754
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
  .line 1759
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v3
    sub-int/2addr v2, v3
  .line 1760
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mUnboundedScrollX:I
    sub-int/2addr v2, v3
  .line 1763
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinFlingVelocity:I
    if-ge v3, v4, :L1
  .line 1766
    const/16 v1, 750
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(II)V
  :L0
  .line 1787
    return-void
  :L1
  .line 1774
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v5
    mul-int/lit8 v4, v1, 2
    int-to-float v4, v4
    div-float/2addr v3, v4
    invoke-static { v5, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 1775
    int-to-float v4, v1
    int-to-float v1, v1
  .line 1776
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->distanceInfluenceForSnapDuration(F)F
    move-result v3
    mul-float/2addr v1, v3
    add-float/2addr v1, v4
  .line 1778
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
  .line 1779
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinSnapVelocity:I
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 1784
    const/high16 v4, 0x447a0000
    int-to-float v3, v3
    div-float/2addr v1, v3
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    mul-float/2addr v1, v4
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    mul-int/lit8 v1, v1, 4
  .line 1786
    invoke-virtual { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(III)V
    goto :L0
.end method

.method public startReordering()Z
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 2138
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageNearestToCenterOfScreen()I
    move-result v2
  .line 2139
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aput v1, v3, v1
  .line 2140
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v4
    add-int/lit8 v4, v4, -1
    aput v4, v3, v0
  .line 2141
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { p0, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->boundByReorderablePages(Z[I)V
  .line 2142
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mReorderingStarted:Z
  .line 2145
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v3, v3, v1
    if-gt v3, v2, :L1
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v3, v3, v0
    if-gt v2, v3, :L1
  .line 2147
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->zoomOut()Z
    move-result v1
    if-eqz v1, :L0
  .line 2149
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
  .line 2151
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onStartReordering()V
  :L0
  .line 2155
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method protected updateCurrentPageScroll()V
  .registers 3
  .prologue
  .line 420
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v0
  .line 421
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mCurrentPage:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v1
  .line 422
    sub-int/2addr v0, v1
  .line 423
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->scrollTo(II)V
  .line 424
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v1, v0 }, Landroid/widget/Scroller;->setFinalX(I)V
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mScroller:Landroid/widget/Scroller;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/Scroller;->forceFinished(Z)V
  .line 426
    return-void
.end method

.method updateDragViewTranslationDuringDrag()V
  .registers 4
  .prologue
  .line 328
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionX:F
    sub-float/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScrollX()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownScrollX:F
    sub-float/2addr v0, v1
  .line 329
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mLastMotionY:F
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDownMotionY:F
    sub-float/2addr v1, v2
  .line 330
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setTranslationX(F)V
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 334
    return-void
.end method

.method protected zoomIn(Ljava/lang/Runnable;)Z
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v0, 0
    const/high16 v6, 0x3f800000
  .line 2199
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    if-eqz v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v2 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v2
    if-eqz v2, :L0
  .line 2200
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v2 }, Landroid/animation/AnimatorSet;->cancel()V
  :L0
  .line 2202
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaleX()F
    move-result v2
    cmpg-float v2, v2, v6
    if-ltz v2, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaleY()F
    move-result v2
    cmpg-float v2, v2, v6
    if-gez v2, :L3
  :L1
  .line 2203
    new-instance v2, Landroid/animation/AnimatorSet;
    invoke-direct { v2 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
  .line 2204
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_ZOOM_IN_OUT_DURATION:I
    int-to-long v4, v3
    invoke-virtual { v2, v4, v5 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 2205
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    const/4 v3, 2
    new-array v3, v3, [Landroid/animation/Animator;
    const-string v4, "scaleX"
    new-array v5, v1, [F
    aput v6, v5, v0
  .line 2206
    invoke-static { p0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v0
    const-string v4, "scaleY"
    new-array v5, v1, [F
    aput v6, v5, v0
  .line 2207
    invoke-static { p0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    aput-object v0, v3, v1
  .line 2205
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2208
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;
    invoke-direct { v2, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v2 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2235
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
    move v0, v1
  :L2
  .line 2242
    return v0
  :L3
  .line 2238
    if-eqz p1, :L2
  .line 2239
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
    goto :L2
.end method

.method protected zoomOut()Z
  .registers 8
  .prologue
    const/high16 v3, 0x3f800000
    const/4 v0, 1
    const/4 v1, 0
  .line 2055
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    if-eqz v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v2 }, Landroid/animation/AnimatorSet;->isRunning()Z
    move-result v2
    if-eqz v2, :L0
  .line 2056
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v2 }, Landroid/animation/AnimatorSet;->cancel()V
  :L0
  .line 2059
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaleX()F
    move-result v2
    cmpg-float v2, v2, v3
    if-ltz v2, :L2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getScaleY()F
    move-result v2
    cmpg-float v2, v2, v3
    if-ltz v2, :L2
  .line 2060
    new-instance v2, Landroid/animation/AnimatorSet;
    invoke-direct { v2 }, Landroid/animation/AnimatorSet;-><init>()V
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
  .line 2061
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_ZOOM_IN_OUT_DURATION:I
    int-to-long v4, v3
    invoke-virtual { v2, v4, v5 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 2062
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    const/4 v3, 2
    new-array v3, v3, [Landroid/animation/Animator;
    const-string v4, "scaleX"
    new-array v5, v0, [F
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
    aput v6, v5, v1
  .line 2063
    invoke-static { p0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v1
    const-string v4, "scaleY"
    new-array v5, v0, [F
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mMinScale:F
    aput v6, v5, v1
  .line 2064
    invoke-static { p0, v4, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
    aput-object v1, v3, v0
  .line 2062
    invoke-virtual { v2, v3 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2065
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
    invoke-virtual { v1, v2 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2082
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mZoomInOutAnim:Landroid/animation/AnimatorSet;
    invoke-virtual { v1 }, Landroid/animation/AnimatorSet;->start()V
  :L1
  .line 2085
    return v0
  :L2
    move v0, v1
    goto :L1
.end method
