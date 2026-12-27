.class public Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;
.super Landroid/widget/FrameLayout;
.source "JbScrollView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  }
.end annotation

.field final static ANIMATED_SCROLL_GAP:I = 250

.field private final static INVALID_POINTER:I = -1

.field final static MAX_SCROLL_FACTOR:F = 0.5F

.field private final static TAG:Ljava/lang/String; = "ScrollView"

.field public lastScrollMs:J

.field private mActivePointerId:I

.field private mChildToScrollTo:Landroid/view/View;

.field private mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;

.field private mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;

.field private mFillViewport:Z

.field private mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;

.field private mIsBeingDragged:Z

.field private mIsLayoutDirty:Z

.field private mLastMotionY:I

.field private mLastScroll:J

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mOverflingDistance:I

.field private mOverscrollDistance:I

.field private mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;

.field private mScroller:Landroid/widget/OverScroller;

.field private mSmoothScrollingEnabled:Z

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mVerticalScrollFactor:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 160
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 161
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 164
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 76
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
  .line 90
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsLayoutDirty:Z
  .line 97
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 104
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 120
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mSmoothScrollingEnabled:Z
  .line 133
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 150
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  .line 151
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  .line 165
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->initScrollView()V
  .line 166
    return-void
.end method

.method private canScroll()Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 265
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 266
    if-eqz v1, :L0
  .line 267
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 268
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    add-int/2addr v1, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    add-int/2addr v1, v3
    if-ge v2, v1, :L0
    const/4 v0, 1
  :L0
  .line 270
    return v0
.end method

.method private static clamp(III)I
  .registers 4
  .prologue
  .line 1632
    if-ge p1, p2, :L0
    if-gez p0, :L2
  :L0
  .line 1648
    const/4 p0, 0
  :L1
  .line 1658
    return p0
  :L2
  .line 1650
    add-int v0, p1, p0
    if-le v0, p2, :L1
  .line 1656
    sub-int p0, p2, p1
    goto :L1
.end method

.method private doScrollY(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1103
    if-eqz p1, :L0
  .line 1104
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mSmoothScrollingEnabled:Z
    if-eqz v0, :L1
  .line 1105
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->smoothScrollBy(II)V
  :L0
  .line 1110
    return-void
  :L1
  .line 1107
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollBy(II)V
    goto :L0
.end method

.method private endDrag()V
  .registers 2
  .prologue
  .line 1520
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 1522
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->recycleVelocityTracker()V
  .line 1524
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    if-eqz v0, :L0
  .line 1525
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onRelease()V
  .line 1526
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onRelease()V
  :L0
  .line 1529
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1530
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 1531
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L1
  .line 1533
    return-void
.end method

.method private findFocusableViewInBounds(ZII)Landroid/view/View;
  .registers 16
  .prologue
    const/4 v3, 1
    const/4 v6, 0
  .line 849
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getFocusables(I)Ljava/util/ArrayList;
    move-result-object v8
  .line 850
    const/4 v4, 0
  .line 861
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v9
    move v7, v6
    move v2, v6
  :L0
  .line 862
    if-ge v7, v9, :L11
  .line 863
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 864
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v5
  .line 865
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v10
  .line 867
    if-ge p2, v10, :L12
    if-ge v5, p3, :L12
  .line 873
    if-ge p2, v5, :L3
    if-ge v10, p3, :L3
    move v1, v3
  :L1
  .line 876
    if-nez v4, :L4
  :L2
  .line 862
    add-int/lit8 v5, v7, 1
    move v7, v5
    move v2, v1
    move-object v4, v0
    goto :L0
  :L3
    move v1, v6
  .line 873
    goto :L1
  :L4
  .line 881
    if-eqz p1, :L5
  .line 882
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v11
    if-lt v5, v11, :L6
  :L5
    if-nez p1, :L8
  .line 884
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v5
    if-le v10, v5, :L8
  :L6
    move v5, v3
  :L7
  .line 886
    if-eqz v2, :L9
  .line 887
    if-eqz v1, :L12
    if-eqz v5, :L12
    move v1, v2
  .line 893
    goto :L2
  :L8
    move v5, v6
  .line 884
    goto :L7
  :L9
  .line 896
    if-eqz v1, :L10
    move v1, v3
  .line 899
    goto :L2
  :L10
  .line 900
    if-eqz v5, :L12
    move v1, v2
  .line 905
    goto :L2
  :L11
  .line 912
    return-object v4
  :L12
    move v1, v2
    move-object v0, v4
    goto :L2
.end method

.method private getScrollRange()I
  .registers 5
  .prologue
    const/4 v0, 0
  .line 823
  .line 824
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 825
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 827
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 826
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 829
    return v0
.end method

.method private inChild(II)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 404
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
  .line 405
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 406
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v3
    sub-int/2addr v3, v1
    if-lt p2, v3, :L0
  .line 407
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v3
    sub-int v1, v3, v1
    if-ge p2, v1, :L0
  .line 408
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v1
    if-lt p1, v1, :L0
  .line 409
    invoke-virtual { v2 }, Landroid/view/View;->getRight()I
    move-result v1
    if-ge p1, v1, :L0
    const/4 v0, 1
  :L0
  .line 411
    return v0
.end method

.method private initOrResetVelocityTracker()V
  .registers 2
  .prologue
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 416
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 420
    return-void
  :L1
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
    goto :L0
.end method

.method private initScrollView()V
  .registers 3
  .prologue
  .line 213
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
  .line 214
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setFocusable(Z)V
  .line 215
    const/high16 v0, 0x40000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setDescendantFocusability(I)V
  .line 216
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setWillNotDraw(Z)V
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 218
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTouchSlop:I
  .line 219
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mMinimumVelocity:I
  .line 220
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mMaximumVelocity:I
  .line 221
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverscrollDistance()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mOverscrollDistance:I
  .line 222
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mOverflingDistance:I
  .line 223
    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
  .registers 2
  .prologue
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 424
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 426
    return-void
.end method

.method private isOffScreen(Landroid/view/View;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 1082
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-nez v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method private static isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
  .registers 5
  .prologue
    const/4 v1, 1
  .line 1488
    if-ne p0, p1, :L1
  :L0
  .line 1493
    return v1
  :L1
  .line 1492
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1493
    instance-of v2, v0, Landroid/view/ViewGroup;
    if-eqz v2, :L3
    check-cast v0, Landroid/view/View;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L3
    move v0, v1
  :L2
    move v1, v0
    goto :L0
  :L3
    const/4 v0, 0
    goto :L2
.end method

.method private isWithinDeltaOfScreen(Landroid/view/View;II)Z
  .registers 6
  .prologue
  .line 1090
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1091
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1093
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v0, p2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    if-lt v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, p2
  .line 1094
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, p3
    if-gt v0, v1, :L1
    const/4 v0, 1
  :L0
  .line 1093
    return v0
  :L1
  .line 1094
    const/4 v0, 0
    goto :L0
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 702
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 704
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 705
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 709
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 710
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 711
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 712
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 713
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 716
    return-void
  :L2
  .line 709
    const/4 v0, 0
    goto :L0
.end method

.method private recycleVelocityTracker()V
  .registers 2
  .prologue
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 431
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 433
    return-void
.end method

.method private scrollAndFocus(III)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 995
  .line 997
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v0
  .line 998
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
  .line 999
    add-int v5, v4, v0
  .line 1000
    const/16 v0, 33
    if-ne p1, v0, :L4
    move v0, v1
  :L0
  .line 1002
    invoke-direct { p0, v0, p2, p3 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;
    move-result-object v3
  .line 1003
    if-nez v3, :L1
    move-object v3, p0
  :L1
  .line 1007
    if-lt p2, v4, :L5
    if-gt p3, v5, :L5
  :L2
  .line 1014
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
    if-eq v3, v0, :L3
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L3
  .line 1016
    return v2
  :L4
    move v0, v2
  .line 1000
    goto :L0
  :L5
  .line 1010
    if-eqz v0, :L7
    sub-int v0, p2, v4
  :L6
  .line 1011
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->doScrollY(I)V
    move v2, v1
    goto :L2
  :L7
  .line 1010
    sub-int v0, p3, v5
    goto :L6
.end method

.method private scrollToChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1275
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1278
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1280
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1282
    if-eqz v0, :L0
  .line 1283
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollBy(II)V
  :L0
  .line 1285
    return-void
.end method

.method private scrollToChildRect(Landroid/graphics/Rect;Z)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1296
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v2
  .line 1297
    if-eqz v2, :L2
    const/4 v0, 1
  :L0
  .line 1298
    if-eqz v0, :L1
  .line 1299
    if-eqz p2, :L3
  .line 1300
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollBy(II)V
  :L1
  .line 1305
    return v0
  :L2
    move v0, v1
  .line 1297
    goto :L0
  :L3
  .line 1302
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->smoothScrollBy(II)V
    goto :L1
.end method

.method public addView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 228
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 231
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 232
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 5
  .prologue
  .line 236
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 237
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 240
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V
  .line 241
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 6
  .prologue
  .line 254
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 255
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 258
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 259
    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 5
  .prologue
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 246
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 249
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 250
    return-void
.end method

.method public arrowScroll(I)Z
  .registers 9
  .prologue
    const/16 v6, 130
    const/4 v2, 0
  .line 1028
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1029
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 1031
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, v0, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
  .line 1033
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getMaxScrollAmount()I
    move-result v1
  .line 1035
    if-eqz v3, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v4
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v4
    if-eqz v4, :L4
  .line 1036
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1037
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1038
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v1
  .line 1039
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->doScrollY(I)V
  .line 1040
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L1
  .line 1062
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->isFocused()Z
    move-result v1
    if-eqz v1, :L2
  .line 1063
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1069
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getDescendantFocusability()I
    move-result v0
  .line 1070
    const/high16 v1, 0x20000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setDescendantFocusability(I)V
  .line 1071
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->requestFocus()Z
  .line 1072
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->setDescendantFocusability(I)V
  :L2
  .line 1074
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 1045
    const/16 v3, 33
    if-ne p1, v3, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    if-ge v3, v1, :L6
  .line 1046
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
  :L5
  .line 1056
    if-nez v1, :L7
    move v0, v2
  .line 1057
    goto :L3
  :L6
  .line 1047
    if-ne p1, v6, :L5
  .line 1048
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v3
    if-lez v3, :L5
  .line 1049
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 1050
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v5
    sub-int/2addr v4, v5
  .line 1051
    sub-int v5, v3, v4
    if-ge v5, v1, :L5
  .line 1052
    sub-int v1, v3, v4
    goto :L5
  :L7
  .line 1059
    if-ne p1, v6, :L9
  :L8
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->doScrollY(I)V
    goto :L1
  :L9
    neg-int v1, v1
    goto :L8
.end method

.method public computeScroll()V
  .registers 13
  .prologue
    const/4 v0, 1
    const/4 v5, 0
  .line 1216
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v1
    if-eqz v1, :L7
  .line 1233
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v3
  .line 1234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
  .line 1235
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v1
  .line 1236
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v2 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v11
  .line 1238
    if-ne v3, v1, :L0
    if-eq v4, v11, :L3
  :L0
  .line 1239
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v6
  .line 1240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getOverScrollMode()I
    move-result v2
  .line 1241
    if-eqz v2, :L1
    if-ne v2, v0, :L5
    if-lez v6, :L5
  :L1
    move v10, v0
  :L2
  .line 1244
    sub-int/2addr v1, v3
    sub-int v2, v11, v4
    iget v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mOverflingDistance:I
    move-object v0, p0
    move v7, v5
    move v9, v5
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->overScrollBy(IIIIIIIIZ)Z
  .line 1246
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v3, v4 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onScrollChanged(IIII)V
  .line 1248
    if-eqz v10, :L3
  .line 1249
    if-gez v11, :L6
    if-ltz v4, :L6
  .line 1250
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onAbsorb(I)V
  :L3
  .line 1257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->awakenScrollBars()Z
    move-result v0
    if-nez v0, :L4
  .line 1259
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L4
  .line 1267
    return-void
  :L5
    move v10, v5
  .line 1241
    goto :L2
  :L6
  .line 1251
    if-le v11, v6, :L3
    if-gt v4, v6, :L3
  .line 1252
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onAbsorb(I)V
    goto :L3
  :L7
  .line 1262
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1263
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 1264
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    goto :L4
.end method

.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
  .registers 9
  .prologue
    const/4 v2, 0
  .line 1317
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1371
    return v2
  :L1
  .line 1319
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v3
  .line 1320
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v0
  .line 1321
    add-int v1, v0, v3
  .line 1323
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getVerticalFadingEdgeLength()I
    move-result v4
  .line 1326
    iget v5, p1, Landroid/graphics/Rect;->top:I
    if-lez v5, :L2
  .line 1327
    add-int/2addr v0, v4
  :L2
  .line 1331
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    if-ge v5, v6, :L3
  .line 1332
    sub-int/2addr v1, v4
  :L3
  .line 1337
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-le v4, v1, :L7
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-le v4, v0, :L7
  .line 1342
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L6
  .line 1344
    iget v3, p1, Landroid/graphics/Rect;->top:I
    sub-int v0, v3, v0
    add-int/2addr v0, v2
  :L4
  .line 1351
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
  .line 1352
    sub-int v1, v2, v1
  .line 1353
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L5
    move v2, v0
  .line 1371
    goto :L0
  :L6
  .line 1347
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    add-int/2addr v0, v2
    goto :L4
  :L7
  .line 1355
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-ge v4, v0, :L10
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-ge v4, v1, :L10
  .line 1360
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L9
  .line 1362
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int v0, v1, v0
    sub-int v0, v2, v0
  :L8
  .line 1369
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    neg-int v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L5
  :L9
  .line 1365
    iget v1, p1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, v1
    sub-int v0, v2, v0
    goto :L8
  :L10
    move v0, v2
    goto :L5
.end method

.method protected computeVerticalScrollOffset()I
  .registers 3
  .prologue
  .line 1182
    const/4 v0, 0
    invoke-super { p0 }, Landroid/widget/FrameLayout;->computeVerticalScrollOffset()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method protected computeVerticalScrollRange()I
  .registers 5
  .prologue
    const/4 v3, 0
  .line 1162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
  .line 1163
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1164
    if-nez v0, :L1
    move v0, v1
  :L0
  .line 1177
    return v0
  :L1
  .line 1168
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 1169
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
  .line 1170
    sub-int v1, v0, v1
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 1171
    if-gez v2, :L2
  .line 1172
    sub-int/2addr v0, v2
    goto :L0
  :L2
  .line 1173
    if-le v2, v1, :L0
  .line 1174
    sub-int v1, v2, v1
    add-int/2addr v0, v1
    goto :L0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 3
  .prologue
  .line 349
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->executeKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 8
  .prologue
  .line 1570
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V
  .line 1571
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    if-eqz v0, :L3
  .line 1572
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v0
  .line 1573
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L1
  .line 1574
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1575
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1577
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v3
    int-to-float v3, v3
    const/4 v4, 0
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(II)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1578
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v4
    invoke-virtual { v3, v2, v4 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->setSize(II)V
  .line 1579
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v2
    if-eqz v2, :L0
  .line 1580
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L0
  .line 1582
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L1
  .line 1584
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L3
  .line 1585
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1586
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1587
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v3
  .line 1589
    neg-int v4, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v5
    add-int/2addr v4, v5
    int-to-float v4, v4
  .line 1590
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v5
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v0, v3
    int-to-float v0, v0
  .line 1589
    invoke-virtual { p1, v4, v0 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1591
    const/high16 v0, 0x43340000
    int-to-float v4, v2
    const/4 v5, 0
    invoke-virtual { p1, v0, v4, v5 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 1592
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->setSize(II)V
  .line 1593
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1594
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1596
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L3
  .line 1599
    return-void
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 6
  .prologue
    const/16 v0, 33
    const/4 v1, 0
    const/16 v2, 130
  .line 361
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->setEmpty()V
  .line 363
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->canScroll()Z
    move-result v3
    if-nez v3, :L4
  .line 364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isFocused()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/4 v3, 4
    if-eq v0, v3, :L2
  .line 365
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 366
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 367
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v3
    invoke-virtual { v3, p0, v0, v2 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v0
  .line 369
    if-eqz v0, :L3
    if-eq v0, p0, :L3
  .line 371
    invoke-virtual { v0, v2 }, Landroid/view/View;->requestFocus(I)Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L1
    move v1, v0
  :L2
  .line 399
    return v1
  :L3
    move v0, v1
  .line 371
    goto :L1
  :L4
  .line 377
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v3
    if-nez v3, :L2
  .line 378
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v3
    sparse-switch v3, :L12
    goto :L2
  :L5
  .line 380
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v1
    if-nez v1, :L6
  .line 381
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L6
  .line 383
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L7
  .line 387
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v0
    if-nez v0, :L8
  .line 388
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L8
  .line 390
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L9
  .line 394
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result v3
    if-eqz v3, :L11
  :L10
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->pageScroll(I)Z
    goto :L2
  :L11
    move v0, v2
    goto :L10
  .line 378
  :L12
  .sparse-switch
    19 -> :L5
    20 -> :L7
    62 -> :L9
  .end sparse-switch
.end method

.method public fling(I)V
  .registers 13
  .prologue
    const/4 v3, 0
  .line 1504
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1505
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v1
    sub-int v4, v0, v1
  .line 1506
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
  .line 1508
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
    sub-int/2addr v5, v4
  .line 1509
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v8
    div-int/lit8 v10, v4, 2
    move v4, p1
    move v5, v3
    move v6, v3
    move v7, v3
    move v9, v3
  .line 1508
    invoke-virtual/range { v0 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  .line 1511
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-nez v0, :L0
  .line 1512
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    const-string v1, "ScrollView-fling"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L0
  .line 1515
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L1
  .line 1517
    return-void
.end method

.method public fullScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 964
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 965
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
  .line 967
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v3, Landroid/graphics/Rect;->top:I
  .line 968
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 970
    if-eqz v0, :L1
  .line 971
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
  .line 972
    if-lez v0, :L1
  .line 973
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 974
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    add-int/2addr v0, v3
    iput v0, v1, Landroid/graphics/Rect;->bottom:I
  .line 975
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  :L1
  .line 979
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 964
    goto :L0
.end method

.method protected getBottomFadingEdgeStrength()F
  .registers 5
  .prologue
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 190
    const/4 v0, 0
  :L0
  .line 200
    return v0
  :L1
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 194
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 195
    const/4 v2, 0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int v1, v2, v1
  .line 196
    if-ge v1, v0, :L2
  .line 197
    int-to-float v1, v1
    int-to-float v0, v0
    div-float v0, v1, v0
    goto :L0
  :L2
  .line 200
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method public getMaxScrollAmount()I
  .registers 4
  .prologue
  .line 208
    const/high16 v0, 0x3f000000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getBottom()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getTop()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getTopFadingEdgeStrength()F
  .registers 3
  .prologue
  .line 175
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 176
    const/4 v0, 0
  :L0
  .line 184
    return v0
  :L1
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L2
  .line 181
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    int-to-float v1, v1
    int-to-float v0, v0
    div-float v0, v1, v0
    goto :L0
  :L2
  .line 184
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method protected getVerticalScrollFactor()F
  .registers 5
  .prologue
  .line 1620
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVerticalScrollFactor:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 1621
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 1622
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    const v2, 16842829
    const/4 v3, 1
    invoke-virtual { v1, v2, v0, v3 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v1
    if-eqz v1, :L1
  .line 1623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVerticalScrollFactor:F
  :L0
  .line 1628
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVerticalScrollFactor:F
    return v0
  :L1
  .line 1625
    const/high16 v0, 0x42800000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVerticalScrollFactor:F
    goto :L0
.end method

.method public isFillViewport()Z
  .registers 2
  .prologue
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFillViewport:Z
    return v0
.end method

.method public isFlinging()Z
  .registers 2
  .prologue
  .line 1605
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isSmoothScrollingEnabled()Z
  .registers 2
  .prologue
  .line 304
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mSmoothScrollingEnabled:Z
    return v0
.end method

.method protected measureChild(Landroid/view/View;II)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 1187
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 1192
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v1
  .line 1193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 1192
    invoke-static { p2, v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 1195
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 1197
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 1198
    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
  .registers 9
  .prologue
  .line 1203
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 1206
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v1, v2
    add-int/2addr v1, p3
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 1205
    invoke-static { p2, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildMeasureSpec(III)I
    move-result v1
  .line 1208
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v2
    const/4 v2, 0
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 1211
    invoke-virtual { p1, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 1212
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 1439
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 1441
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L0
  .line 1442
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 1443
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L0
  .line 1445
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1446
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 1447
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L1
  .line 1449
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 720
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
  .line 721
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L5
  :L0
  .line 744
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L1
    return v0
  :L2
  .line 723
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-nez v0, :L0
  .line 724
    const/16 v0, 9
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
  .line 725
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-eqz v1, :L0
  .line 726
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getVerticalScrollFactor()F
    move-result v1
    mul-float/2addr v0, v1
    float-to-int v1, v0
  .line 727
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v0
  .line 728
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
  .line 729
    sub-int v1, v2, v1
  .line 730
    if-gez v1, :L4
  .line 731
    const/4 v0, 0
  :L3
  .line 735
    if-eq v0, v2, :L0
  .line 736
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v1
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 737
    const/4 v0, 1
    goto :L1
  :L4
  .line 732
    if-gt v1, v0, :L3
    move v0, v1
    goto :L3
  .line 721
  :L5
  .packed-switch 8
    :L2
  .end packed-switch
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .prologue
  .line 812
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 813
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
  .line 814
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
  :L0
  .line 815
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V
  .line 816
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V
  .line 817
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V
  .line 818
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V
  .line 819
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V
  .line 820
    return-void
  :L1
  .line 814
    const/4 v0, 0
    goto :L0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 4
  .prologue
  .line 794
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 795
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V
  .line 796
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 797
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v0
  .line 798
    if-lez v0, :L1
  .line 799
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V
  .line 800
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    if-lez v1, :L0
  .line 801
    const/16 v1, 8192
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L0
  .line 803
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L1
  .line 804
    const/16 v0, 4096
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L1
  .line 808
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v4, -1
    const/4 v0, 1
    const/4 v3, 0
  .line 457
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
  .line 458
    const/4 v2, 2
    if-ne v1, v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v2, :L1
  :L0
  .line 559
    return v0
  :L1
  .line 465
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
    if-nez v2, :L2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->canScrollVertically(I)Z
    move-result v2
    if-nez v2, :L2
    move v0, v3
  .line 466
    goto :L0
  :L2
  .line 469
    and-int/lit16 v1, v1, 255
    packed-switch v1, :L12
  :L3
  .line 559
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    goto :L0
  :L4
  .line 480
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 481
    if-eq v1, v4, :L3
  .line 486
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v2
  .line 487
    if-ne v2, v4, :L5
  .line 488
    const-string v0, "ScrollView"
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
  .line 493
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
  .line 494
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
    sub-int v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 495
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTouchSlop:I
    if-le v2, v3, :L3
  .line 496
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 497
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 498
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->initVelocityTrackerIfNotExists()V
  .line 499
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 500
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-nez v1, :L6
  .line 501
    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    const-string v2, "ScrollView-scroll"
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L6
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getParent()Landroid/view/ViewParent;
    move-result-object v1
  .line 504
    if-eqz v1, :L3
  .line 505
    invoke-interface { v1, v0 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto :L3
  :L7
  .line 512
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 513
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    float-to-int v2, v2
    invoke-direct { p0, v2, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->inChild(II)Z
    move-result v2
    if-nez v2, :L8
  .line 514
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 515
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->recycleVelocityTracker()V
    goto :L3
  :L8
  .line 523
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 524
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 526
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->initOrResetVelocityTracker()V
  .line 527
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 533
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v1
    if-nez v1, :L9
    move v3, v0
  :L9
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 534
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-nez v0, :L3
  .line 535
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    const-string v1, "ScrollView-scroll"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    goto/16 :L3
  :L10
  .line 543
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 544
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 545
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->recycleVelocityTracker()V
  .line 546
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L3
  .line 547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
    goto/16 :L3
  :L11
  .line 551
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L3
  .line 469
  :L12
  .packed-switch 0
    :L7
    :L10
    :L4
    :L10
    :L3
    :L3
    :L11
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
  .line 1453
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 1454
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsLayoutDirty:Z
  .line 1456
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-static { v0, p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1457
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1459
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 1462
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollTo(II)V
  .line 1463
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .prologue
  .line 317
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 319
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFillViewport:Z
    if-nez v0, :L1
  :L0
  .line 344
    return-void
  :L1
  .line 323
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 324
    if-eqz v0, :L0
  .line 328
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 329
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getMeasuredHeight()I
    move-result v2
  .line 331
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    if-ge v0, v2, :L0
  .line 332
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 335
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 334
    invoke-static { p1, v3, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 336
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
  .line 338
    const/high16 v3, 0x40000000
  .line 339
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 341
    invoke-virtual { v1, v0, v2 }, Landroid/view/View;->measure(II)V
    goto :L0
.end method

.method protected onOverScrolled(IIZZ)V
  .registers 12
  .prologue
    const/4 v3, 0
  .line 751
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L1
  .line 752
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 753
    if-eqz p4, :L0
  .line 754
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
  :L0
  .line 760
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->awakenScrollBars()Z
  .line 761
    return-void
  :L1
  .line 757
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
    goto :L0
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 1399
    const/4 v1, 2
    if-ne p1, v1, :L3
  .line 1400
    const/16 p1, 130
  :L0
  .line 1405
    if-nez p2, :L4
  .line 1406
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, p0, v2, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  :L1
  .line 1410
    if-nez v1, :L5
  :L2
  .line 1418
    return v0
  :L3
  .line 1401
    const/4 v1, 1
    if-ne p1, v1, :L0
  .line 1402
    const/16 p1, 33
    goto :L0
  :L4
  .line 1407
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, p2, p1 }, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;
    move-result-object v1
    goto :L1
  :L5
  .line 1414
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
  .line 1418
    invoke-virtual { v1, p1, p2 }, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result v0
    goto :L2
.end method

.method protected onScrollChanged(IIII)V
  .registers 7
  .prologue
  .line 1610
    if-eq p2, p4, :L0
  .line 1611
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->lastScrollMs:J
  :L0
  .line 1613
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onScrollChanged(IIII)V
  .line 1614
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .prologue
  .line 1467
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 1469
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1470
    if-eqz v0, :L0
    if-ne p0, v0, :L1
  :L0
  .line 1482
    return-void
  :L1
  .line 1476
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p4 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-eqz v1, :L0
  .line 1477
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1478
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1479
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1480
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->doScrollY(I)V
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 15
  .prologue
    const/4 v10, -1
    const/4 v9, 1
    const/4 v1, 0
  .line 564
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->initVelocityTrackerIfNotExists()V
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 567
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 569
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L26
  :L0
    move v1, v9
  :L1
  .line 698
    return v1
  :L2
  .line 571
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-eqz v0, :L1
  .line 574
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L6
    move v0, v9
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L4
  .line 575
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 576
    if-eqz v0, :L4
  .line 577
    invoke-interface { v0, v9 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L4
  .line 585
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L5
  .line 586
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 587
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L5
  .line 588
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 589
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L5
  .line 594
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 595
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    goto :L0
  :L6
    move v0, v1
  .line 574
    goto :L3
  :L7
  .line 599
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 600
    if-ne v0, v10, :L8
  .line 601
    const-string v0, "ScrollView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Invalid pointerId="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " in onTouchEvent"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L8
  .line 605
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
  .line 606
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
    sub-int/2addr v2, v0
  .line 607
    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-nez v3, :L10
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTouchSlop:I
    if-le v3, v4, :L10
  .line 608
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getParent()Landroid/view/ViewParent;
    move-result-object v3
  .line 609
    if-eqz v3, :L9
  .line 610
    invoke-interface { v3, v9 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L9
  .line 612
    iput-boolean v9, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
  .line 613
    if-lez v2, :L16
  .line 614
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTouchSlop:I
    sub-int/2addr v2, v3
  :L10
  .line 619
    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v3, :L0
  .line 621
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v11
  .line 624
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v12
  .line 625
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v6
  .line 626
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getOverScrollMode()I
    move-result v0
  .line 627
    if-eqz v0, :L11
    if-ne v0, v9, :L17
    if-lez v6, :L17
  :L11
    move v10, v9
  :L12
  .line 630
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
    iget v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mOverscrollDistance:I
    move-object v0, p0
    move v3, v1
    move v5, v1
    move v7, v1
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->overScrollBy(IIIIIIIIZ)Z
    move-result v0
    if-eqz v0, :L13
  .line 633
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L13
  .line 635
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v11, v12 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onScrollChanged(IIII)V
  .line 637
    if-eqz v10, :L0
  .line 638
    add-int v0, v12, v2
  .line 639
    if-gez v0, :L18
  .line 640
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onPull(F)V
  .line 641
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L14
  .line 642
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onRelease()V
  :L14
  .line 650
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
  .line 651
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L15
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  :L15
  .line 652
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
    goto/16 :L0
  :L16
  .line 616
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTouchSlop:I
    add-int/2addr v2, v3
    goto :L10
  :L17
    move v10, v1
  .line 627
    goto :L12
  :L18
  .line 644
    if-le v0, v6, :L14
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onPull(F)V
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L14
  .line 647
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->onRelease()V
    goto :L14
  :L19
  .line 658
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
  .line 659
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 660
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 661
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
  .line 663
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v2
    if-lez v2, :L20
  .line 664
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mMinimumVelocity:I
    if-le v2, v3, :L21
  .line 665
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->fling(I)V
  :L20
  .line 674
    iput v10, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 675
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->endDrag()V
    goto/16 :L0
  :L21
  .line 667
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
  .line 668
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
  .line 667
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L20
  .line 669
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
    goto :L20
  :L22
  .line 679
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 680
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L23
  .line 681
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L23
  .line 683
    iput v10, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
  .line 684
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->endDrag()V
    goto/16 :L0
  :L24
  .line 688
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 689
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
  .line 690
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    goto/16 :L0
  :L25
  .line 694
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .line 695
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastMotionY:I
    goto/16 :L0
  .line 569
  :L26
  .packed-switch 0
    :L2
    :L19
    :L7
    :L22
    :L0
    :L24
    :L25
  .end packed-switch
.end method

.method public pageScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 928
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 929
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
  .line 931
    if-eqz v0, :L3
  .line 932
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  .line 933
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
  .line 934
    if-lez v0, :L1
  .line 935
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 936
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v3
    if-le v1, v3, :L1
  .line 937
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    sub-int/2addr v0, v2
    iput v0, v1, Landroid/graphics/Rect;->top:I
  :L1
  .line 946
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 948
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 928
    goto :L0
  :L3
  .line 941
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v3, v2
    iput v3, v0, Landroid/graphics/Rect;->top:I
  .line 942
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    if-gez v0, :L1
  .line 943
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v0, Landroid/graphics/Rect;->top:I
    goto :L1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 765
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 789
    return v0
  :L1
  .line 768
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
    move v0, v1
  .line 769
    goto :L0
  :L2
  .line 771
    sparse-switch p1, :L7
    move v0, v1
  .line 789
    goto :L0
  :L3
  .line 773
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 774
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    add-int/2addr v2, v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollRange()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L4
  .line 776
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->smoothScrollTo(II)V
    goto :L0
  :L4
    move v0, v1
  .line 779
    goto :L0
  :L5
  .line 781
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 782
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    sub-int v2, v3, v2
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 783
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L6
  .line 784
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->smoothScrollTo(II)V
    goto :L0
  :L6
    move v0, v1
  .line 787
    goto :L0
  .line 771
  :L7
  .sparse-switch
    4096 -> :L3
    8192 -> :L5
  .end sparse-switch
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1376
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsLayoutDirty:Z
    if-nez v0, :L1
  .line 1377
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1382
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 1383
    return-void
  :L1
  .line 1380
    iput-object p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mChildToScrollTo:Landroid/view/View;
    goto :L0
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 7
  .prologue
  .line 1425
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getScrollX()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1426
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getScrollY()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1425
    invoke-virtual { p2, v0, v1 }, Landroid/graphics/Rect;->offset(II)V
  .line 1428
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollToChildRect(Landroid/graphics/Rect;Z)Z
    move-result v0
    return v0
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 2
  .prologue
  .line 437
    if-eqz p1, :L0
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->recycleVelocityTracker()V
  :L0
  .line 440
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 441
    return-void
.end method

.method public requestLayout()V
  .registers 2
  .prologue
  .line 1433
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mIsLayoutDirty:Z
  .line 1434
    invoke-super { p0 }, Landroid/widget/FrameLayout;->requestLayout()V
  .line 1435
    return-void
.end method

.method public scrollTo(II)V
  .registers 7
  .prologue
  .line 1543
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1544
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1545
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-static { p1, v1, v2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->clamp(III)I
    move-result v1
  .line 1546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-static { p2, v2, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->clamp(III)I
    move-result v0
  .line 1547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v2
    if-ne v1, v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v2
    if-eq v0, v2, :L1
  :L0
  .line 1548
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  :L1
  .line 1551
    return-void
.end method

.method public setFillViewport(Z)V
  .registers 3
  .prologue
  .line 294
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFillViewport:Z
    if-eq p1, v0, :L0
  .line 295
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFillViewport:Z
  .line 296
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->requestLayout()V
  :L0
  .line 298
    return-void
.end method

.method public setOverScrollMode(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1555
    const/4 v0, 2
    if-eq p1, v0, :L1
  .line 1556
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    if-nez v0, :L0
  .line 1557
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 1558
    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
  .line 1559
    new-instance v1, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
  :L0
  .line 1565
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setOverScrollMode(I)V
  .line 1566
    return-void
  :L1
  .line 1562
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
  .line 1563
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
    goto :L0
.end method

.method public setSmoothScrollingEnabled(Z)V
  .registers 2
  .prologue
  .line 312
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mSmoothScrollingEnabled:Z
  .line 313
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .prologue
  .line 170
    const/4 v0, 1
    return v0
.end method

.method public final smoothScrollBy(II)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 1119
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1144
    return-void
  :L1
  .line 1123
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastScroll:J
    sub-long/2addr v0, v2
  .line 1124
    const-wide/16 v2, 250
    cmp-long v0, v0, v2
    if-lez v0, :L3
  .line 1125
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1126
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 1127
    sub-int v0, v1, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1128
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
  .line 1129
    add-int v2, v1, p2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    sub-int/2addr v0, v1
  .line 1131
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { v2, v3, v1, v4, v0 }, Landroid/widget/OverScroller;->startScroll(IIII)V
  .line 1132
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1143
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mLastScroll:J
    goto :L0
  :L3
  .line 1134
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 1135
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 1136
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1137
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;->finish()V
  .line 1138
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/jellybean/notification/JbScrollView$StrictSpan;
  :L4
  .line 1141
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->scrollBy(II)V
    goto :L2
.end method

.method public final smoothScrollTo(II)V
  .registers 5
  .prologue
  .line 1153
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollX()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->getScrollY()I
    move-result v1
    sub-int v1, p2, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->smoothScrollBy(II)V
  .line 1154
    return-void
.end method
