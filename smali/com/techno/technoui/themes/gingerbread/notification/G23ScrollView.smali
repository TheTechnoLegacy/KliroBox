.class public Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
.super Landroid/widget/FrameLayout;
.source "G23ScrollView.java"

.field final static ANIMATED_SCROLL_GAP:I = 250

.field private final static INVALID_POINTER:I = -1

.field final static MAX_SCROLL_FACTOR:F = 0.5F

.field private mActivePointerId:I

.field private mChildToScrollTo:Landroid/view/View;

.field private mFillViewport:Z

.field private mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;

.field private mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;

.field private mIsBeingDragged:Z

.field private mIsLayoutDirty:Z

.field private mLastMotionY:F

.field private mLastScroll:J

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mOverflingDistance:I

.field private mOverscrollDistance:I

.field private mScrollViewMovedFocus:Z

.field private mScroller:Landroid/widget/OverScroller;

.field private mSmoothScrollingEnabled:Z

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 137
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 138
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 141
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 142
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 6
  .prologue
    const/4 v1, 1
  .line 145
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 64
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
  .line 85
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsLayoutDirty:Z
  .line 92
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 99
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 115
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mSmoothScrollingEnabled:Z
  .line 128
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 146
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->initG23ScrollView()V
  .line 149
    return-void
.end method

.method private canScroll()Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 243
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 244
    if-eqz v1, :L0
  .line 245
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 246
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v3
    add-int/2addr v1, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v3
    add-int/2addr v1, v3
    if-ge v2, v1, :L0
    const/4 v0, 1
  :L0
  .line 248
    return v0
.end method

.method private clamp(III)I
  .registers 5
  .prologue
  .line 1434
    if-ge p2, p3, :L0
    if-gez p1, :L2
  :L0
  .line 1450
    const/4 p1, 0
  :L1
  .line 1460
    return p1
  :L2
  .line 1452
    add-int v0, p2, p1
    if-le v0, p3, :L1
  .line 1458
    sub-int p1, p3, p2
    goto :L1
.end method

.method private doScrollY(I)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 964
    if-eqz p1, :L0
  .line 965
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mSmoothScrollingEnabled:Z
    if-eqz v0, :L1
  .line 966
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->smoothScrollBy(II)V
  :L0
  .line 971
    return-void
  :L1
  .line 968
    invoke-virtual { p0, v1, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollBy(II)V
    goto :L0
.end method

.method private findFocusableViewInBounds(ZII)Landroid/view/View;
  .registers 16
  .prologue
    const/4 v3, 1
    const/4 v6, 0
  .line 704
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getFocusables(I)Ljava/util/ArrayList;
    move-result-object v8
  .line 705
    const/4 v4, 0
  .line 716
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v9
    move v7, v6
    move v2, v6
  :L0
  .line 717
    if-ge v7, v9, :L11
  .line 718
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 719
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v5
  .line 720
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v10
  .line 722
    if-ge p2, v10, :L12
    if-ge v5, p3, :L12
  .line 728
    if-ge p2, v5, :L3
    if-ge v10, p3, :L3
    move v1, v3
  :L1
  .line 731
    if-nez v4, :L4
  :L2
  .line 717
    add-int/lit8 v5, v7, 1
    move v7, v5
    move v2, v1
    move-object v4, v0
    goto :L0
  :L3
    move v1, v6
  .line 728
    goto :L1
  :L4
  .line 736
    if-eqz p1, :L5
  .line 737
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v11
    if-lt v5, v11, :L6
  :L5
    if-nez p1, :L8
  .line 739
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v5
    if-le v10, v5, :L8
  :L6
    move v5, v3
  :L7
  .line 741
    if-eqz v2, :L9
  .line 742
    if-eqz v1, :L12
    if-eqz v5, :L12
    move v1, v2
  .line 748
    goto :L2
  :L8
    move v5, v6
  .line 739
    goto :L7
  :L9
  .line 751
    if-eqz v1, :L10
    move v1, v3
  .line 754
    goto :L2
  :L10
  .line 755
    if-eqz v5, :L12
    move v1, v2
  .line 760
    goto :L2
  :L11
  .line 767
    return-object v4
  :L12
    move v1, v2
    move-object v0, v4
    goto :L2
.end method

.method private findFocusableViewInMyBounds(ZILandroid/view/View;)Landroid/view/View;
  .registers 7
  .prologue
  .line 673
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 674
    add-int v1, p2, v0
  .line 675
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    add-int/2addr v2, p2
    sub-int v0, v2, v0
  .line 677
    if-eqz p3, :L1
  .line 678
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result v2
    if-ge v2, v0, :L1
  .line 679
    invoke-virtual { p3 }, Landroid/view/View;->getBottom()I
    move-result v2
    if-le v2, v1, :L1
  :L0
  .line 683
    return-object p3
  :L1
    invoke-direct { p0, p1, v1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;
    move-result-object p3
    goto :L0
.end method

.method private getScrollRange()I
  .registers 5
  .prologue
    const/4 v0, 0
  .line 640
  .line 641
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 642
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 644
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 643
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 646
    return v0
.end method

.method private inChild(II)Z
  .registers 7
  .prologue
    const/4 v0, 0
  .line 377
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v1
    if-lez v1, :L0
  .line 378
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
  .line 379
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 380
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v3
    sub-int/2addr v3, v1
    if-lt p2, v3, :L0
  .line 381
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v3
    sub-int v1, v3, v1
    if-ge p2, v1, :L0
  .line 382
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v1
    if-lt p1, v1, :L0
  .line 383
    invoke-virtual { v2 }, Landroid/view/View;->getRight()I
    move-result v1
    if-ge p1, v1, :L0
    const/4 v0, 1
  :L0
  .line 385
    return v0
.end method

.method private initG23ScrollView()V
  .registers 3
  .prologue
  .line 191
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
  .line 192
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setFocusable(Z)V
  .line 193
    const/high16 v0, 0x40000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setDescendantFocusability(I)V
  .line 194
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setWillNotDraw(Z)V
  .line 195
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 196
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTouchSlop:I
  .line 197
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mMinimumVelocity:I
  .line 198
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mMaximumVelocity:I
  .line 199
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverscrollDistance()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mOverscrollDistance:I
  .line 200
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledOverflingDistance()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mOverflingDistance:I
  .line 201
    return-void
.end method

.method private isOffScreen(Landroid/view/View;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 943
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-nez v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method private isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
  .registers 6
  .prologue
    const/4 v1, 1
  .line 1325
    if-ne p1, p2, :L1
  :L0
  .line 1330
    return v1
  :L1
  .line 1329
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1330
    instance-of v2, v0, Landroid/view/ViewGroup;
    if-eqz v2, :L3
    check-cast v0, Landroid/view/View;
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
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
  .line 951
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 952
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 954
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v0, p2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    if-lt v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, p2
  .line 955
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, p3
    if-gt v0, v1, :L1
    const/4 v0, 1
  :L0
  .line 954
    return v0
  :L1
  .line 955
    const/4 v0, 0
    goto :L0
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 608
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const v1, 65280
    and-int/2addr v0, v1
    shr-int/lit8 v0, v0, 8
  .line 610
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
  .line 611
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
    if-ne v1, v2, :L1
  .line 615
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 616
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
  .line 617
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 619
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L1
  .line 622
    return-void
  :L2
  .line 615
    const/4 v0, 0
    goto :L0
.end method

.method private scrollAndFocus(III)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 851
  .line 853
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v0
  .line 854
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
  .line 855
    add-int v5, v4, v0
  .line 856
    const/16 v0, 33
    if-ne p1, v0, :L4
    move v0, v1
  :L0
  .line 858
    invoke-direct { p0, v0, p2, p3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;
    move-result-object v3
  .line 859
    if-nez v3, :L1
    move-object v3, p0
  :L1
  .line 863
    if-lt p2, v4, :L5
    if-gt p3, v5, :L5
    move v0, v2
  :L2
  .line 870
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v4
    if-eq v3, v4, :L3
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
    move-result v3
    if-eqz v3, :L3
  .line 871
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScrollViewMovedFocus:Z
  .line 872
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScrollViewMovedFocus:Z
  :L3
  .line 875
    return v0
  :L4
    move v0, v2
  .line 856
    goto :L0
  :L5
  .line 866
    if-eqz v0, :L7
    sub-int v0, p2, v4
  :L6
  .line 867
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->doScrollY(I)V
    move v0, v1
    goto :L2
  :L7
  .line 866
    sub-int v0, p3, v5
    goto :L6
.end method

.method private scrollToChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1124
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1127
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1129
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1131
    if-eqz v0, :L0
  .line 1132
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollBy(II)V
  :L0
  .line 1134
    return-void
.end method

.method private scrollToChildRect(Landroid/graphics/Rect;Z)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 1145
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v2
  .line 1146
    if-eqz v2, :L2
    const/4 v0, 1
  :L0
  .line 1147
    if-eqz v0, :L1
  .line 1148
    if-eqz p2, :L3
  .line 1149
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollBy(II)V
  :L1
  .line 1154
    return v0
  :L2
    move v0, v1
  .line 1146
    goto :L0
  :L3
  .line 1151
    invoke-virtual { p0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->smoothScrollBy(II)V
    goto :L1
.end method

.method public addView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 205
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 206
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 209
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 210
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 5
  .prologue
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 215
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 218
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V
  .line 219
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 6
  .prologue
  .line 232
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 233
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 236
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 237
    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 5
  .prologue
  .line 223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 224
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "ScrollView can host only one direct child"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 227
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 228
    return-void
.end method

.method public arrowScroll(I)Z
  .registers 9
  .prologue
    const/16 v6, 130
    const/4 v2, 0
  .line 887
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 888
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 890
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, v0, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
  .line 892
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getMaxScrollAmount()I
    move-result v1
  .line 894
    if-eqz v3, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v4
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v4
    if-eqz v4, :L4
  .line 895
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 896
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 897
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v1
  .line 898
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->doScrollY(I)V
  .line 899
    invoke-virtual { v3, p1 }, Landroid/view/View;->requestFocus(I)Z
  :L1
  .line 923
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/View;->isFocused()Z
    move-result v1
    if-eqz v1, :L2
  .line 924
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L2
  .line 930
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getDescendantFocusability()I
    move-result v0
  .line 931
    const/high16 v1, 0x20000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setDescendantFocusability(I)V
  .line 932
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->requestFocus()Z
  .line 933
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setDescendantFocusability(I)V
  :L2
  .line 935
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 904
    const/16 v3, 33
    if-ne p1, v3, :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v3
    if-ge v3, v1, :L6
  .line 905
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
  :L5
  .line 917
    if-nez v1, :L7
    move v0, v2
  .line 918
    goto :L3
  :L6
  .line 906
    if-ne p1, v6, :L5
  .line 907
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v3
    if-lez v3, :L5
  .line 908
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 910
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
  .line 912
    sub-int v5, v3, v4
    if-ge v5, v1, :L5
  .line 913
    sub-int v1, v3, v4
    goto :L5
  :L7
  .line 920
    if-ne p1, v6, :L9
  :L8
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->doScrollY(I)V
    goto :L1
  :L9
    neg-int v1, v1
    goto :L8
.end method

.method public computeScroll()V
  .registers 12
  .prologue
    const/4 v5, 0
  .line 1073
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L3
  .line 1090
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v3
  .line 1091
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
  .line 1092
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v0
  .line 1093
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v10
  .line 1095
    if-ne v3, v0, :L0
    if-eq v4, v10, :L2
  :L0
  .line 1096
    sub-int v1, v0, v3
    sub-int v2, v10, v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v6
    iget v8, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mOverflingDistance:I
    move-object v0, p0
    move v7, v5
    move v9, v5
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->overScrollBy(IIIIIIIIZ)Z
  .line 1098
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v3, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->onScrollChanged(IIII)V
  .line 1100
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v0
  .line 1101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getOverScrollMode()I
    move-result v1
  .line 1102
    if-eqz v1, :L1
    const/4 v2, 1
    if-ne v1, v2, :L2
    if-lez v0, :L2
  :L1
  .line 1104
    if-gez v10, :L4
    if-ltz v4, :L4
  .line 1105
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onAbsorb(I)V
  :L2
  .line 1111
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->awakenScrollBars()Z
  .line 1114
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->postInvalidate()V
  :L3
  .line 1116
    return-void
  :L4
  .line 1106
    if-le v10, v0, :L2
    if-gt v4, v0, :L2
  .line 1107
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onAbsorb(I)V
    goto :L2
.end method

.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
  .registers 9
  .prologue
    const/4 v2, 0
  .line 1166
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1220
    return v2
  :L1
  .line 1168
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v3
  .line 1169
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v0
  .line 1170
    add-int v1, v0, v3
  .line 1172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getVerticalFadingEdgeLength()I
    move-result v4
  .line 1175
    iget v5, p1, Landroid/graphics/Rect;->top:I
    if-lez v5, :L2
  .line 1176
    add-int/2addr v0, v4
  :L2
  .line 1180
    iget v5, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getHeight()I
    move-result v6
    if-ge v5, v6, :L3
  .line 1181
    sub-int/2addr v1, v4
  :L3
  .line 1186
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-le v4, v1, :L7
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-le v4, v0, :L7
  .line 1191
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L6
  .line 1193
    iget v3, p1, Landroid/graphics/Rect;->top:I
    sub-int v0, v3, v0
    add-int/2addr v0, v2
  :L4
  .line 1200
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
  .line 1201
    sub-int v1, v2, v1
  .line 1202
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L5
    move v2, v0
  .line 1220
    goto :L0
  :L6
  .line 1196
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    add-int/2addr v0, v2
    goto :L4
  :L7
  .line 1204
    iget v4, p1, Landroid/graphics/Rect;->top:I
    if-ge v4, v0, :L10
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    if-ge v4, v1, :L10
  .line 1209
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v4
    if-le v4, v3, :L9
  .line 1211
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    sub-int v0, v1, v0
    sub-int v0, v2, v0
  :L8
  .line 1218
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    neg-int v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L5
  :L9
  .line 1214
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
  .line 1039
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
  .line 1019
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
  .line 1020
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1021
    if-nez v0, :L1
    move v0, v1
  :L0
  .line 1034
    return v0
  :L1
  .line 1025
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 1026
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v2
  .line 1027
    sub-int v1, v0, v1
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 1028
    if-gez v2, :L2
  .line 1029
    sub-int/2addr v0, v2
    goto :L0
  :L2
  .line 1030
    if-le v2, v1, :L0
  .line 1031
    sub-int v1, v2, v1
    add-int/2addr v0, v1
    goto :L0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 3
  .prologue
  .line 323
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->executeKeyEvent(Landroid/view/KeyEvent;)Z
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
  .line 1403
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V
  .line 1404
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    if-eqz v0, :L3
  .line 1405
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v0
  .line 1406
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v1
    if-nez v1, :L1
  .line 1407
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1408
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getWidth()I
    move-result v2
  .line 1410
    neg-int v3, v2
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    const/4 v4, 0
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(II)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1411
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    mul-int/lit8 v2, v2, 2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v4
    invoke-virtual { v3, v2, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->setSize(II)V
  .line 1412
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->draw(Landroid/graphics/Canvas;)Z
    move-result v2
    if-eqz v2, :L0
  .line 1413
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
  :L0
  .line 1415
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L1
  .line 1417
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v1
    if-nez v1, :L3
  .line 1418
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1419
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getWidth()I
    move-result v2
  .line 1420
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v3
  .line 1422
    neg-int v4, v2
    div-int/lit8 v4, v4, 2
    int-to-float v4, v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v5
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v0, v3
    int-to-float v0, v0
    invoke-virtual { p1, v4, v0 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 1423
    const/high16 v0, 0x43340000
    int-to-float v4, v2
    const/4 v5, 0
    invoke-virtual { p1, v0, v4, v5 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 1424
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    mul-int/lit8 v2, v2, 2
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->setSize(II)V
  .line 1425
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->draw(Landroid/graphics/Canvas;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1426
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
  :L2
  .line 1428
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L3
  .line 1431
    return-void
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 6
  .prologue
    const/16 v0, 33
    const/4 v1, 0
    const/16 v2, 130
  .line 335
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v3 }, Landroid/graphics/Rect;->setEmpty()V
  .line 337
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->canScroll()Z
    move-result v3
    if-nez v3, :L4
  .line 338
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isFocused()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/4 v3, 4
    if-eq v0, v3, :L2
  .line 339
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 340
    if-ne v0, p0, :L0
    const/4 v0, 0
  :L0
  .line 341
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v3
    invoke-virtual { v3, p0, v0, v2 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v0
  .line 343
    if-eqz v0, :L3
    if-eq v0, p0, :L3
  .line 345
    invoke-virtual { v0, v2 }, Landroid/view/View;->requestFocus(I)Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 1
  :L1
    move v1, v0
  :L2
  .line 373
    return v1
  :L3
    move v0, v1
  .line 345
    goto :L1
  :L4
  .line 351
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v3
    if-nez v3, :L2
  .line 352
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v3
    sparse-switch v3, :L12
    goto :L2
  :L5
  .line 354
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v1
    if-nez v1, :L6
  .line 355
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L6
  .line 357
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L7
  .line 361
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isAltPressed()Z
    move-result v0
    if-nez v0, :L8
  .line 362
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->arrowScroll(I)Z
    move-result v1
    goto :L2
  :L8
  .line 364
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->fullScroll(I)Z
    move-result v1
    goto :L2
  :L9
  .line 368
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result v3
    if-eqz v3, :L11
  :L10
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->pageScroll(I)Z
    goto :L2
  :L11
    move v0, v2
    goto :L10
  .line 352
  :L12
  .sparse-switch
    19 -> :L5
    20 -> :L7
    62 -> :L9
  .end sparse-switch
.end method

.method public fling(I)V
  .registers 14
  .prologue
    const/4 v11, 1
    const/4 v3, 0
  .line 1341
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L4
  .line 1342
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v1
    sub-int v4, v0, v1
  .line 1343
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v5
  .line 1345
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v2
    sub-int/2addr v5, v4
  .line 1346
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v8
    div-int/lit8 v10, v4, 2
    move v4, p1
    move v5, v3
    move v6, v3
    move v7, v3
    move v9, v3
  .line 1345
    invoke-virtual/range { v0 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  .line 1348
    if-lez p1, :L5
    move v0, v11
  :L0
  .line 1350
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
  .line 1351
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getFinalY()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v2
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocusableViewInMyBounds(ZILandroid/view/View;)Landroid/view/View;
    move-result-object v1
  .line 1352
    if-nez v1, :L1
    move-object v1, p0
  :L1
  .line 1356
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v2
    if-eq v1, v2, :L3
  .line 1357
    if-eqz v0, :L6
    const/16 v0, 130
  :L2
    invoke-virtual { v1, v0 }, Landroid/view/View;->requestFocus(I)Z
    move-result v0
    if-eqz v0, :L3
  .line 1358
    iput-boolean v11, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScrollViewMovedFocus:Z
  .line 1359
    iput-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScrollViewMovedFocus:Z
  :L3
  .line 1362
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
  :L4
  .line 1364
    return-void
  :L5
    move v0, v3
  .line 1348
    goto :L0
  :L6
  .line 1357
    const/16 v0, 33
    goto :L2
.end method

.method public fullScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 819
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 820
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
  .line 822
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v3, Landroid/graphics/Rect;->top:I
  .line 823
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 825
    if-eqz v0, :L1
  .line 826
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
  .line 827
    if-lez v0, :L1
  .line 828
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 829
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    iput v0, v1, Landroid/graphics/Rect;->bottom:I
  .line 830
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  :L1
  .line 834
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 819
    goto :L0
.end method

.method protected getBottomFadingEdgeStrength()F
  .registers 5
  .prologue
  .line 167
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 168
    const/4 v0, 0
  :L0
  .line 178
    return v0
  :L1
  .line 171
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 173
    const/4 v2, 0
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v2, v3
    sub-int v1, v2, v1
  .line 174
    if-ge v1, v0, :L2
  .line 175
    int-to-float v1, v1
    int-to-float v0, v0
    div-float v0, v1, v0
    goto :L0
  :L2
  .line 178
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method public getMaxScrollAmount()I
  .registers 3
  .prologue
  .line 186
    const/high16 v0, 0x3f000000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getTopFadingEdgeStrength()F
  .registers 3
  .prologue
  .line 153
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 154
    const/4 v0, 0
  :L0
  .line 162
    return v0
  :L1
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
  .line 158
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    if-ge v1, v0, :L2
  .line 159
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    int-to-float v1, v1
    int-to-float v0, v0
    div-float v0, v1, v0
    goto :L0
  :L2
  .line 162
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method public isFillViewport()Z
  .registers 2
  .prologue
  .line 257
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mFillViewport:Z
    return v0
.end method

.method public isSmoothScrollingEnabled()Z
  .registers 2
  .prologue
  .line 278
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mSmoothScrollingEnabled:Z
    return v0
.end method

.method protected measureChild(Landroid/view/View;II)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 1044
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 1049
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingLeft()I
    move-result v1
  .line 1050
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 1049
    invoke-static { p2, v1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 1052
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 1054
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->measure(II)V
  .line 1055
    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
  .registers 9
  .prologue
  .line 1060
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 1063
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingLeft()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingRight()I
    move-result v2
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v2
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v1, v2
    add-int/2addr v1, p3
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 1062
    invoke-static { p2, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildMeasureSpec(III)I
    move-result v1
  .line 1065
    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v2
    const/4 v2, 0
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 1068
    invoke-virtual { p1, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 1069
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v4, -1
    const/4 v0, 1
    const/4 v3, 0
  .line 401
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
  .line 402
    const/4 v2, 2
    if-ne v1, v2, :L1
    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    if-eqz v2, :L1
  :L0
  .line 474
    return v0
  :L1
  .line 406
    and-int/lit16 v1, v1, 255
    packed-switch v1, :L9
  :L2
  .line 474
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    goto :L0
  :L3
  .line 417
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 418
    if-eq v1, v4, :L2
  .line 423
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v1
  .line 424
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
  .line 425
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
    sub-float v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    float-to-int v2, v2
  .line 426
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTouchSlop:I
    if-le v2, v3, :L2
  .line 427
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 428
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
    goto :L2
  :L4
  .line 434
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 435
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    float-to-int v2, v2
    float-to-int v4, v1
    invoke-direct { p0, v2, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->inChild(II)Z
    move-result v2
    if-nez v2, :L5
  .line 436
    iput-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    goto :L2
  :L5
  .line 444
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
  .line 445
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 452
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v1
    if-nez v1, :L6
    move v3, v0
  :L6
    iput-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    goto :L2
  :L7
  .line 459
    iput-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 460
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L2
  .line 462
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
    goto :L2
  :L8
  .line 466
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto :L2
  .line 406
  :L9
  .packed-switch 0
    :L4
    :L7
    :L3
    :L7
    :L2
    :L2
    :L8
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
  .line 1290
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 1291
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsLayoutDirty:Z
  .line 1293
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-direct { p0, v0, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1294
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1296
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
  .line 1299
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollTo(II)V
  .line 1300
    return-void
.end method

.method protected onMeasure(II)V
  .registers 8
  .prologue
  .line 291
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
  .line 293
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mFillViewport:Z
    if-nez v0, :L1
  :L0
  .line 318
    return-void
  :L1
  .line 297
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 298
    if-eqz v0, :L0
  .line 302
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 303
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 304
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getMeasuredHeight()I
    move-result v2
  .line 305
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    if-ge v0, v2, :L0
  .line 306
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 308
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingLeft()I
    move-result v3
  .line 309
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 308
    invoke-static { p1, v3, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildMeasureSpec(III)I
    move-result v0
  .line 310
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
  .line 311
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
  .line 312
    const/high16 v3, 0x40000000
  .line 313
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 315
    invoke-virtual { v1, v0, v2 }, Landroid/view/View;->measure(II)V
    goto :L0
.end method

.method protected onOverScrolled(IIZZ)V
  .registers 12
  .prologue
    const/4 v3, 0
  .line 628
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L1
  .line 629
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  .line 630
    if-eqz p4, :L0
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v2
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v6
    move v4, v3
    move v5, v3
    invoke-virtual/range { v0 .. v6 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
  :L0
  .line 636
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->awakenScrollBars()Z
  .line 637
    return-void
  :L1
  .line 634
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->scrollTo(II)V
    goto :L0
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 1250
    const/4 v1, 2
    if-ne p1, v1, :L3
  .line 1251
    const/16 p1, 130
  :L0
  .line 1256
    if-nez p2, :L4
  .line 1257
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, p0, v2, p1 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
  :L1
  .line 1261
    if-nez v1, :L5
  :L2
  .line 1269
    return v0
  :L3
  .line 1252
    const/4 v1, 1
    if-ne p1, v1, :L0
  .line 1253
    const/16 p1, 33
    goto :L0
  :L4
  .line 1258
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v1
    invoke-virtual { v1, p0, p2, p1 }, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;
    move-result-object v1
    goto :L1
  :L5
  .line 1265
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isOffScreen(Landroid/view/View;)Z
    move-result v2
    if-nez v2, :L2
  .line 1269
    invoke-virtual { v1, p1, p2 }, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result v0
    goto :L2
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .prologue
  .line 1304
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V
  .line 1306
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->findFocus()Landroid/view/View;
    move-result-object v0
  .line 1307
    if-eqz v0, :L0
    if-ne p0, v0, :L1
  :L0
  .line 1319
    return-void
  :L1
  .line 1313
    const/4 v1, 0
    invoke-direct { p0, v0, v1, p4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z
    move-result v1
    if-eqz v1, :L0
  .line 1314
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V
  .line 1315
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1316
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    move-result v0
  .line 1317
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->doScrollY(I)V
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v11, 0
    const/4 v10, -1
    const/4 v9, 1
    const/4 v1, 0
  .line 480
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEdgeFlags()I
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 604
    return v1
  :L1
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L2
  .line 487
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L2
  .line 489
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 491
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 493
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L22
  :L3
    move v1, v9
  .line 604
    goto :L0
  :L4
  .line 495
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-eqz v0, :L7
    move v0, v9
  :L5
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 496
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L0
  .line 504
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L6
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  :L6
  .line 509
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
  .line 510
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
    goto :L3
  :L7
    move v0, v1
  .line 495
    goto :L5
  :L8
  .line 514
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L3
  .line 516
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 517
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 518
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
    sub-float/2addr v2, v0
    float-to-int v2, v2
  .line 519
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastMotionY:F
  .line 521
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v10
  .line 522
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v11
  .line 523
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v6
  .line 524
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
    iget v8, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mOverscrollDistance:I
    move-object v0, p0
    move v3, v1
    move v5, v1
    move v7, v1
    invoke-virtual/range { v0 .. v9 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->overScrollBy(IIIIIIIIZ)Z
    move-result v0
    if-eqz v0, :L9
  .line 527
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L9
  .line 529
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    invoke-virtual { p0, v0, v1, v10, v11 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->onScrollChanged(IIII)V
  .line 531
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getOverScrollMode()I
    move-result v0
  .line 532
    if-eqz v0, :L10
    if-ne v0, v9, :L3
    if-lez v6, :L3
  :L10
  .line 534
    add-int v0, v11, v2
  .line 535
    if-gez v0, :L13
  .line 536
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onPull(F)V
  .line 537
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v0
    if-nez v0, :L11
  .line 538
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
  :L11
  .line 546
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
  .line 547
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v0
    if-eqz v0, :L12
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v0
    if-nez v0, :L3
  :L12
  .line 548
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
    goto/16 :L3
  :L13
  .line 540
    if-le v0, v6, :L11
  .line 541
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    int-to-float v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onPull(F)V
  .line 542
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->isFinished()Z
    move-result v0
    if-nez v0, :L11
  .line 543
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
    goto :L11
  :L14
  .line 554
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L3
  .line 555
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 556
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 557
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
    invoke-virtual { v0, v2 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v0
    float-to-int v0, v0
  .line 559
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v2
    if-lez v2, :L15
  .line 560
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mMinimumVelocity:I
    if-le v2, v3, :L17
  .line 561
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->fling(I)V
  :L15
  .line 570
    iput v10, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 571
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L16
  .line 574
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 575
    iput-object v11, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L16
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    if-eqz v0, :L3
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
  .line 579
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
    goto/16 :L3
  :L17
  .line 563
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v8
  .line 564
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L15
  .line 565
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
    goto :L15
  :L18
  .line 584
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L3
  .line 585
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollRange()I
    move-result v8
    move v5, v1
    move v6, v1
    move v7, v1
    invoke-virtual/range { v2 .. v8 }, Landroid/widget/OverScroller;->springBack(IIIIII)Z
    move-result v0
    if-eqz v0, :L19
  .line 586
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
  :L19
  .line 588
    iput v10, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mActivePointerId:I
  .line 589
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsBeingDragged:Z
  .line 590
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L20
  .line 591
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 592
    iput-object v11, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L20
  .line 594
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    if-eqz v0, :L3
  .line 595
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
  .line 596
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->onRelease()V
    goto/16 :L3
  :L21
  .line 601
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L3
  .line 493
  :L22
  .packed-switch 0
    :L4
    :L14
    :L8
    :L18
    :L3
    :L3
    :L21
  .end packed-switch
.end method

.method public pageScroll(I)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 783
    const/16 v0, 130
    if-ne p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 784
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
  .line 786
    if-eqz v0, :L3
  .line 787
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  .line 788
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
  .line 789
    if-lez v0, :L1
  .line 790
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 791
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v3
    if-le v1, v3, :L1
  .line 792
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    sub-int/2addr v0, v2
    iput v0, v1, Landroid/graphics/Rect;->top:I
  :L1
  .line 801
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 803
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollAndFocus(III)Z
    move-result v0
    return v0
  :L2
    move v0, v1
  .line 783
    goto :L0
  :L3
  .line 796
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v3
    sub-int/2addr v3, v2
    iput v3, v0, Landroid/graphics/Rect;->top:I
  .line 797
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    if-gez v0, :L1
  .line 798
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mTempRect:Landroid/graphics/Rect;
    iput v1, v0, Landroid/graphics/Rect;->top:I
    goto :L1
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 1225
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScrollViewMovedFocus:Z
    if-nez v0, :L0
  .line 1226
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsLayoutDirty:Z
    if-nez v0, :L1
  .line 1227
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollToChild(Landroid/view/View;)V
  :L0
  .line 1233
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 1234
    return-void
  :L1
  .line 1230
    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mChildToScrollTo:Landroid/view/View;
    goto :L0
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 7
  .prologue
  .line 1276
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getScrollX()I
    move-result v1
    sub-int/2addr v0, v1
  .line 1277
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getScrollY()I
    move-result v2
    sub-int/2addr v1, v2
  .line 1276
    invoke-virtual { p2, v0, v1 }, Landroid/graphics/Rect;->offset(II)V
  .line 1279
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollToChildRect(Landroid/graphics/Rect;Z)Z
    move-result v0
    return v0
.end method

.method public requestLayout()V
  .registers 2
  .prologue
  .line 1284
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mIsLayoutDirty:Z
  .line 1285
    invoke-super { p0 }, Landroid/widget/FrameLayout;->requestLayout()V
  .line 1286
    return-void
.end method

.method public scrollTo(II)V
  .registers 7
  .prologue
  .line 1374
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1375
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1376
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-direct { p0, p1, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->clamp(III)I
    move-result v1
  .line 1377
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    invoke-direct { p0, p2, v2, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->clamp(III)I
    move-result v0
  .line 1378
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v2
    if-ne v1, v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v2
    if-eq v0, v2, :L1
  :L0
  .line 1379
    invoke-super { p0, v1, v0 }, Landroid/widget/FrameLayout;->scrollTo(II)V
  :L1
  .line 1382
    return-void
.end method

.method public setFillViewport(Z)V
  .registers 3
  .prologue
  .line 268
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mFillViewport:Z
    if-eq p1, v0, :L0
  .line 269
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mFillViewport:Z
  .line 270
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->requestLayout()V
  :L0
  .line 272
    return-void
.end method

.method public setOverScrollMode(I)V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 1386
    const/4 v0, 2
    if-eq p1, v0, :L1
  .line 1387
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    if-nez v0, :L0
  .line 1388
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 1389
    const-string v1, "g23_overscroll_edge"
    const-string v2, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 1390
    const-string v2, "g23_overscroll_glow"
    const-string v3, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 1391
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-direct { v2, v1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
  .line 1392
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    invoke-direct { v2, v1, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
  :L0
  .line 1398
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->setOverScrollMode(I)V
  .line 1399
    return-void
  :L1
  .line 1395
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowTop:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
  .line 1396
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mG23EdgeGlowBottom:Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
    goto :L0
.end method

.method public setSmoothScrollingEnabled(Z)V
  .registers 2
  .prologue
  .line 286
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mSmoothScrollingEnabled:Z
  .line 287
    return-void
.end method

.method public final smoothScrollBy(II)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 980
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildCount()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1001
    return-void
  :L1
  .line 984
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastScroll:J
    sub-long/2addr v0, v2
  .line 985
    const-wide/16 v2, 250
    cmp-long v0, v0, v2
    if-lez v0, :L3
  .line 986
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
  .line 987
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 988
    sub-int v0, v1, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 989
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
  .line 990
    add-int v2, v1, p2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    sub-int/2addr v0, v1
  .line 992
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v3
    invoke-virtual { v2, v3, v1, v4, v0 }, Landroid/widget/OverScroller;->startScroll(IIII)V
  .line 993
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->invalidate()V
  :L2
  .line 1000
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mLastScroll:J
    goto :L0
  :L3
  .line 995
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 996
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
  :L4
  .line 998
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollBy(II)V
    goto :L2
.end method

.method public final smoothScrollTo(II)V
  .registers 5
  .prologue
  .line 1010
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollX()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->getScrollY()I
    move-result v1
    sub-int v1, p2, v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->smoothScrollBy(II)V
  .line 1011
    return-void
.end method
