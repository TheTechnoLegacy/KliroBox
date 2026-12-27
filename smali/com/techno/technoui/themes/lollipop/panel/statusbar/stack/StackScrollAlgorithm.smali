.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
.super Ljava/lang/Object;
.source "StackScrollAlgorithm.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;
  }
.end annotation

.field public final static DIMMED_SCALE:F = 0.95F

.field private final static LOG_TAG:Ljava/lang/String; = "StackScrollAlgorithm"

.field private final static MAX_ITEMS_IN_BOTTOM_STACK:I = 3

.field private final static MAX_ITEMS_IN_TOP_STACK:I = 3

.field private mBottomStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;

.field private mBottomStackPeekSize:I

.field private mBottomStackSlowDownLength:I

.field private mCollapseSecondCardPadding:I

.field private mCollapsedSize:I

.field private mExpandedOnStart:Z

.field private mFirstChildMaxHeight:I

.field private mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.field private mInnerHeight:I

.field private mIsExpanded:Z

.field private mIsExpansionChanging:Z

.field private mIsSmallScreen:Z

.field private mLayoutHeight:I

.field private mMaxNotificationHeight:I

.field private mPaddingBetweenElements:I

.field private mPaddingBetweenElementsDimmed:I

.field private mPaddingBetweenElementsNormal:I

.field private mRoundedRectCornerRadius:I

.field private mScaleDimmed:Z

.field private mTempAlgorithmState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;

.field private mTopPadding:I

.field private mTopStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;

.field private mTopStackPeekSize:I

.field private mTopStackSlowDownLength:I

.field private mTopStackTotalSize:I

.field private mZBasicHeight:I

.field private mZDistanceBetweenElements:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 77
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTempAlgorithmState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;
  .line 78
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->initConstants(Landroid/content/Context;)V
  .line 79
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updatePadding(Z)V
  .line 80
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    return-object v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;I)I
  .registers 2
  .prologue
  .line 36
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildMaxHeight:I
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/View;)I
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getMaxAllowedChildHeight(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/ViewGroup;)V
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateFirstChildHeightWhileExpanding(Landroid/view/ViewGroup;)V
    return-void
.end method

.method private clampPositionToBottomStackStart(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .registers 6
  .prologue
  .line 462
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mInnerHeight:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
    sub-int/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapseSecondCardPadding:I
    sub-int/2addr v1, v2
    sub-int/2addr v1, p2
    int-to-float v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 464
    return-void
.end method

.method private clampPositionToTopStackEnd(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .registers 5
  .prologue
  .line 475
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    sub-int/2addr v1, p2
    int-to-float v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 477
    return-void
.end method

.method private clampYTranslation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .registers 3
  .prologue
  .line 449
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToBottomStackStart(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .line 450
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToTopStackEnd(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .line 451
    return-void
.end method

.method private findFirstVisibleChild(Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 7
  .prologue
  .line 800
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
  .line 801
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 802
    invoke-virtual { p1, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 803
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
  :L1
  .line 807
    return-object v0
  :L2
  .line 801
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 807
    const/4 v0, 0
    goto :L1
.end method

.method private findNumberOfItemsInTopStackAndUpdateState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 14
  .prologue
    const/4 v3, 0
    const/high16 v10, 0x3f800000
  .line 602
  .line 603
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 606
    const/4 v0, 0
    move v1, v0
    move v2, v3
  :L0
    if-ge v1, v5, :L7
  .line 607
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 608
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v6
  .line 609
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getMaxAllowedChildHeight(Landroid/view/View;)I
    move-result v7
  .line 610
    int-to-float v4, v7
    add-float/2addr v4, v2
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v8, v8
    add-float/2addr v4, v8
  .line 613
    iget v8, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    int-to-float v8, v8
    cmpg-float v8, v2, v8
    if-gez v8, :L8
  .line 614
    if-nez v1, :L4
    iget v8, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    iget v9, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    if-gt v8, v9, :L4
  .line 617
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mInnerHeight:I
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
    sub-int/2addr v2, v8
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapseSecondCardPadding:I
    sub-int/2addr v2, v8
  .line 620
    iget-boolean v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpansionChanging:Z
    if-eqz v8, :L3
    iget-object v8, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-ne v0, v8, :L3
  .line 621
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildMaxHeight:I
    int-to-float v0, v0
  :L1
  .line 623
    int-to-float v2, v2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v2, v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    float-to-int v0, v0
    iput v0, v6, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  .line 625
    iput v10, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
  :L2
  .line 606
    add-int/lit8 v0, v1, 1
    move v1, v0
    move v2, v4
    goto :L0
  :L3
  .line 622
    int-to-float v0, v7
    goto :L1
  :L4
  .line 627
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    int-to-float v0, v0
    cmpg-float v0, v4, v0
    if-gez v0, :L5
  .line 629
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    add-float/2addr v0, v10
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
  .line 630
    if-nez v1, :L2
  .line 631
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    iput v0, v6, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    goto :L2
  :L5
  .line 637
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    int-to-float v0, v0
    sub-float/2addr v0, v2
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrolledPixelsTop:F
  .line 639
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrolledPixelsTop:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v2, v7
    int-to-float v2, v2
    div-float/2addr v0, v2
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
  .line 643
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
  .line 644
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
    add-float/2addr v0, v2
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
  .line 646
    if-nez v1, :L6
  .line 648
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v0, v0
    sub-float v0, v4, v0
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    int-to-float v2, v2
    sub-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v2, v2
    add-float/2addr v0, v2
  .line 651
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v2, v2
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 652
    iput v10, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
  .line 653
    float-to-int v0, v0
    iput v0, v6, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  :L6
  .line 655
    iput v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
  :L7
  .line 665
    return-void
  :L8
  .line 659
    add-int/lit8 v0, v1, -1
    iput v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
    goto :L7
.end method

.method private getMaxAllowedChildHeight(Landroid/view/View;)I
  .registers 3
  .prologue
  .line 480
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L1
  .line 481
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 482
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v0
  :L0
  .line 487
    return v0
  :L1
  .line 483
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v0, :L2
  .line 484
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 485
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    goto :L0
  :L2
  .line 487
    if-nez p1, :L3
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    goto :L0
  :L3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    goto :L0
.end method

.method private handleDraggedViews(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 9
  .prologue
  .line 292
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getDraggedViews()Ljava/util/ArrayList;
    move-result-object v2
  .line 293
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 294
    iget-object v1, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I
    move-result v1
  .line 295
    if-ltz v1, :L0
    iget-object v4, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    add-int/lit8 v4, v4, -1
    if-ge v1, v4, :L0
  .line 296
    iget-object v4, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    add-int/lit8 v1, v1, 1
    invoke-virtual { v4, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
  .line 297
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L1
  .line 300
    invoke-virtual { p2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v1
  .line 303
    const/high16 v4, 0x3f800000
    iput v4, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  :L1
  .line 307
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v1
  .line 309
    invoke-virtual { v0 }, Landroid/view/View;->getAlpha()F
    move-result v0
    iput v0, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
    goto :L0
  :L2
  .line 312
    return-void
.end method

.method private initConstants(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 105
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_padding_dimmed:I
  .line 106
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElementsDimmed:I
  .line 107
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_padding:I
  .line 108
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElementsNormal:I
  .line 109
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
  .line 110
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
  .line 111
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_max_height:I
  .line 112
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mMaxNotificationHeight:I
  .line 113
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->top_stack_peek_amount:I
  .line 114
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackPeekSize:I
  .line 115
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->bottom_stack_peek_amount:I
  .line 116
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
  .line 117
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->z_distance_between_notifications:I
  .line 118
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZDistanceBetweenElements:I
  .line 119
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZDistanceBetweenElements:I
    mul-int/lit8 v0, v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZBasicHeight:I
  .line 120
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->bottom_stack_slow_down_length:I
  .line 121
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackSlowDownLength:I
  .line 122
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->top_stack_slow_down_length:I
  .line 123
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackSlowDownLength:I
  .line 124
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_material_rounded_rect_radius:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mRoundedRectCornerRadius:I
  .line 126
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_collapse_second_card_padding:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapseSecondCardPadding:I
  .line 128
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    const/16 v1, 480
    if-lt v0, v1, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mScaleDimmed:Z
  .line 130
    return-void
  :L1
  .line 128
    const/4 v0, 0
    goto :L0
.end method

.method private isMaxSizeInitialized(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)Z
  .registers 3
  .prologue
  .line 792
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
    if-eqz v0, :L1
  .line 793
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
  .line 794
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isMaxExpandHeightInitialized()Z
    move-result v0
  :L0
  .line 796
    return v0
  :L1
    if-eqz p1, :L2
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getWidth()I
    move-result v0
    if-eqz v0, :L3
  :L2
    const/4 v0, 1
    goto :L0
  :L3
    const/4 v0, 0
    goto :L0
.end method

.method private updateChildClippingAndBackground(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;FFF)V
  .registers 8
  .prologue
    const/4 v2, 0
  .line 247
    cmpl-float v0, p2, p3
    if-lez v0, :L2
  .line 249
    sub-float v0, p2, p3
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v0
    double-to-int v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->topOverLap:I
  :L0
  .line 253
    cmpl-float v0, p2, p4
    if-lez v0, :L3
  .line 255
    sub-float v0, p2, p4
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v0
    double-to-int v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
  :L1
  .line 259
    return-void
  :L2
  .line 251
    iput v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->topOverLap:I
    goto :L0
  :L3
  .line 257
    iput v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    goto :L1
.end method

.method private updateClipping(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 16
  .prologue
  .line 191
    const/4 v7, 0
  .line 192
    const/4 v5, 0
  .line 193
    const/4 v4, 0
  .line 194
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v9
  .line 195
    const/4 v0, 0
    move v8, v0
  :L0
    if-ge v8, v9, :L8
  .line 196
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v8 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 197
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v10
  .line 198
    iget v1, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    int-to-float v2, v2
    const/high16 v3, 0x3f800000
    iget v6, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    sub-float/2addr v3, v6
    mul-float/2addr v2, v3
    const/high16 v3, 0x40000000
    div-float/2addr v2, v3
    add-float v11, v1, v2
  .line 199
    iget v1, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    int-to-float v1, v1
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    mul-float/2addr v2, v1
  .line 201
    add-float v6, v11, v2
  .line 204
    if-eqz v4, :L4
    move v1, v2
  :L1
  .line 223
    sub-float v3, v5, v11
    sub-float v3, v2, v3
    invoke-direct { p0, v10, v2, v1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateChildClippingAndBackground(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;FFF)V
  .line 226
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->isTransparent()Z
    move-result v1
    if-nez v1, :L9
  .line 229
    iget v1, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    int-to-float v1, v1
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    mul-float/2addr v1, v2
    add-float/2addr v1, v11
  .line 231
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationX()F
    move-result v0
    const/4 v2, 0
    cmpl-float v0, v0, v2
    if-eqz v0, :L7
    const/4 v0, 1
  :L2
    move v2, v6
  :L3
  .line 195
    add-int/lit8 v3, v8, 1
    move v8, v3
    move v4, v0
    move v5, v1
    move v7, v2
    goto :L0
  :L4
  .line 209
    sub-float v1, v6, v7
  .line 210
    const/4 v3, 0
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v3
  .line 211
    const/4 v1, 0
    cmpl-float v1, v3, v1
    if-eqz v1, :L10
  .line 216
    iget-boolean v1, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dimmed:Z
    if-eqz v1, :L6
  .line 217
    const/4 v1, 0
  :L5
  .line 219
    add-float/2addr v1, v3
    goto :L1
  :L6
  .line 218
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mRoundedRectCornerRadius:I
    int-to-float v1, v1
    iget v12, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    mul-float/2addr v1, v12
    goto :L5
  :L7
  .line 231
    const/4 v0, 0
    goto :L2
  :L8
  .line 234
    return-void
  :L9
    move v0, v4
    move v1, v5
    move v2, v7
    goto :L3
  :L10
    move v1, v3
    goto :L1
.end method

.method private updateDimmedActivatedHideSensitive(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 15
  .prologue
    const/4 v1, 0
  .line 266
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isDimmed()Z
    move-result v4
  .line 267
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isDark()Z
    move-result v5
  .line 268
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->isHideSensitive()Z
    move-result v6
  .line 269
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getActivatedChild()Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    move-result-object v7
  .line 270
    iget-object v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v8
    move v3, v1
  :L0
  .line 271
    if-ge v3, v8, :L7
  .line 272
    iget-object v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 273
    invoke-virtual { p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v9
  .line 274
    iput-boolean v4, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dimmed:Z
  .line 275
    iput-boolean v5, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dark:Z
  .line 276
    iput-boolean v6, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->hideSensitive:Z
  .line 277
    if-ne v7, v0, :L5
    const/4 v0, 1
  :L1
  .line 278
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mScaleDimmed:Z
    if-eqz v2, :L2
    if-eqz v4, :L2
    if-eqz v0, :L6
  :L2
  .line 279
    const/high16 v2, 0x3f800000
  :L3
  .line 280
    iput v2, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
  .line 281
    if-eqz v4, :L4
    if-eqz v0, :L4
  .line 282
    iget v0, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    const/high16 v2, 0x40000000
    iget v10, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZDistanceBetweenElements:I
    int-to-float v10, v10
    mul-float/2addr v2, v10
    add-float/2addr v0, v2
    iput v0, v9, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
  :L4
  .line 271
    add-int/lit8 v0, v3, 1
    move v3, v0
    goto :L0
  :L5
    move v0, v1
  .line 277
    goto :L1
  :L6
  .line 280
    const v2, 1064514355
    goto :L3
  :L7
  .line 285
    return-void
.end method

.method private updateFirstChildHeightWhileExpanding(Landroid/view/ViewGroup;)V
  .registers 3
  .prologue
  .line 750
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->findFirstVisibleChild(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 751
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    if-eqz v0, :L2
  .line 752
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mExpandedOnStart:Z
    if-eqz v0, :L1
  .line 756
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->getFinalActualHeight(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildMaxHeight:I
  :L0
  .line 764
    return-void
  :L1
  .line 759
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateFirstChildMaxSizeToMaxHeight()V
    goto :L0
  :L2
  .line 762
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildMaxHeight:I
    goto :L0
.end method

.method private updateFirstChildMaxSizeToMaxHeight()V
  .registers 3
  .prologue
  .line 768
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->isMaxSizeInitialized(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)Z
    move-result v0
    if-nez v0, :L1
  .line 771
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)V
  .line 772
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  :L0
  .line 789
    return-void
  :L1
  .line 787
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getMaxAllowedChildHeight(Landroid/view/View;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildMaxHeight:I
    goto :L0
.end method

.method private updateInnerHeight()V
  .registers 3
  .prologue
  .line 725
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mLayoutHeight:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopPadding:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mInnerHeight:I
  .line 726
    return-void
.end method

.method private updatePadding(Z)V
  .registers 8
  .prologue
    const/4 v5, 3
    const/high16 v4, 0x3f000000
  .line 83
    if-eqz p1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mScaleDimmed:Z
    if-eqz v0, :L1
  .line 84
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElementsDimmed:I
  :L0
  .line 85
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
  .line 86
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackSlowDownLength:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackPeekSize:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackTotalSize:I
  .line 88
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackPeekSize:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackTotalSize:I
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackPeekSize:I
    sub-int/2addr v2, v3
    invoke-direct { v0, v5, v1, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;-><init>(IIIF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
  .line 93
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
  .line 96
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getBottomStackSlowDownLength()I
    move-result v2
    invoke-direct { v0, v5, v1, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;-><init>(IIIF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
  .line 98
    return-void
  :L1
  .line 85
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElementsNormal:I
    goto :L0
.end method

.method private updatePositionsForState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 20
  .prologue
  .line 343
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mInnerHeight:I
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
    sub-int/2addr v2, v3
    int-to-float v11, v2
  .line 346
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackSlowDownLength:I
    int-to-float v2, v2
    sub-float v10, v11, v2
  .line 349
    const/4 v12, 0
  .line 352
    const/4 v2, 0
  .line 354
    move-object/from16 v0, p2
    iget-object v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v16
  .line 355
    move-object/from16 v0, p2
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    float-to-int v4, v3
  .line 356
    const/4 v5, 0
    move v3, v2
  :L0
    move/from16 v0, v16
    if-ge v5, v0, :L10
  .line 357
    move-object/from16 v0, p2
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v2, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 358
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v7
  .line 359
    const/4 v6, 0
    iput v6, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  .line 360
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->getMaxAllowedChildHeight(Landroid/view/View;)I
    move-result v6
  .line 361
    int-to-float v2, v6
    add-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v8, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v8, v8
    add-float v15, v2, v8
  .line 364
    move-object/from16 v0, p2
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    int-to-float v2, v2
    sub-float v2, v3, v2
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v3, v3
    add-float v8, v2, v3
  .line 366
    move-object/from16 v0, p2
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
    add-int/lit8 v2, v2, 1
    if-ne v5, v2, :L1
  .line 371
    invoke-static { v8, v10 }, Ljava/lang/Math;->min(FF)F
    move-result v12
  :L1
  .line 373
    iput v12, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 376
    int-to-float v2, v6
    add-float/2addr v2, v12
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v3, v3
    add-float/2addr v2, v3
  .line 379
    move-object/from16 v0, p2
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
    if-gt v5, v3, :L7
    move-object/from16 v2, p0
    move-object/from16 v3, p2
  .line 382
    invoke-direct/range { v2 .. v8 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateStateForTopStackChild(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;IIILcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;F)V
  .line 384
    move-object/from16 v0, p0
    invoke-direct { v0, v7, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToTopStackEnd(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .line 387
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    int-to-float v3, v6
    add-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v3, v3
    add-float/2addr v2, v3
    cmpl-float v2, v2, v10
    if-ltz v2, :L2
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpansionChanging:Z
    if-nez v2, :L2
    if-eqz v5, :L2
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsSmallScreen:Z
    if-eqz v2, :L2
  .line 390
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v2, v2
    sub-float v2, v10, v2
    iget v3, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    sub-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v3, v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    float-to-int v2, v2
  .line 392
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  .line 393
    iget v12, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    move-object/from16 v8, p0
    move-object/from16 v9, p2
    move-object v13, v7
    move v14, v6
    invoke-direct/range { v8 .. v14 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateStateForChildTransitioningInBottom(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  :L2
  .line 397
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    move-object/from16 v0, p0
    invoke-direct { v0, v7, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToBottomStackStart(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  :L3
  .line 421
    if-nez v5, :L5
  .line 422
    const/high16 v2, 0x3f800000
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  .line 423
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    move-object/from16 v0, p2
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    sub-int/2addr v2, v3
    const/4 v3, 0
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    int-to-float v2, v2
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 424
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    iget v3, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    int-to-float v3, v3
    add-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapseSecondCardPadding:I
    int-to-float v3, v3
    sub-float v3, v11, v3
    cmpl-float v2, v2, v3
    if-lez v2, :L4
  .line 426
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapseSecondCardPadding:I
    int-to-float v2, v2
    sub-float v2, v11, v2
    iget v3, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    sub-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v3, v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    float-to-int v2, v2
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  :L4
  .line 430
    const/4 v2, 1
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  :L5
  .line 432
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
    if-nez v2, :L6
  .line 433
    const-string v2, "StackScrollAlgorithm"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "Failed to assign location for child "
    invoke-virtual { v3, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
  :L6
  .line 435
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    int-to-float v3, v6
    add-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v3, v3
    add-float v12, v2, v3
  .line 438
    iget v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopPadding:I
    int-to-float v3, v3
    add-float/2addr v2, v3
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 356
    add-int/lit8 v5, v5, 1
    move v3, v15
    goto/16 :L0
  :L7
  .line 398
    cmpl-float v2, v2, v10
    if-ltz v2, :L9
  .line 401
    cmpl-float v2, v12, v10
    if-ltz v2, :L8
  .line 404
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    invoke-direct { v0, v1, v10, v7, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateStateForChildFullyInBottomStack(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;FLcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
    goto/16 :L3
  :L8
    move-object/from16 v8, p0
    move-object/from16 v9, p2
    move-object v13, v7
    move v14, v6
  .line 409
    invoke-direct/range { v8 .. v14 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateStateForChildTransitioningInBottom(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
    goto/16 :L3
  :L9
  .line 416
    const/16 v2, 8
    iput v2, v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  .line 417
    move-object/from16 v0, p0
    invoke-direct { v0, v7, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampYTranslation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
    goto/16 :L3
  :L10
  .line 440
    return-void
.end method

.method private updateSpeedBumpState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;I)V
  .registers 9
  .prologue
    const/4 v1, 0
  .line 178
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v2, v1
  :L0
  .line 179
    if-ge v2, v3, :L3
  .line 180
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 181
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v4
  .line 185
    const/4 v0, -1
    if-eq p3, v0, :L2
    if-lt v2, p3, :L2
    const/4 v0, 1
  :L1
    iput-boolean v0, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->belowSpeedBump:Z
  .line 179
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L2
    move v0, v1
  .line 185
    goto :L1
  :L3
  .line 187
    return-void
.end method

.method private updateStateForChildFullyInBottomStack(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;FLcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .registers 8
  .prologue
    const/high16 v2, 0x3f800000
  .line 521
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    add-float/2addr v0, v2
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
  .line 522
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    const/high16 v1, 0x40400000
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 524
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
  .line 525
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->getValue(F)F
    move-result v0
    add-float/2addr v0, p2
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
  .line 527
    const/16 v1, 16
    iput v1, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  :L0
  .line 539
    int-to-float v1, p4
    sub-float/2addr v0, v1
    iput v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 540
    invoke-direct { p0, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToTopStackEnd(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .line 541
    return-void
  :L1
  .line 530
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    const/high16 v1, 0x40a00000
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  .line 531
    const/4 v0, 0
    iput v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  :L2
  .line 536
    const/16 v0, 32
    iput v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  .line 537
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mInnerHeight:I
    int-to-float v0, v0
    goto :L0
  :L3
  .line 532
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    const/high16 v1, 0x40800000
    cmpl-float v0, v0, v1
    if-lez v0, :L2
  .line 534
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInBottom:F
    sub-float v0, v2, v0
    iput v0, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
    goto :L2
.end method

.method private updateStateForChildTransitioningInBottom(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .registers 10
  .prologue
  .line 495
    const/high16 v0, 0x3f800000
    sub-float v1, p2, p4
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v2, p6
    int-to-float v2, v2
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInBottom:F
  .line 500
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInBottom:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->getValue(F)F
    move-result v0
  .line 501
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    iget v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInBottom:F
    add-float/2addr v1, v2
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
  .line 503
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    if-le p6, v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsSmallScreen:Z
    if-eqz v1, :L0
  .line 504
    add-float v1, p2, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    sub-float/2addr v1, p4
    int-to-float v2, p6
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    int-to-float v2, v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    float-to-int p6, v1
  .line 506
    iput p6, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  :L0
  .line 508
    add-float/2addr v0, p2
    int-to-float v1, p6
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 512
    invoke-direct { p0, p5, p6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->clampPositionToTopStackEnd(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;I)V
  .line 513
    const/16 v0, 8
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  .line 514
    return-void
.end method

.method private updateStateForTopStackChild(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;IIILcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;F)V
  .registers 11
  .prologue
    const/high16 v3, 0x3f800000
  .line 550
    add-int/lit8 v0, p3, -1
    add-int/lit8 v1, p2, -3
    const/4 v2, 0
  .line 551
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    sub-int/2addr v0, v1
  .line 552
    if-ltz v0, :L5
  .line 555
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v0, p4
    int-to-float v0, v0
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrolledPixelsTop:F
    sub-float/2addr v0, v1
  .line 557
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
    if-ne p3, v1, :L2
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackTotalSize:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    cmpl-float v1, v0, v1
    if-lez v1, :L2
  .line 562
    iput p6, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  :L0
  .line 577
    const/4 v0, 4
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
  :L1
  .line 590
    return-void
  :L2
  .line 566
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
    if-ne p3, v1, :L4
  .line 567
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackTotalSize:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
    sub-float v0, v3, v0
  :L3
  .line 573
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackTotalSize:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopStackIndentationFunctor:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
  .line 574
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->getValue(F)F
    move-result v0
    sub-float v0, v1, v0
  .line 575
    int-to-float v1, p4
    sub-float/2addr v0, v1
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    goto :L0
  :L4
  .line 570
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    int-to-float v1, p3
    sub-float/2addr v0, v1
    goto :L3
  :L5
  .line 579
    const/4 v1, -1
    if-ne v0, v1, :L7
  .line 580
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
    sub-float v0, v3, v0
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  :L6
  .line 585
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    sub-int/2addr v0, p4
    int-to-float v0, v0
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 586
    const/4 v0, 2
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->location:I
    goto :L1
  :L7
  .line 583
    const/4 v0, 0
    iput v0, p5, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
    goto :L6
.end method

.method private updateVisibleChildren(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 9
  .prologue
  .line 319
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getHostView()Landroid/view/ViewGroup;
    move-result-object v2
  .line 320
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
  .line 321
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 322
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->ensureCapacity(I)V
  .line 323
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v3, :L2
  .line 324
    invoke-virtual { v2, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 325
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-eq v4, v5, :L1
  .line 326
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v4
  .line 327
    iget-object v5, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->size()I
    move-result v5
    iput v5, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 328
    iget-object v4, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v4, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L1
  .line 323
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 331
    return-void
.end method

.method private updateZValuesForState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .registers 10
  .prologue
    const/high16 v1, 0x40000000
  .line 676
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 677
    const/4 v0, 0
    move v2, v0
  :L0
    if-ge v2, v3, :L7
  .line 678
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 679
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v4
  .line 680
    int-to-float v0, v2
    iget v5, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    cmpg-float v0, v0, v5
    if-gez v0, :L5
  .line 681
    iget v0, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    int-to-float v5, v2
    sub-float v5, v0, v5
  .line 685
    const/high16 v6, 0x40400000
    if-nez v2, :L4
    const/high16 v0, 0x40200000
  :L1
    add-float/2addr v0, v6
  .line 686
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 687
    if-nez v2, :L2
    iget v5, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
    cmpg-float v5, v5, v1
    if-gez v5, :L2
  .line 692
    const/high16 v5, 0x3f800000
    sub-float/2addr v0, v5
  .line 693
    iget v5, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    if-le v5, v6, :L2
  .line 698
    const v5, 1036831949
    const v6, 1072902963
    mul-float/2addr v0, v6
    add-float/2addr v0, v5
  :L2
  .line 701
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZBasicHeight:I
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZDistanceBetweenElements:I
    int-to-float v6, v6
    mul-float/2addr v0, v6
    add-float/2addr v0, v5
    iput v0, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
  :L3
  .line 677
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L4
    move v0, v1
  .line 685
    goto :L1
  :L5
  .line 703
    int-to-float v0, v2
    add-int/lit8 v5, v3, -1
    int-to-float v5, v5
    iget v6, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    sub-float/2addr v5, v6
    cmpl-float v0, v0, v5
    if-lez v0, :L6
  .line 704
    int-to-float v0, v2
    add-int/lit8 v5, v3, -1
    int-to-float v5, v5
    iget v6, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
    sub-float/2addr v5, v6
    sub-float/2addr v0, v5
  .line 705
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZBasicHeight:I
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZDistanceBetweenElements:I
    int-to-float v6, v6
    mul-float/2addr v0, v6
    sub-float v0, v5, v0
  .line 707
    iput v0, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    goto :L3
  :L6
  .line 709
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mZBasicHeight:I
    int-to-float v0, v0
    iput v0, v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    goto :L3
  :L7
  .line 712
    return-void
.end method

.method public getBottomStackSlowDownLength()I
  .registers 3
  .prologue
  .line 101
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackSlowDownLength:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mPaddingBetweenElements:I
    add-int/2addr v0, v1
    return v0
.end method

.method public getStackScrollState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v1, 0
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTempAlgorithmState:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;
  .line 142
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->resetViewStates()V
  .line 144
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInTopStack:F
  .line 145
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInTop:F
  .line 146
    iput v3, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->lastTopStackIndex:I
  .line 147
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrolledPixelsTop:F
  .line 148
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->itemsInBottomStack:F
  .line 149
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->partialInBottom:F
  .line 150
    invoke-virtual { p1, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getOverScrollAmount(Z)F
    move-result v1
  .line 152
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getScrollY()I
    move-result v2
  .line 156
    invoke-static { v3, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 157
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    add-int/2addr v2, v3
    int-to-float v2, v2
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->scrollY:I
  .line 159
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateVisibleChildren(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 162
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->findNumberOfItemsInTopStackAndUpdateState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 165
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updatePositionsForState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 168
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateZValuesForState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 170
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->handleDraggedViews(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 171
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateDimmedActivatedHideSensitive(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 172
    invoke-direct { p0, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateClipping(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;)V
  .line 173
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->getSpeedBumpIndex()I
    move-result v1
    invoke-direct { p0, p2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateSpeedBumpState(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;I)V
  .line 174
    return-void
.end method

.method public notifyChildrenChanged(Landroid/view/ViewGroup;)V
  .registers 3
  .prologue
  .line 820
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpansionChanging:Z
    if-eqz v0, :L0
  .line 821
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/ViewGroup;)V
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 828
    return-void
.end method

.method public onExpansionStarted(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
  .registers 3
  .prologue
  .line 743
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpansionChanging:Z
  .line 744
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpanded:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mExpandedOnStart:Z
  .line 745
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getHostView()Landroid/view/ViewGroup;
    move-result-object v0
  .line 746
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateFirstChildHeightWhileExpanding(Landroid/view/ViewGroup;)V
  .line 747
    return-void
.end method

.method public onExpansionStopped()V
  .registers 2
  .prologue
  .line 811
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpansionChanging:Z
  .line 812
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 813
    return-void
.end method

.method public onReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 3
  .prologue
  .line 835
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mFirstChildWhileExpanding:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 836
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateFirstChildMaxSizeToMaxHeight()V
  :L0
  .line 838
    return-void
.end method

.method public setDimmed(Z)V
  .registers 2
  .prologue
  .line 831
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updatePadding(Z)V
  .line 832
    return-void
.end method

.method public setIsExpanded(Z)V
  .registers 2
  .prologue
  .line 816
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsExpanded:Z
  .line 817
    return-void
.end method

.method public setLayoutHeight(I)V
  .registers 2
  .prologue
  .line 715
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mLayoutHeight:I
  .line 716
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateInnerHeight()V
  .line 717
    return-void
.end method

.method public setTopPadding(I)V
  .registers 2
  .prologue
  .line 720
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mTopPadding:I
  .line 721
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateInnerHeight()V
  .line 722
    return-void
.end method

.method public shouldScaleDimmed()Z
  .registers 2
  .prologue
  .line 133
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mScaleDimmed:Z
    return v0
.end method

.method public updateIsSmallScreen(I)V
  .registers 4
  .prologue
  .line 736
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mCollapsedSize:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackSlowDownLength:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mBottomStackPeekSize:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mMaxNotificationHeight:I
    add-int/2addr v0, v1
    if-ge p1, v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->mIsSmallScreen:Z
  .line 740
    return-void
  :L1
  .line 736
    const/4 v0, 0
    goto :L0
.end method
