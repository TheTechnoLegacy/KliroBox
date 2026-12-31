.class public Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
.super Landroid/widget/FrameLayout;
.source "KkScrollView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  }
.end annotation

.field final static ANIMATED_SCROLL_GAP:I = 250

.field private final static INVALID_POINTER:I = -1

.field final static MAX_SCROLL_FACTOR:F = 0.5F

.field private final static TAG:Ljava/lang/String; = "ScrollView"

.field public lastScrollMs:J

.field private mActivePointerId:I

.field private mChildToScrollTo:Landroid/view/View;

.field private mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;

.field private mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;

.field private mFillViewport:Z

.field private mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;

.field private mIsBeingDragged:Z

.field private mIsLayoutDirty:Z

.field private mLastMotionY:I

.field private mLastScroll:J

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mOverflingDistance:I

.field private mOverscrollDistance:I

.field private mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;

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
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
  .line 90
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsLayoutDirty:Z
  .line 97
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 104
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 120
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mSmoothScrollingEnabled:Z
  .line 133
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 150
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  .line 151
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  .line 165
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->initScrollView()V
  .line 166
    return-void
.end method

.method private canScroll()Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 265
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 266
    if-eqz v1, :L0
  .line 267
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 268
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    add-int/2addr v1, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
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
  .line 1631
    if-ge p1, p2, :L0
    if-gez p0, :L2
  :L0
  .line 1647
    const/4 p0, 0
  :L1
  .line 1657
    return p0
  :L2
  .line 1649
    add-int v0, p1, p0
    if-le v0, p2, :L1
  .line 1655
    sub-int p0, p2, p1
    goto :L1
.end method

.method private doScrollY(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1102
    if-eqz p1, :L0
  .line 1103
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mSmoothScrollingEnabled:Z
    if-eqz v0, :L1
  .line 1104
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->smoothScrollBy(II)V
  :L0
  .line 1109
    return-void
  :L1
  .line 1106
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollBy(II)V
    goto :L0
.end method

.method private endDrag()V
  .registers 2
  .prologue
  .line 1519
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 1521
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->recycleVelocityTracker()V
  .line 1523
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    if-eqz v0, :L0
  .line 1524
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onRelease()V
  .line 1525
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onRelease()V
  :L0
  .line 1528
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1529
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 1530
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L1
  .line 1532
    return-void
.end method

.method private findFocusableViewInBounds(ZII)Landroid/view/View;
  .registers 16
  .prologue
    const/4 v3, 1
    const/4 v6, 0
  .line 848
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getFocusables(I)Ljava/util/ArrayList;
    move-result-object v8
  .line 849
    const/4 v4, 0
  .line 860
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v9
    move v7, v6
    move v2, v6
  :L0
  .line 861
    if-ge v7, v9, :L11
  .line 862
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 863
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v5
  .line 864
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v10
  .line 866
    if-ge p2, v10, :L12
    if-ge v5, p3, :L12
  .line 872
    if-ge p2, v5, :L3
    if-ge v10, p3, :L3
    move v1, v3
  :L1
  .line 875
    if-nez v4, :L4
  :L2
  .line 861
    add-int/lit8 v5, v7, 1
    move v7, v5
    move v2, v1
    move-object v4, v0
    goto :L0
  :L3
    move v1, v6
  .line 872
    goto :L1
  :L4
  .line 880
    if-eqz p1, :L5
  .line 881
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v11
    if-lt v5, v11, :L6
  :L5
    if-nez p1, :L8
  .line 883
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v5
    if-le v10, v5, :L8
  :L6
    move v5, v3
  :L7
  .line 885
    if-eqz v2, :L9
  .line 886
    if-eqz v1, :L12
    if-eqz v5, :L12
    move v1, v2
  .line 892
    goto :L2
  :L8
    move v5, v6
  .line 883
    goto :L7
  :L9
  .line 895
    if-eqz v1, :L10
    move v1, v3
  .line 898
    goto :L2
  :L10
  .line 899
    if-eqz v5, :L12
    move v1, v2
  .line 904
    goto :L2
  :L11
  .line 911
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
  .line 822
  .line 823
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 824
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 826
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 825
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 828
    return v0
.end method

.method private inChild(II)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 404
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
  .line 405
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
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
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 416
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 420
    return-void
  :L1
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
    goto :L0
.end method

.method private initScrollView()V
  .registers 3
  .prologue
  .line 213
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
  .line 214
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setFocusable(Z)V
  .line 215
    const/high16 v0, 0x40000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setDescendantFocusability(I)V
  .line 216
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setWillNotDraw(Z)V
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 218
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTouchSlop:I
  .line 219
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mMinimumVelocity:I
  .line 220
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mMaximumVelocity:I
  .line 221
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverscrollDistance()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mOverscrollDistance:I
  .line 222
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mOverflingDistance:I
  .line 223
    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
  .registers 2
  .prologue
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 424
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 426
    return-void
.end method

.method private isOffScreen(Landroid/view/View;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 1081
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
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
  .line 1487
    if-ne p0, p1, :L1
  :L0
  .line 1492
    return v1
  :L1
  .line 1491
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1492
    instance-of v2, v0, Landroid/view/ViewGroup;
    if-eqz v2, :L3
    check-cast v0, Landroid/view/View;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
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
  .line 1089
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1090
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1092
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v0, p2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    if-lt v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, p2
  .line 1093
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, p3
    if-gt v0, v1, :L1
    const/4 v0, 1
  :L0
  .line 1092
    return v0
  :L1
  .line 1093
    const/4 v0, 0
    goto :L0
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 701
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 703
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 704
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 708
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 709
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 710
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 711
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 712
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 715
    return-void
  :L2
  .line 708
    const/4 v0, 0
    goto :L0
.end method

.method private recycleVelocityTracker()V
  .registers 2
  .prologue
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 431
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 433
    return-void
.end method

.method private scrollAndFocus(III)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 994
  .line 996
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v0
  .line 997
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
  .line 998
    add-int v5, v4, v0
  .line 999
    const/16 v0, 33
    if-ne p1, v0, :L4
    move v0, v1
  :L0
  .line 1001
    invoke-direct { p0, v0, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;
    move-result-object v3
  .line 1002
    if-nez v3, :L1
    move-object v3, p0
  :L1
  .line 1006
    if-lt p2, v4, :L5
    if-gt p3, v5, :L5
  :L2
  .line 1013
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
    if-eq v3, v0, :L3
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L3
  .line 1015
    return v2
  :L4
    move v0, v2
  .line 999
    goto :L0
  :L5
  .line 1009
    if-eqz v0, :L7
    sub-int v0, p2, v4
  :L6
  .line 1010
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->doScrollY(I)V
    move v2, v1
    goto :L2
  :L7
  .line 1009
    sub-int v0, p3, v5
    goto :L6
.end method

.method private scrollToChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1274
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1277
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1279
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1281
    if-eqz v0, :L0
  .line 1282
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollBy(II)V
  :L0
  .line 1284
    return-void
.end method

.method private scrollToChildRect(Landroid/graphics/Rect;Z)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1295
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v2
  .line 1296
    if-eqz v2, :L2
    const/4 v0, 1
  :L0
  .line 1297
    if-eqz v0, :L1
  .line 1298
    if-eqz p2, :L3
  .line 1299
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollBy(II)V
  :L1
  .line 1304
    return v0
  :L2
    move v0, v1
  .line 1296
    goto :L0
  :L3
  .line 1301
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->smoothScrollBy(II)V
    goto :L1
.end method

.method public addView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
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
  .line 1027
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1028
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 1030
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, v0, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
  .line 1032
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getMaxScrollAmount()I
    move-result v1
  .line 1034
    if-eqz v3, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v4
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v4
    if-eqz v4, :L4
  .line 1035
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1036
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1037
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v1
  .line 1038
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->doScrollY(I)V
  .line 1039
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L1
  .line 1061
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->isFocused()Z
    move-result v1
    if-eqz v1, :L2
  .line 1062
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1068
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getDescendantFocusability()I
    move-result v0
  .line 1069
    const/high16 v1, 0x20000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setDescendantFocusability(I)V
  .line 1070
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->requestFocus()Z
  .line 1071
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->setDescendantFocusability(I)V
  :L2
  .line 1073
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 1044
    const/16 v3, 33
    if-ne p1, v3, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    if-ge v3, v1, :L6
  .line 1045
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
  :L5
  .line 1055
    if-nez v1, :L7
    move v0, v2
  .line 1056
    goto :L3
  :L6
  .line 1046
    if-ne p1, v6, :L5
  .line 1047
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v3
    if-lez v3, :L5
  .line 1048
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 1049
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v5
    sub-int/2addr v4, v5
  .line 1050
    sub-int v5, v3, v4
    if-ge v5, v1, :L5
  .line 1051
    sub-int v1, v3, v4
    goto :L5
  :L7
  .line 1058
    if-ne p1, v6, :L9
  :L8
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->doScrollY(I)V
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
  .line 1215
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v1
    if-eqz v1, :L7
  .line 1232
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v3
  .line 1233
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
  .line 1234
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v1
  .line 1235
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v2 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v11
  .line 1237
    if-ne v3, v1, :L0
    if-eq v4, v11, :L3
  :L0
  .line 1238
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v6
  .line 1239
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getOverScrollMode()I
    move-result v2
  .line 1240
    if-eqz v2, :L1
    if-ne v2, v0, :L5
    if-lez v6, :L5
  :L1
    move v10, v0
  :L2
  .line 1243
    sub-int/2addr v1, v3
    sub-int v2, v11, v4
    iget v8, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mOverflingDistance:I
    move-object v0, p0
    move v7, v5
    move v9, v5
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->overScrollBy(IIIIIIIIZ)Z
  .line 1245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->onScrollChanged(IIII)V
  .line 1247
    if-eqz v10, :L3
  .line 1248
    if-gez v11, :L6
    if-ltz v4, :L6
  .line 1249
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onAbsorb(I)V
  :L3
  .line 1256
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->awakenScrollBars()Z
    move-result v0
    if-nez v0, :L4
  .line 1258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L4
  .line 1266
    return-void
  :L5
    move v10, v5
  .line 1240
    goto :L2
  :L6
  .line 1250
    if-le v11, v6, :L3
    if-gt v4, v6, :L3
  .line 1251
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onAbsorb(I)V
    goto :L3
  :L7
  .line 1261
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1262
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 1263
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    goto :L4
.end method

.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
  .registers 9
  .prologue
    const/4 v2, 0
  .line 1316
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1370
    return v2
  :L1
  .line 1318
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v3
  .line 1319
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v0
  .line 1320
    add-int v1, v0, v3
  .line 1322
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getVerticalFadingEdgeLength()I
    move-result v4
  .line 1325
    iget v5, p1, Landroid/graphics/Rect;->top:I
    if-lez v5, :L2
  .line 1326
    add-int/2addr v0, v4
  :L2
  .line 1330
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    if-ge v5, v6, :L3
  .line 1331
    sub-int/2addr v1, v4
  :L3
  .line 1336
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-le v4, v1, :L7
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-le v4, v0, :L7
  .line 1341
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L6
  .line 1343
    iget v3, p1, Landroid/graphics/Rect;->top:I
    sub-int v0, v3, v0
    add-int/2addr v0, v2
  :L4
  .line 1350
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
  .line 1351
    sub-int v1, v2, v1
  .line 1352
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L5
    move v2, v0
  .line 1370
    goto :L0
  :L6
  .line 1346
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    add-int/2addr v0, v2
    goto :L4
  :L7
  .line 1354
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-ge v4, v0, :L10
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-ge v4, v1, :L10
  .line 1359
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L9
  .line 1361
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int v0, v1, v0
    sub-int v0, v2, v0
  :L8
  .line 1368
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    neg-int v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L5
  :L9
  .line 1364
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
  .line 1181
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
  .line 1161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
  .line 1162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1163
    if-nez v0, :L1
    move v0, v1
  :L0
  .line 1176
    return v0
  :L1
  .line 1167
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 1168
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
  .line 1169
    sub-int v1, v0, v1
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 1170
    if-gez v2, :L2
  .line 1171
    sub-int/2addr v0, v2
    goto :L0
  :L2
  .line 1172
    if-le v2, v1, :L0
  .line 1173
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
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->executeKeyEvent(Landroid/view/KeyEvent;)Z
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
  .line 1569
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V
  .line 1570
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    if-eqz v0, :L3
  .line 1571
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v0
  .line 1572
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L1
  .line 1573
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1574
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1576
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v3
    int-to-float v3, v3
    const/4 v4, 0
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(II)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1577
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v4
    invoke-virtual { v3, v2, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->setSize(II)V
  .line 1578
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v2
    if-eqz v2, :L0
  .line 1579
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L0
  .line 1581
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L1
  .line 1583
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L3
  .line 1584
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1585
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1586
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v3
  .line 1588
    neg-int v4, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v5
    add-int/2addr v4, v5
    int-to-float v4, v4
  .line 1589
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v5
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v0, v3
    int-to-float v0, v0
  .line 1588
    invoke-virtual { p1, v4, v0 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1590
    const/high16 v0, 0x43340000
    int-to-float v4, v2
    const/4 v5, 0
    invoke-virtual { p1, v0, v4, v5 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 1591
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->setSize(II)V
  .line 1592
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1593
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1595
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L3
  .line 1598
    return-void
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 6
  .prologue
    const/16 v0, 33
    const/4 v1, 0
    const/16 v2, 130
  .line 361
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->setEmpty()V
  .line 363
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->canScroll()Z
    move-result v3
    if-nez v3, :L4
  .line 364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isFocused()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/4 v3, 4
    if-eq v0, v3, :L2
  .line 365
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->findFocus()Landroid/view/View;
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
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L6
  .line 383
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L7
  .line 387
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v0
    if-nez v0, :L8
  .line 388
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L8
  .line 390
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L9
  .line 394
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result v3
    if-eqz v3, :L11
  :L10
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->pageScroll(I)Z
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
  .line 1503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1504
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v1
    sub-int v4, v0, v1
  .line 1505
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
  .line 1507
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    sub-int/2addr v5, v4
  .line 1508
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v8
    div-int/lit8 v10, v4, 2
    move v4, p1
    move v5, v3
    move v6, v3
    move v7, v3
    move v9, v3
  .line 1507
    invoke-virtual/range { v0 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  .line 1510
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-nez v0, :L0
  .line 1511
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    const-string v1, "ScrollView-fling"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L0
  .line 1514
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L1
  .line 1516
    return-void
.end method

.method public fullScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 963
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 964
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
  .line 966
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v3, Landroid/graphics/Rect;->top:I
  .line 967
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 969
    if-eqz v0, :L1
  .line 970
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
  .line 971
    if-lez v0, :L1
  .line 972
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 973
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v3
    add-int/2addr v0, v3
    iput v0, v1, Landroid/graphics/Rect;->bottom:I
  .line 974
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  :L1
  .line 978
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 963
    goto :L0
.end method

.method protected getBottomFadingEdgeStrength()F
  .registers 5
  .prologue
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 190
    const/4 v0, 0
  :L0
  .line 200
    return v0
  :L1
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 194
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 195
    const/4 v2, 0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getBottom()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getTop()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 176
    const/4 v0, 0
  :L0
  .line 184
    return v0
  :L1
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L2
  .line 181
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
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
  .line 1619
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVerticalScrollFactor:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 1620
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 1621
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    const v2, 16842829
    const/4 v3, 1
    invoke-virtual { v1, v2, v0, v3 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v1
    if-eqz v1, :L1
  .line 1622
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVerticalScrollFactor:F
  :L0
  .line 1627
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVerticalScrollFactor:F
    return v0
  :L1
  .line 1624
    const/high16 v0, 0x42800000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVerticalScrollFactor:F
    goto :L0
.end method

.method public isFillViewport()Z
  .registers 2
  .prologue
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFillViewport:Z
    return v0
.end method

.method public isFlinging()Z
  .registers 2
  .prologue
  .line 1604
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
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
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mSmoothScrollingEnabled:Z
    return v0
.end method

.method protected measureChild(Landroid/view/View;II)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 1186
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 1191
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v1
  .line 1192
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 1191
    invoke-static { p2, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 1194
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 1196
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 1197
    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
  .registers 9
  .prologue
  .line 1202
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 1205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v1, v2
    add-int/2addr v1, p3
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 1204
    invoke-static { p2, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildMeasureSpec(III)I
    move-result v1
  .line 1207
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v2
    const/4 v2, 0
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 1210
    invoke-virtual { p1, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 1211
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 1438
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 1440
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L0
  .line 1441
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 1442
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L0
  .line 1444
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1445
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 1446
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L1
  .line 1448
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 719
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
  .line 720
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L5
  :L0
  .line 743
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L1
    return v0
  :L2
  .line 722
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-nez v0, :L0
  .line 723
    const/16 v0, 9
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
  .line 724
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-eqz v1, :L0
  .line 725
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getVerticalScrollFactor()F
    move-result v1
    mul-float/2addr v0, v1
    float-to-int v1, v0
  .line 726
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v0
  .line 727
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
  .line 728
    sub-int v1, v2, v1
  .line 729
    if-gez v1, :L4
  .line 730
    const/4 v0, 0
  :L3
  .line 734
    if-eq v0, v2, :L0
  .line 735
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v1
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 736
    const/4 v0, 1
    goto :L1
  :L4
  .line 731
    if-gt v1, v0, :L3
    move v0, v1
    goto :L3
  .line 720
  :L5
  .packed-switch 8
    :L2
  .end packed-switch
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .prologue
  .line 811
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 812
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
  .line 813
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
  :L0
  .line 814
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V
  .line 815
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V
  .line 816
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V
  .line 817
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V
  .line 818
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V
  .line 819
    return-void
  :L1
  .line 813
    const/4 v0, 0
    goto :L0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 4
  .prologue
  .line 793
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 794
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V
  .line 795
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 796
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v0
  .line 797
    if-lez v0, :L1
  .line 798
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V
  .line 799
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    if-lez v1, :L0
  .line 800
    const/16 v1, 8192
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L0
  .line 802
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L1
  .line 803
    const/16 v0, 4096
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L1
  .line 807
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
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v2, :L1
  :L0
  .line 559
    return v0
  :L1
  .line 465
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    if-nez v2, :L2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->canScrollVertically(I)Z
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
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    goto :L0
  :L4
  .line 480
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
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
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
    sub-int v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 495
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTouchSlop:I
    if-le v2, v3, :L3
  .line 496
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 497
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 498
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->initVelocityTrackerIfNotExists()V
  .line 499
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 500
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-nez v1, :L6
  .line 501
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    const-string v2, "ScrollView-scroll"
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L6
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getParent()Landroid/view/ViewParent;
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
    invoke-direct { p0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->inChild(II)Z
    move-result v2
    if-nez v2, :L8
  .line 514
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 515
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->recycleVelocityTracker()V
    goto :L3
  :L8
  .line 523
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 524
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 526
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->initOrResetVelocityTracker()V
  .line 527
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 533
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v1
    if-nez v1, :L9
    move v3, v0
  :L9
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 534
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-nez v0, :L3
  .line 535
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    const-string v1, "ScrollView-scroll"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    goto/16 :L3
  :L10
  .line 543
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 544
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 545
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->recycleVelocityTracker()V
  .line 546
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L3
  .line 547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
    goto/16 :L3
  :L11
  .line 551
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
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
  .line 1452
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 1453
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsLayoutDirty:Z
  .line 1455
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-static { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1456
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1458
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 1461
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollTo(II)V
  .line 1462
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .prologue
  .line 317
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 319
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFillViewport:Z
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 329
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getMeasuredHeight()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 334
    invoke-static { p1, v3, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 336
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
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
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L1
  .line 751
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 752
    if-eqz p4, :L0
  .line 753
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
  :L0
  .line 759
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->awakenScrollBars()Z
  .line 760
    return-void
  :L1
  .line 756
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
    goto :L0
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 1398
    const/4 v1, 2
    if-ne p1, v1, :L3
  .line 1399
    const/16 p1, 130
  :L0
  .line 1404
    if-nez p2, :L4
  .line 1405
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, p0, v2, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  :L1
  .line 1409
    if-nez v1, :L5
  :L2
  .line 1417
    return v0
  :L3
  .line 1400
    const/4 v1, 1
    if-ne p1, v1, :L0
  .line 1401
    const/16 p1, 33
    goto :L0
  :L4
  .line 1406
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, p2, p1 }, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;
    move-result-object v1
    goto :L1
  :L5
  .line 1413
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
  .line 1417
    invoke-virtual { v1, p1, p2 }, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result v0
    goto :L2
.end method

.method protected onScrollChanged(IIII)V
  .registers 7
  .prologue
  .line 1609
    if-eq p2, p4, :L0
  .line 1610
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->lastScrollMs:J
  :L0
  .line 1612
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onScrollChanged(IIII)V
  .line 1613
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .prologue
  .line 1466
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 1468
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1469
    if-eqz v0, :L0
    if-ne p0, v0, :L1
  :L0
  .line 1481
    return-void
  :L1
  .line 1475
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-eqz v1, :L0
  .line 1476
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1477
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1478
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1479
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->doScrollY(I)V
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v10, -1
    const/4 v9, 1
    const/4 v1, 0
  .line 564
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->initVelocityTrackerIfNotExists()V
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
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
  .line 697
    return v1
  :L2
  .line 571
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-eqz v0, :L1
  .line 574
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L6
    move v0, v9
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L4
  .line 575
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 576
    if-eqz v0, :L4
  .line 577
    invoke-interface { v0, v9 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L4
  .line 585
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L5
  .line 586
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 587
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L5
  .line 588
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 589
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L5
  .line 594
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 595
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
    goto :L0
  :L6
    move v0, v1
  .line 574
    goto :L3
  :L7
  .line 599
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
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
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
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
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
    sub-int/2addr v2, v0
  .line 607
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-nez v3, :L10
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTouchSlop:I
    if-le v3, v4, :L10
  .line 608
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getParent()Landroid/view/ViewParent;
    move-result-object v3
  .line 609
    if-eqz v3, :L9
  .line 610
    invoke-interface { v3, v9 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L9
  .line 612
    iput-boolean v9, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
  .line 613
    if-lez v2, :L16
  .line 614
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTouchSlop:I
    sub-int/2addr v2, v3
  :L10
  .line 619
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v3, :L0
  .line 621
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
  .line 624
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v11
  .line 625
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v6
  .line 626
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getOverScrollMode()I
    move-result v0
  .line 627
    if-eqz v0, :L11
    if-ne v0, v9, :L17
    if-lez v6, :L17
  :L11
    move v10, v9
  :L12
  .line 630
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
    iget v8, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mOverscrollDistance:I
    move-object v0, p0
    move v3, v1
    move v5, v1
    move v7, v1
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->overScrollBy(IIIIIIIIZ)Z
    move-result v0
    if-eqz v0, :L13
  .line 633
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L13
  .line 636
    if-eqz v10, :L0
  .line 637
    add-int v0, v11, v2
  .line 638
    if-gez v0, :L18
  .line 639
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onPull(F)V
  .line 640
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L14
  .line 641
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onRelease()V
  :L14
  .line 649
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
  .line 650
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L15
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  :L15
  .line 651
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
    goto/16 :L0
  :L16
  .line 616
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTouchSlop:I
    add-int/2addr v2, v3
    goto :L10
  :L17
    move v10, v1
  .line 627
    goto :L12
  :L18
  .line 643
    if-le v0, v6, :L14
  .line 644
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onPull(F)V
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L14
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->onRelease()V
    goto :L14
  :L19
  .line 657
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
  .line 658
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 659
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 660
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
  .line 662
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v2
    if-lez v2, :L20
  .line 663
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mMinimumVelocity:I
    if-le v2, v3, :L21
  .line 664
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->fling(I)V
  :L20
  .line 673
    iput v10, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 674
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->endDrag()V
    goto/16 :L0
  :L21
  .line 666
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
  .line 667
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
  .line 666
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L20
  .line 668
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
    goto :L20
  :L22
  .line 678
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 679
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L23
  .line 680
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L23
  .line 682
    iput v10, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
  .line 683
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->endDrag()V
    goto/16 :L0
  :L24
  .line 687
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 688
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
  .line 689
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
    goto/16 :L0
  :L25
  .line 693
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .line 694
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastMotionY:I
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
  .line 927
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 928
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
  .line 930
    if-eqz v0, :L3
  .line 931
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  .line 932
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
  .line 933
    if-lez v0, :L1
  .line 934
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 935
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v3
    if-le v1, v3, :L1
  .line 936
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    sub-int/2addr v0, v2
    iput v0, v1, Landroid/graphics/Rect;->top:I
  :L1
  .line 945
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 947
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 927
    goto :L0
  :L3
  .line 940
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v3, v2
    iput v3, v0, Landroid/graphics/Rect;->top:I
  .line 941
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    if-gez v0, :L1
  .line 942
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v0, Landroid/graphics/Rect;->top:I
    goto :L1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 764
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 788
    return v0
  :L1
  .line 767
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
    move v0, v1
  .line 768
    goto :L0
  :L2
  .line 770
    sparse-switch p1, :L7
    move v0, v1
  .line 788
    goto :L0
  :L3
  .line 772
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 773
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    add-int/2addr v2, v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollRange()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 774
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L4
  .line 775
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->smoothScrollTo(II)V
    goto :L0
  :L4
    move v0, v1
  .line 778
    goto :L0
  :L5
  .line 780
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 781
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    sub-int v2, v3, v2
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 782
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L6
  .line 783
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->smoothScrollTo(II)V
    goto :L0
  :L6
    move v0, v1
  .line 786
    goto :L0
  .line 770
  :L7
  .sparse-switch
    4096 -> :L3
    8192 -> :L5
  .end sparse-switch
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1375
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsLayoutDirty:Z
    if-nez v0, :L1
  .line 1376
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1381
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 1382
    return-void
  :L1
  .line 1379
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mChildToScrollTo:Landroid/view/View;
    goto :L0
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 7
  .prologue
  .line 1424
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getScrollX()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1425
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getScrollY()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1424
    invoke-virtual { p2, v0, v1 }, Landroid/graphics/Rect;->offset(II)V
  .line 1427
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollToChildRect(Landroid/graphics/Rect;Z)Z
    move-result v0
    return v0
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 2
  .prologue
  .line 437
    if-eqz p1, :L0
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->recycleVelocityTracker()V
  :L0
  .line 440
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 441
    return-void
.end method

.method public requestLayout()V
  .registers 2
  .prologue
  .line 1432
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mIsLayoutDirty:Z
  .line 1433
    invoke-super { p0 }, Landroid/widget/FrameLayout;->requestLayout()V
  .line 1434
    return-void
.end method

.method public scrollTo(II)V
  .registers 7
  .prologue
  .line 1542
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1543
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1544
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-static { p1, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->clamp(III)I
    move-result v1
  .line 1545
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-static { p2, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->clamp(III)I
    move-result v0
  .line 1546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v2
    if-ne v1, v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v2
    if-eq v0, v2, :L1
  :L0
  .line 1547
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  :L1
  .line 1550
    return-void
.end method

.method public setFillViewport(Z)V
  .registers 3
  .prologue
  .line 294
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFillViewport:Z
    if-eq p1, v0, :L0
  .line 295
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFillViewport:Z
  .line 296
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->requestLayout()V
  :L0
  .line 298
    return-void
.end method

.method public setOverScrollMode(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1554
    const/4 v0, 2
    if-eq p1, v0, :L1
  .line 1555
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    if-nez v0, :L0
  .line 1556
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 1557
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
  .line 1558
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
  :L0
  .line 1564
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setOverScrollMode(I)V
  .line 1565
    return-void
  :L1
  .line 1561
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
  .line 1562
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
    goto :L0
.end method

.method public setSmoothScrollingEnabled(Z)V
  .registers 2
  .prologue
  .line 312
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mSmoothScrollingEnabled:Z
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
  .line 1118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1143
    return-void
  :L1
  .line 1122
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastScroll:J
    sub-long/2addr v0, v2
  .line 1123
    const-wide/16 v2, 250
    cmp-long v0, v0, v2
    if-lez v0, :L3
  .line 1124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1125
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 1126
    sub-int v0, v1, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1127
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
  .line 1128
    add-int v2, v1, p2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    sub-int/2addr v0, v1
  .line 1130
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { v2, v3, v1, v4, v0 }, Landroid/widget/OverScroller;->startScroll(IIII)V
  .line 1131
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1142
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mLastScroll:J
    goto :L0
  :L3
  .line 1133
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 1134
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 1135
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1136
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;->finish()V
  .line 1137
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView$StrictSpan;
  :L4
  .line 1140
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->scrollBy(II)V
    goto :L2
.end method

.method public final smoothScrollTo(II)V
  .registers 5
  .prologue
  .line 1152
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollX()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->getScrollY()I
    move-result v1
    sub-int v1, p2, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->smoothScrollBy(II)V
  .line 1153
    return-void
.end method
