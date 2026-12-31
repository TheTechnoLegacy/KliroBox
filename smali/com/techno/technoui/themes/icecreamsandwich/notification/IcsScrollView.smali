.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;
.super Landroid/widget/FrameLayout;
.source "IcsScrollView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  }
.end annotation

.field final static ANIMATED_SCROLL_GAP:I = 250

.field private final static INVALID_POINTER:I = -1

.field final static MAX_SCROLL_FACTOR:F = 0.5F

.field private final static TAG:Ljava/lang/String; = "ScrollView"

.field public lastScrollMs:J

.field private mActivePointerId:I

.field private mChildToScrollTo:Landroid/view/View;

.field private mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;

.field private mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;

.field private mFillViewport:Z

.field private mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;

.field private mIsBeingDragged:Z

.field private mIsLayoutDirty:Z

.field private mLastMotionY:I

.field private mLastScroll:J

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mOverflingDistance:I

.field private mOverscrollDistance:I

.field private mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;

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
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
  .line 90
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsLayoutDirty:Z
  .line 97
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 104
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 120
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mSmoothScrollingEnabled:Z
  .line 133
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 150
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  .line 151
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  .line 165
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->initScrollView()V
  .line 166
    return-void
.end method

.method private canScroll()Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 265
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 266
    if-eqz v1, :L0
  .line 267
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 268
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    add-int/2addr v1, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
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
  .line 1604
    if-ge p1, p2, :L0
    if-gez p0, :L2
  :L0
  .line 1620
    const/4 p0, 0
  :L1
  .line 1630
    return p0
  :L2
  .line 1622
    add-int v0, p1, p0
    if-le v0, p2, :L1
  .line 1628
    sub-int p0, p2, p1
    goto :L1
.end method

.method private doScrollY(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1075
    if-eqz p1, :L0
  .line 1076
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mSmoothScrollingEnabled:Z
    if-eqz v0, :L1
  .line 1077
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->smoothScrollBy(II)V
  :L0
  .line 1082
    return-void
  :L1
  .line 1079
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollBy(II)V
    goto :L0
.end method

.method private endDrag()V
  .registers 2
  .prologue
  .line 1492
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 1494
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->recycleVelocityTracker()V
  .line 1496
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    if-eqz v0, :L0
  .line 1497
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onRelease()V
  .line 1498
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onRelease()V
  :L0
  .line 1501
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1502
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 1503
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L1
  .line 1505
    return-void
.end method

.method private findFocusableViewInBounds(ZII)Landroid/view/View;
  .registers 16
  .prologue
    const/4 v3, 1
    const/4 v6, 0
  .line 821
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getFocusables(I)Ljava/util/ArrayList;
    move-result-object v8
  .line 822
    const/4 v4, 0
  .line 833
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v9
    move v7, v6
    move v2, v6
  :L0
  .line 834
    if-ge v7, v9, :L11
  .line 835
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 836
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v5
  .line 837
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v10
  .line 839
    if-ge p2, v10, :L12
    if-ge v5, p3, :L12
  .line 845
    if-ge p2, v5, :L3
    if-ge v10, p3, :L3
    move v1, v3
  :L1
  .line 848
    if-nez v4, :L4
  :L2
  .line 834
    add-int/lit8 v5, v7, 1
    move v7, v5
    move v2, v1
    move-object v4, v0
    goto :L0
  :L3
    move v1, v6
  .line 845
    goto :L1
  :L4
  .line 853
    if-eqz p1, :L5
  .line 854
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v11
    if-lt v5, v11, :L6
  :L5
    if-nez p1, :L8
  .line 856
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v5
    if-le v10, v5, :L8
  :L6
    move v5, v3
  :L7
  .line 858
    if-eqz v2, :L9
  .line 859
    if-eqz v1, :L12
    if-eqz v5, :L12
    move v1, v2
  .line 865
    goto :L2
  :L8
    move v5, v6
  .line 856
    goto :L7
  :L9
  .line 868
    if-eqz v1, :L10
    move v1, v3
  .line 871
    goto :L2
  :L10
  .line 872
    if-eqz v5, :L12
    move v1, v2
  .line 877
    goto :L2
  :L11
  .line 884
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
  .line 795
  .line 796
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 797
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 799
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 798
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 801
    return v0
.end method

.method private inChild(II)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 404
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
  .line 405
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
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
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 416
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 420
    return-void
  :L1
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
    goto :L0
.end method

.method private initScrollView()V
  .registers 3
  .prologue
  .line 213
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
  .line 214
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setFocusable(Z)V
  .line 215
    const/high16 v0, 0x40000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setDescendantFocusability(I)V
  .line 216
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setWillNotDraw(Z)V
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 218
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTouchSlop:I
  .line 219
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mMinimumVelocity:I
  .line 220
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mMaximumVelocity:I
  .line 221
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverscrollDistance()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mOverscrollDistance:I
  .line 222
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mOverflingDistance:I
  .line 223
    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
  .registers 2
  .prologue
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 424
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 426
    return-void
.end method

.method private isOffScreen(Landroid/view/View;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 1054
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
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
  .line 1460
    if-ne p0, p1, :L1
  :L0
  .line 1465
    return v1
  :L1
  .line 1464
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1465
    instance-of v2, v0, Landroid/view/ViewGroup;
    if-eqz v2, :L3
    check-cast v0, Landroid/view/View;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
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
  .line 1062
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1063
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1065
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v0, p2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    if-lt v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, p2
  .line 1066
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, p3
    if-gt v0, v1, :L1
    const/4 v0, 1
  :L0
  .line 1065
    return v0
  :L1
  .line 1066
    const/4 v0, 0
    goto :L0
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 674
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 676
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 677
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 681
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 682
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 683
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 684
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 685
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 688
    return-void
  :L2
  .line 681
    const/4 v0, 0
    goto :L0
.end method

.method private recycleVelocityTracker()V
  .registers 2
  .prologue
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 431
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 433
    return-void
.end method

.method private scrollAndFocus(III)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 967
  .line 969
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v0
  .line 970
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
  .line 971
    add-int v5, v4, v0
  .line 972
    const/16 v0, 33
    if-ne p1, v0, :L4
    move v0, v1
  :L0
  .line 974
    invoke-direct { p0, v0, p2, p3 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;
    move-result-object v3
  .line 975
    if-nez v3, :L1
    move-object v3, p0
  :L1
  .line 979
    if-lt p2, v4, :L5
    if-gt p3, v5, :L5
  :L2
  .line 986
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
    if-eq v3, v0, :L3
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L3
  .line 988
    return v2
  :L4
    move v0, v2
  .line 972
    goto :L0
  :L5
  .line 982
    if-eqz v0, :L7
    sub-int v0, p2, v4
  :L6
  .line 983
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->doScrollY(I)V
    move v2, v1
    goto :L2
  :L7
  .line 982
    sub-int v0, p3, v5
    goto :L6
.end method

.method private scrollToChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1247
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1250
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1252
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1254
    if-eqz v0, :L0
  .line 1255
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollBy(II)V
  :L0
  .line 1257
    return-void
.end method

.method private scrollToChildRect(Landroid/graphics/Rect;Z)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1268
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v2
  .line 1269
    if-eqz v2, :L2
    const/4 v0, 1
  :L0
  .line 1270
    if-eqz v0, :L1
  .line 1271
    if-eqz p2, :L3
  .line 1272
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollBy(II)V
  :L1
  .line 1277
    return v0
  :L2
    move v0, v1
  .line 1269
    goto :L0
  :L3
  .line 1274
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->smoothScrollBy(II)V
    goto :L1
.end method

.method public addView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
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
  .line 1000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1001
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 1003
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, v0, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
  .line 1005
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getMaxScrollAmount()I
    move-result v1
  .line 1007
    if-eqz v3, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v4
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v4
    if-eqz v4, :L4
  .line 1008
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1009
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1010
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v1
  .line 1011
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->doScrollY(I)V
  .line 1012
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L1
  .line 1034
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->isFocused()Z
    move-result v1
    if-eqz v1, :L2
  .line 1035
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1041
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getDescendantFocusability()I
    move-result v0
  .line 1042
    const/high16 v1, 0x20000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setDescendantFocusability(I)V
  .line 1043
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->requestFocus()Z
  .line 1044
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->setDescendantFocusability(I)V
  :L2
  .line 1046
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 1017
    const/16 v3, 33
    if-ne p1, v3, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    if-ge v3, v1, :L6
  .line 1018
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
  :L5
  .line 1028
    if-nez v1, :L7
    move v0, v2
  .line 1029
    goto :L3
  :L6
  .line 1019
    if-ne p1, v6, :L5
  .line 1020
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v3
    if-lez v3, :L5
  .line 1021
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 1022
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v5
    sub-int/2addr v4, v5
  .line 1023
    sub-int v5, v3, v4
    if-ge v5, v1, :L5
  .line 1024
    sub-int v1, v3, v4
    goto :L5
  :L7
  .line 1031
    if-ne p1, v6, :L9
  :L8
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->doScrollY(I)V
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
  .line 1188
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v1
    if-eqz v1, :L7
  .line 1205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v3
  .line 1206
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
  .line 1207
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v1
  .line 1208
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v2 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v11
  .line 1210
    if-ne v3, v1, :L0
    if-eq v4, v11, :L3
  :L0
  .line 1211
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v6
  .line 1212
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getOverScrollMode()I
    move-result v2
  .line 1213
    if-eqz v2, :L1
    if-ne v2, v0, :L5
    if-lez v6, :L5
  :L1
    move v10, v0
  :L2
  .line 1216
    sub-int/2addr v1, v3
    sub-int v2, v11, v4
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mOverflingDistance:I
    move-object v0, p0
    move v7, v5
    move v9, v5
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->overScrollBy(IIIIIIIIZ)Z
  .line 1218
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v3, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->onScrollChanged(IIII)V
  .line 1220
    if-eqz v10, :L3
  .line 1221
    if-gez v11, :L6
    if-ltz v4, :L6
  .line 1222
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onAbsorb(I)V
  :L3
  .line 1229
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->awakenScrollBars()Z
    move-result v0
    if-nez v0, :L4
  .line 1231
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L4
  .line 1239
    return-void
  :L5
    move v10, v5
  .line 1213
    goto :L2
  :L6
  .line 1223
    if-le v11, v6, :L3
    if-gt v4, v6, :L3
  .line 1224
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onAbsorb(I)V
    goto :L3
  :L7
  .line 1234
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1235
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 1236
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    goto :L4
.end method

.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
  .registers 9
  .prologue
    const/4 v2, 0
  .line 1289
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1343
    return v2
  :L1
  .line 1291
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v3
  .line 1292
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v0
  .line 1293
    add-int v1, v0, v3
  .line 1295
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getVerticalFadingEdgeLength()I
    move-result v4
  .line 1298
    iget v5, p1, Landroid/graphics/Rect;->top:I
    if-lez v5, :L2
  .line 1299
    add-int/2addr v0, v4
  :L2
  .line 1303
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    if-ge v5, v6, :L3
  .line 1304
    sub-int/2addr v1, v4
  :L3
  .line 1309
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-le v4, v1, :L7
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-le v4, v0, :L7
  .line 1314
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L6
  .line 1316
    iget v3, p1, Landroid/graphics/Rect;->top:I
    sub-int v0, v3, v0
    add-int/2addr v0, v2
  :L4
  .line 1323
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
  .line 1324
    sub-int v1, v2, v1
  .line 1325
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L5
    move v2, v0
  .line 1343
    goto :L0
  :L6
  .line 1319
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    add-int/2addr v0, v2
    goto :L4
  :L7
  .line 1327
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-ge v4, v0, :L10
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-ge v4, v1, :L10
  .line 1332
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L9
  .line 1334
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int v0, v1, v0
    sub-int v0, v2, v0
  :L8
  .line 1341
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    neg-int v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L5
  :L9
  .line 1337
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
  .line 1154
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
  .line 1134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
  .line 1135
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1136
    if-nez v0, :L1
    move v0, v1
  :L0
  .line 1149
    return v0
  :L1
  .line 1140
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 1141
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
  .line 1142
    sub-int v1, v0, v1
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 1143
    if-gez v2, :L2
  .line 1144
    sub-int/2addr v0, v2
    goto :L0
  :L2
  .line 1145
    if-le v2, v1, :L0
  .line 1146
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
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->executeKeyEvent(Landroid/view/KeyEvent;)Z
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
  .line 1542
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V
  .line 1543
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    if-eqz v0, :L3
  .line 1544
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v0
  .line 1545
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L1
  .line 1546
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1547
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1549
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v3
    int-to-float v3, v3
    const/4 v4, 0
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(II)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1550
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v4
    invoke-virtual { v3, v2, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->setSize(II)V
  .line 1551
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v2
    if-eqz v2, :L0
  .line 1552
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L0
  .line 1554
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L1
  .line 1556
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L3
  .line 1557
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1558
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1559
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v3
  .line 1561
    neg-int v4, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v5
    add-int/2addr v4, v5
    int-to-float v4, v4
  .line 1562
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v5
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v0, v3
    int-to-float v0, v0
  .line 1561
    invoke-virtual { p1, v4, v0 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1563
    const/high16 v0, 0x43340000
    int-to-float v4, v2
    const/4 v5, 0
    invoke-virtual { p1, v0, v4, v5 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 1564
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->setSize(II)V
  .line 1565
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1566
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1568
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L3
  .line 1571
    return-void
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 6
  .prologue
    const/16 v0, 33
    const/4 v1, 0
    const/16 v2, 130
  .line 361
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->setEmpty()V
  .line 363
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->canScroll()Z
    move-result v3
    if-nez v3, :L4
  .line 364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isFocused()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/4 v3, 4
    if-eq v0, v3, :L2
  .line 365
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->findFocus()Landroid/view/View;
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
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L6
  .line 383
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L7
  .line 387
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v0
    if-nez v0, :L8
  .line 388
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L8
  .line 390
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L9
  .line 394
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result v3
    if-eqz v3, :L11
  :L10
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->pageScroll(I)Z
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
  .line 1476
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1477
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v1
    sub-int v4, v0, v1
  .line 1478
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
  .line 1480
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
    sub-int/2addr v5, v4
  .line 1481
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v8
    div-int/lit8 v10, v4, 2
    move v4, p1
    move v5, v3
    move v6, v3
    move v7, v3
    move v9, v3
  .line 1480
    invoke-virtual/range { v0 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  .line 1483
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-nez v0, :L0
  .line 1484
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    const-string v1, "ScrollView-fling"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L0
  .line 1487
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L1
  .line 1489
    return-void
.end method

.method public fullScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 936
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 937
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
  .line 939
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v3, Landroid/graphics/Rect;->top:I
  .line 940
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 942
    if-eqz v0, :L1
  .line 943
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
  .line 944
    if-lez v0, :L1
  .line 945
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 946
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v3
    add-int/2addr v0, v3
    iput v0, v1, Landroid/graphics/Rect;->bottom:I
  .line 947
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  :L1
  .line 951
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 936
    goto :L0
.end method

.method protected getBottomFadingEdgeStrength()F
  .registers 5
  .prologue
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 190
    const/4 v0, 0
  :L0
  .line 200
    return v0
  :L1
  .line 193
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 194
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 195
    const/4 v2, 0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getBottom()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getTop()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 176
    const/4 v0, 0
  :L0
  .line 184
    return v0
  :L1
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L2
  .line 181
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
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
  .line 1592
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVerticalScrollFactor:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 1593
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 1594
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    const v2, 16842829
    const/4 v3, 1
    invoke-virtual { v1, v2, v0, v3 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v1
    if-eqz v1, :L1
  .line 1595
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVerticalScrollFactor:F
  :L0
  .line 1600
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVerticalScrollFactor:F
    return v0
  :L1
  .line 1597
    const/high16 v0, 0x42800000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVerticalScrollFactor:F
    goto :L0
.end method

.method public isFillViewport()Z
  .registers 2
  .prologue
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFillViewport:Z
    return v0
.end method

.method public isFlinging()Z
  .registers 2
  .prologue
  .line 1577
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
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
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mSmoothScrollingEnabled:Z
    return v0
.end method

.method protected measureChild(Landroid/view/View;II)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 1159
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 1164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v1
  .line 1165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 1164
    invoke-static { p2, v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 1167
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 1169
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 1170
    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
  .registers 9
  .prologue
  .line 1175
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 1178
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v1, v2
    add-int/2addr v1, p3
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 1177
    invoke-static { p2, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildMeasureSpec(III)I
    move-result v1
  .line 1180
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v2
    const/4 v2, 0
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 1183
    invoke-virtual { p1, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 1184
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 1411
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 1413
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L0
  .line 1414
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 1415
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L0
  .line 1417
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L1
  .line 1418
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 1419
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L1
  .line 1421
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 692
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
  .line 693
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L5
  :L0
  .line 716
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L1
    return v0
  :L2
  .line 695
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-nez v0, :L0
  .line 696
    const/16 v0, 9
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
  .line 697
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-eqz v1, :L0
  .line 698
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getVerticalScrollFactor()F
    move-result v1
    mul-float/2addr v0, v1
    float-to-int v1, v0
  .line 699
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v0
  .line 700
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
  .line 701
    sub-int v1, v2, v1
  .line 702
    if-gez v1, :L4
  .line 703
    const/4 v0, 0
  :L3
  .line 707
    if-eq v0, v2, :L0
  .line 708
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v1
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 709
    const/4 v0, 1
    goto :L1
  :L4
  .line 704
    if-gt v1, v0, :L3
    move v0, v1
    goto :L3
  .line 693
  :L5
  .packed-switch 8
    :L2
  .end packed-switch
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .prologue
  .line 784
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 785
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V
  .line 786
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
  :L0
  .line 787
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V
  .line 788
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V
  .line 789
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V
  .line 790
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V
  .line 791
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V
  .line 792
    return-void
  :L1
  .line 786
    const/4 v0, 0
    goto :L0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 4
  .prologue
  .line 766
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 767
    const-string v0, "android.widget.ScrollView"
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V
  .line 768
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 769
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v0
  .line 770
    if-lez v0, :L1
  .line 771
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V
  .line 772
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    if-lez v1, :L0
  .line 773
    const/16 v1, 8192
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L0
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L1
  .line 776
    const/16 v0, 4096
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V
  :L1
  .line 780
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v0, 1
    const/4 v4, -1
    const/4 v3, 0
  .line 457
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
  .line 458
    const/4 v2, 2
    if-ne v1, v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v2, :L1
  :L0
  .line 548
    return v0
  :L1
  .line 462
    and-int/lit16 v1, v1, 255
    packed-switch v1, :L10
  :L2
  .line 548
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    goto :L0
  :L3
  .line 473
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 474
    if-eq v1, v4, :L2
  .line 479
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v2
  .line 480
    if-ne v2, v4, :L4
  .line 481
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
    goto :L2
  :L4
  .line 486
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
  .line 487
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
    sub-int v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 488
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTouchSlop:I
    if-le v2, v3, :L2
  .line 489
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 490
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 491
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->initVelocityTrackerIfNotExists()V
  .line 492
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-nez v0, :L2
  .line 494
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    const-string v1, "ScrollView-scroll"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    goto :L2
  :L5
  .line 501
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 502
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    float-to-int v2, v2
    invoke-direct { p0, v2, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->inChild(II)Z
    move-result v2
    if-nez v2, :L6
  .line 503
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 504
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->recycleVelocityTracker()V
    goto :L2
  :L6
  .line 512
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 513
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 515
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->initOrResetVelocityTracker()V
  .line 516
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 522
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v1
    if-nez v1, :L7
    move v3, v0
  :L7
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 523
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-nez v0, :L2
  .line 524
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    const-string v1, "ScrollView-scroll"
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScrollStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    goto/16 :L2
  :L8
  .line 532
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 533
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 534
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->recycleVelocityTracker()V
  .line 535
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L2
  .line 536
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
    goto/16 :L2
  :L9
  .line 540
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L2
  .line 462
  :L10
  .packed-switch 0
    :L5
    :L8
    :L3
    :L8
    :L2
    :L2
    :L9
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
  .line 1425
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 1426
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsLayoutDirty:Z
  .line 1428
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-static { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1429
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1431
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 1434
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollTo(II)V
  .line 1435
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .prologue
  .line 317
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 319
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFillViewport:Z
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 329
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getMeasuredHeight()I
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
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 334
    invoke-static { p1, v3, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 336
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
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
  .line 723
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L1
  .line 724
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 725
    if-eqz p4, :L0
  .line 726
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
  :L0
  .line 732
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->awakenScrollBars()Z
  .line 733
    return-void
  :L1
  .line 729
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
    goto :L0
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 1371
    const/4 v1, 2
    if-ne p1, v1, :L3
  .line 1372
    const/16 p1, 130
  :L0
  .line 1377
    if-nez p2, :L4
  .line 1378
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, p0, v2, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  :L1
  .line 1382
    if-nez v1, :L5
  :L2
  .line 1390
    return v0
  :L3
  .line 1373
    const/4 v1, 1
    if-ne p1, v1, :L0
  .line 1374
    const/16 p1, 33
    goto :L0
  :L4
  .line 1379
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, p2, p1 }, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;
    move-result-object v1
    goto :L1
  :L5
  .line 1386
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
  .line 1390
    invoke-virtual { v1, p1, p2 }, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result v0
    goto :L2
.end method

.method protected onScrollChanged(IIII)V
  .registers 7
  .prologue
  .line 1582
    if-eq p2, p4, :L0
  .line 1583
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->lastScrollMs:J
  :L0
  .line 1585
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onScrollChanged(IIII)V
  .line 1586
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .prologue
  .line 1439
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 1441
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1442
    if-eqz v0, :L0
    if-ne p0, v0, :L1
  :L0
  .line 1454
    return-void
  :L1
  .line 1448
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p4 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-eqz v1, :L0
  .line 1449
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1450
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1451
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1452
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->doScrollY(I)V
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 15
  .prologue
    const/4 v10, -1
    const/4 v9, 1
    const/4 v1, 0
  .line 553
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->initVelocityTrackerIfNotExists()V
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 556
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 558
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L22
  :L0
    move v1, v9
  :L1
  .line 670
    return v1
  :L2
  .line 560
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-eqz v0, :L5
    move v0, v9
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
  .line 561
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L1
  .line 569
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 570
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 571
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 572
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 573
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L4
  .line 578
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 579
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    goto :L0
  :L5
    move v0, v1
  .line 560
    goto :L3
  :L6
  .line 583
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 584
    if-ne v0, v10, :L7
  .line 585
    const-string v0, "ScrollView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Invalid pointerId="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " in onTouchEvent"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L7
  .line 589
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
  .line 590
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
    sub-int/2addr v2, v0
  .line 591
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v3, :L0
  .line 593
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 595
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v11
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v12
  .line 597
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v6
  .line 598
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getOverScrollMode()I
    move-result v0
  .line 599
    if-eqz v0, :L8
    if-ne v0, v9, :L13
    if-lez v6, :L13
  :L8
    move v10, v9
  :L9
  .line 602
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mOverscrollDistance:I
    move-object v0, p0
    move v3, v1
    move v5, v1
    move v7, v1
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->overScrollBy(IIIIIIIIZ)Z
    move-result v0
    if-eqz v0, :L10
  .line 605
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L10
  .line 607
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v11, v12 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->onScrollChanged(IIII)V
  .line 609
    if-eqz v10, :L0
  .line 610
    add-int v0, v12, v2
  .line 611
    if-gez v0, :L14
  .line 612
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onPull(F)V
  .line 613
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L11
  .line 614
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onRelease()V
  :L11
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
  .line 623
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L12
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L0
  :L12
  .line 624
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
    goto/16 :L0
  :L13
    move v10, v1
  .line 599
    goto :L9
  :L14
  .line 616
    if-le v0, v6, :L11
  .line 617
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onPull(F)V
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L11
  .line 619
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->onRelease()V
    goto :L11
  :L15
  .line 630
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 632
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 633
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
  .line 635
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v2
    if-lez v2, :L16
  .line 636
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mMinimumVelocity:I
    if-le v2, v3, :L17
  .line 637
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->fling(I)V
  :L16
  .line 646
    iput v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 647
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->endDrag()V
    goto/16 :L0
  :L17
  .line 639
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
  .line 640
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
  .line 639
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L16
  .line 641
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
    goto :L16
  :L18
  .line 651
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 652
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L19
  .line 653
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L19
  .line 655
    iput v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
  .line 656
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->endDrag()V
    goto/16 :L0
  :L20
  .line 660
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 661
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
  .line 662
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    goto/16 :L0
  :L21
  .line 666
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .line 667
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastMotionY:I
    goto/16 :L0
  .line 558
  :L22
  .packed-switch 0
    :L2
    :L15
    :L6
    :L18
    :L0
    :L20
    :L21
  .end packed-switch
.end method

.method public pageScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 900
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 901
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
  .line 903
    if-eqz v0, :L3
  .line 904
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  .line 905
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
  .line 906
    if-lez v0, :L1
  .line 907
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 908
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v3
    if-le v1, v3, :L1
  .line 909
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    sub-int/2addr v0, v2
    iput v0, v1, Landroid/graphics/Rect;->top:I
  :L1
  .line 918
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 920
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 900
    goto :L0
  :L3
  .line 913
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v3, v2
    iput v3, v0, Landroid/graphics/Rect;->top:I
  .line 914
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    if-gez v0, :L1
  .line 915
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v0, Landroid/graphics/Rect;->top:I
    goto :L1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 737
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 761
    return v0
  :L1
  .line 740
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
    move v0, v1
  .line 741
    goto :L0
  :L2
  .line 743
    sparse-switch p1, :L7
    move v0, v1
  .line 761
    goto :L0
  :L3
  .line 745
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 746
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    add-int/2addr v2, v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollRange()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 747
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L4
  .line 748
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->smoothScrollTo(II)V
    goto :L0
  :L4
    move v0, v1
  .line 751
    goto :L0
  :L5
  .line 753
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 754
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    sub-int v2, v3, v2
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 755
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v3
    if-eq v2, v3, :L6
  .line 756
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->smoothScrollTo(II)V
    goto :L0
  :L6
    move v0, v1
  .line 759
    goto :L0
  .line 743
  :L7
  .sparse-switch
    4096 -> :L3
    8192 -> :L5
  .end sparse-switch
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1348
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsLayoutDirty:Z
    if-nez v0, :L1
  .line 1349
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1354
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 1355
    return-void
  :L1
  .line 1352
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mChildToScrollTo:Landroid/view/View;
    goto :L0
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 7
  .prologue
  .line 1397
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getScrollX()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1398
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getScrollY()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1397
    invoke-virtual { p2, v0, v1 }, Landroid/graphics/Rect;->offset(II)V
  .line 1400
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollToChildRect(Landroid/graphics/Rect;Z)Z
    move-result v0
    return v0
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 2
  .prologue
  .line 437
    if-eqz p1, :L0
  .line 438
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->recycleVelocityTracker()V
  :L0
  .line 440
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V
  .line 441
    return-void
.end method

.method public requestLayout()V
  .registers 2
  .prologue
  .line 1405
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mIsLayoutDirty:Z
  .line 1406
    invoke-super { p0 }, Landroid/widget/FrameLayout;->requestLayout()V
  .line 1407
    return-void
.end method

.method public scrollTo(II)V
  .registers 7
  .prologue
  .line 1515
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1516
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1517
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-static { p1, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->clamp(III)I
    move-result v1
  .line 1518
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-static { p2, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->clamp(III)I
    move-result v0
  .line 1519
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v2
    if-ne v1, v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v2
    if-eq v0, v2, :L1
  :L0
  .line 1520
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  :L1
  .line 1523
    return-void
.end method

.method public setFillViewport(Z)V
  .registers 3
  .prologue
  .line 294
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFillViewport:Z
    if-eq p1, v0, :L0
  .line 295
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFillViewport:Z
  .line 296
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->requestLayout()V
  :L0
  .line 298
    return-void
.end method

.method public setOverScrollMode(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1527
    const/4 v0, 2
    if-eq p1, v0, :L1
  .line 1528
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    if-nez v0, :L0
  .line 1529
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 1530
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
  .line 1531
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
  :L0
  .line 1537
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setOverScrollMode(I)V
  .line 1538
    return-void
  :L1
  .line 1534
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowTop:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
  .line 1535
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mEdgeGlowBottom:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
    goto :L0
.end method

.method public setSmoothScrollingEnabled(Z)V
  .registers 2
  .prologue
  .line 312
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mSmoothScrollingEnabled:Z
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
  .line 1091
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1116
    return-void
  :L1
  .line 1095
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastScroll:J
    sub-long/2addr v0, v2
  .line 1096
    const-wide/16 v2, 250
    cmp-long v0, v0, v2
    if-lez v0, :L3
  .line 1097
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1098
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 1099
    sub-int v0, v1, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1100
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
  .line 1101
    add-int v2, v1, p2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    sub-int/2addr v0, v1
  .line 1103
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { v2, v3, v1, v4, v0 }, Landroid/widget/OverScroller;->startScroll(IIII)V
  .line 1104
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->postInvalidateOnAnimation()V
  :L2
  .line 1115
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mLastScroll:J
    goto :L0
  :L3
  .line 1106
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 1107
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  .line 1108
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    if-eqz v0, :L4
  .line 1109
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;->finish()V
  .line 1110
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->mFlingStrictSpan:Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView$StrictSpan;
  :L4
  .line 1113
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->scrollBy(II)V
    goto :L2
.end method

.method public final smoothScrollTo(II)V
  .registers 5
  .prologue
  .line 1125
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollX()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->getScrollY()I
    move-result v1
    sub-int v1, p2, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsScrollView;->smoothScrollBy(II)V
  .line 1126
    return-void
.end method
