.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
.super Landroid/widget/HorizontalScrollView;
.implements Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
.implements Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
.source "RecentsHorizontalScrollView44.java"

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "RecentsPanelView44"

.field private mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;

.field private mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;

.field protected mLastScrollPosition:I

.field private mLinearLayout:Landroid/widget/LinearLayout;

.field private mNumItemsInOneScreenful:I

.field private mOnScrollListener:Ljava/lang/Runnable;

.field private mRecycledViews:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 42
    invoke-direct { p0, p1, p2, v4 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 43
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 44
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v1
    int-to-float v1, v1
  .line 45
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    const/4 v3, 1
    invoke-direct { v2, v3, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;-><init>(ILcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;FF)V
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
  .line 46
    invoke-static { p1, p2, p0, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->create(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/view/View;Z)Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
  .line 47
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mRecycledViews:Ljava/util/HashSet;
  .line 48
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
  .registers 2
  .prologue
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)I
  .registers 2
  .prologue
  .line 27
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->scrollPositionOfMostRecent()I
    move-result v0
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
  .registers 1
  .prologue
  .line 27
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->update()V
    return-void
.end method

.method private addToRecycledViews(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mRecycledViews:Ljava/util/HashSet;
    invoke-virtual { v0 }, Ljava/util/HashSet;->size()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mNumItemsInOneScreenful:I
    if-ge v0, v1, :L0
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mRecycledViews:Ljava/util/HashSet;
    invoke-virtual { v0, p1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L0
  .line 62
    return-void
.end method

.method private scrollPositionOfMostRecent()I
  .registers 3
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getWidth()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
.end method

.method private setOverScrollEffectPadding(II)V
  .registers 3
  .prologue
  .line 290
    return-void
.end method

.method private update()V
  .registers 12
  .prologue
    const/4 v3, 0
    const/4 v1, 0
  .line 76
    move v0, v1
  :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L1
  .line 77
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 78
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->addToRecycledViews(Landroid/view/View;)V
  .line 79
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-virtual { v4, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->recycleView(Landroid/view/View;)V
  .line 76
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 81
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getLayoutTransition()Landroid/animation/LayoutTransition;
    move-result-object v4
  .line 82
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mRecycledViews:Ljava/util/HashSet;
    invoke-virtual { v0 }, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;
    move-result-object v5
    move v2, v1
  :L2
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->getCount()I
    move-result v0
    if-ge v2, v0, :L5
  .line 88
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
  .line 89
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 90
    invoke-interface { v5 }, Ljava/util/Iterator;->remove()V
  .line 91
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L3
  .line 94
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v6, v2, v0, v7 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v6
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    if-eqz v0, :L4
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->addViewCallback(Landroid/view/View;)V
  :L4
  .line 100
    new-instance v7, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$1;
    invoke-direct { v7, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
  .line 107
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
    invoke-virtual { v6, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 113
    invoke-virtual { v6, v1 }, Landroid/view/View;->setSoundEffectsEnabled(Z)V
  .line 115
    new-instance v8, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;
    invoke-direct { v8, p0, v6 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;Landroid/view/View;)V
  .line 121
    invoke-virtual { v6 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 122
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
  .line 123
    new-instance v9, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$4;
    invoke-direct { v9, p0, v6, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;Landroid/view/View;Landroid/view/View;)V
  .line 130
    const/4 v10, 1
    invoke-virtual { v0, v10 }, Landroid/view/View;->setClickable(Z)V
  .line 131
    invoke-virtual { v0, v8 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 132
    invoke-virtual { v0, v9 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 137
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v8, "app_label"
    invoke-static { v0, v8 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v6, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 138
    const-string v8, " "
    invoke-virtual { v0, v8 }, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 139
    invoke-virtual { v0, v7 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 86
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L2
  :L5
  .line 142
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 146
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
  .line 156
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 157
    return-void
  :L6
    move-object v0, v3
    goto :L3
.end method

.method public canChildBeDismissed(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 177
    const/4 v0, 1
    return v0
.end method

.method public dismissChild(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->dismissChild(Landroid/view/View;F)V
  .line 182
    return-void
.end method

.method public drawFadedEdges(Landroid/graphics/Canvas;IIII)V
  .registers 19
  .prologue
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    if-eqz v0, :L0
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
  .line 226
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getScrollX()I
    move-result v6
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getScrollY()I
    move-result v7
    const/4 v8, 0
    const/4 v9, 0
  .line 228
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getLeftFadingEdgeStrength()F
    move-result v10
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getRightFadingEdgeStrength()F
    move-result v11
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getPaddingTop()I
    move-result v12
    move-object v1, p1
    move v2, p2
    move/from16 v3, p3
    move/from16 v4, p4
    move/from16 v5, p5
  .line 225
    invoke-virtual/range { v0 .. v12 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->drawCallback(Landroid/graphics/Canvas;IIIIIIFFFFI)V
  :L0
  .line 230
    return-void
.end method

.method public findViewForTask(I)Landroid/view/View;
  .registers 5
  .prologue
  .line 65
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L3
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 67
    invoke-virtual { v2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 68
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
    iget v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->persistentTaskId:I
    if-ne v0, p1, :L2
    move-object v0, v2
  :L1
  .line 72
    return-object v0
  :L2
  .line 65
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 72
    const/4 v0, 0
    goto :L1
.end method

.method public getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
  .registers 7
  .prologue
  .line 205
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getScrollX()I
    move-result v1
    int-to-float v1, v1
    add-float v2, v0, v1
  .line 206
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getScrollY()I
    move-result v1
    int-to-float v1, v1
    add-float v3, v0, v1
  .line 207
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 208
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 209
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v4
    int-to-float v4, v4
    cmpl-float v4, v2, v4
    if-ltz v4, :L2
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v4
    int-to-float v4, v4
    cmpg-float v4, v2, v4
    if-gez v4, :L2
  .line 210
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v4
    int-to-float v4, v4
    cmpl-float v4, v3, v4
    if-ltz v4, :L2
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v4
    int-to-float v4, v4
    cmpg-float v4, v3, v4
    if-gez v4, :L2
    move-object v0, v1
  :L1
  .line 214
    return-object v0
  :L2
  .line 207
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 214
    const/4 v0, 0
    goto :L1
.end method

.method public getChildContentView(Landroid/view/View;)Landroid/view/View;
  .registers 4
  .prologue
  .line 218
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "recent_item"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getHorizontalFadingEdgeLength()I
  .registers 2
  .prologue
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    if-eqz v0, :L1
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->getHorizontalFadingEdgeLength()I
    move-result v0
  :L0
  .line 258
    return v0
  :L1
    invoke-super { p0 }, Landroid/widget/HorizontalScrollView;->getHorizontalFadingEdgeLength()I
    move-result v0
    goto :L0
.end method

.method public getVerticalFadingEdgeLength()I
  .registers 2
  .prologue
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    if-eqz v0, :L1
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->getVerticalFadingEdgeLength()I
    move-result v0
  :L0
  .line 249
    return v0
  :L1
    invoke-super { p0 }, Landroid/widget/HorizontalScrollView;->getVerticalFadingEdgeLength()I
    move-result v0
    goto :L0
.end method

.method public numItemsInOneScreenful()I
  .registers 2
  .prologue
  .line 347
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mNumItemsInOneScreenful:I
    return v0
.end method

.method public onAttachedToWindow()V
  .registers 4
  .prologue
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    if-eqz v0, :L0
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mFadedEdgeDrawHelper:Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->isHardwareAccelerated()Z
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->onAttachedToWindowCallback(Landroid/widget/LinearLayout;Z)V
  :L0
  .line 277
    return-void
.end method

.method public onBeginDrag(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 198
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->requestDisallowInterceptTouchEvent(Z)V
  .line 199
    return-void
.end method

.method public onChildDismissed(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 185
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->addToRecycledViews(Landroid/view/View;)V
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;->handleSwipe(Landroid/view/View;)V
  .line 190
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
  .line 191
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 192
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 193
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 281
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 282
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 283
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->setDensityScale(F)V
  .line 284
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v0
    int-to-float v0, v0
  .line 285
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->setPagingTouchSlop(F)V
  .line 286
    return-void
.end method

.method public onDragCancelled(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 202
    return-void
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
  .line 264
    invoke-super { p0 }, Landroid/widget/HorizontalScrollView;->onFinishInflate()V
  .line 265
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->setScrollbarFadingEnabled(Z)V
  .line 266
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "recents_linear_layout"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
  .line 267
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 268
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "dimen"
    const-string v3, "rk44_status_bar_recents_thumbnail_left_margin"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v0
  .line 269
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->setOverScrollEffectPadding(II)V
  .line 270
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L0
  .line 167
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 166
    return v0
  :L2
  .line 167
    const/4 v0, 0
    goto :L1
.end method

.method protected onScrollChanged(IIII)V
  .registers 6
  .prologue
  .line 234
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/HorizontalScrollView;->onScrollChanged(IIII)V
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mOnScrollListener:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mOnScrollListener:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 238
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 6
  .prologue
  .line 294
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/HorizontalScrollView;->onSizeChanged(IIII)V
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;
    move-result-object v0
  .line 299
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/animation/LayoutTransition;->isRunning()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 317
    return-void
  :L1
  .line 304
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->scrollPositionOfMostRecent()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLastScrollPosition:I
  .line 307
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->post(Ljava/lang/Runnable;)Z
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L0
  .line 173
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 172
    return v0
  :L2
  .line 173
    const/4 v0, 0
    goto :L1
.end method

.method public removeViewInLayout(Landroid/view/View;)V
  .registers 2
  .prologue
  .line 161
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->dismissChild(Landroid/view/View;)V
  .line 162
    return-void
.end method

.method public setAdapter(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;)V
  .registers 7
  .prologue
    const/high16 v3, 0x80000000
  .line 320
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$7;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$7;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 331
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I
  .line 332
    invoke-static { v1, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
  .line 333
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I
  .line 334
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 335
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->createView(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
  .line 336
    invoke-virtual { v3, v1, v2 }, Landroid/view/View;->measure(II)V
  .line 337
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v0, v0
  .line 338
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mNumItemsInOneScreenful:I
  .line 339
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->addToRecycledViews(Landroid/view/View;)V
  .line 341
    const/4 v0, 0
  :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mNumItemsInOneScreenful:I
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L1
  .line 342
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->createView(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->addToRecycledViews(Landroid/view/View;)V
  .line 341
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 344
    return-void
.end method

.method public setCallback(Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;)V
  .registers 2
  .prologue
  .line 357
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
  .line 358
    return-void
.end method

.method public setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .registers 3
  .prologue
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 354
    return-void
.end method

.method public setMinSwipeAlpha(F)V
  .registers 3
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mSwipeHelper:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->setMinAlpha(F)V
  .line 52
    return-void
.end method

.method public setOnScrollListener(Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 241
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mOnScrollListener:Ljava/lang/Runnable;
  .line 242
    return-void
.end method
