.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
.super Landroid/widget/FrameLayout;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
.implements Landroid/animation/Animator$AnimatorListener;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;,
    Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;,
    Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;,
    Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;,
    Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;
  }
.end annotation

.field final static DEBUG:Z = false

.field final static TAG:Ljava/lang/String; = "RecentsPanelView44"

.field private mAnimateIconOfFirstTask:Z

.field private mCallUiHiddenBeforeNextReload:Z

.field private mFitThumbnailToXY:Z

.field private mHighEndGfx:Z

.field private mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;

.field private mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;

.field private mListAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;

.field private mPopup:Landroid/widget/PopupMenu;

.field private mRecentItemLayoutId:I

.field private mRecentTaskDescriptions:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;",
      ">;"
    }
  .end annotation
.end field

.field private mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;

.field private mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;

.field private mRecentsNoApps:Landroid/view/View;

.field private mRecentsScrim:Landroid/view/View;

.field private mShowing:Z

.field private mThumbnailWidth:I

.field private mWaitingForWindowAnimation:Z

.field private mWaitingToShow:Z

.field private mWindowAnimationStartTime:J

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 253
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 254
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 6
  .prologue
  .line 257
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateValuesFromResources()V
  .line 260
    const-string v0, "layout"
    const-string v1, "rk44_status_bar_recent_item"
    invoke-static { p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentItemLayoutId:I
  .line 261
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  .line 262
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Ljava/util/ArrayList;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)I
  .registers 2
  .prologue
  .line 49
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentItemLayoutId:I
    return v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->startApplicationDetailsActivity(Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$1102(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/widget/PopupMenu;)Landroid/widget/PopupMenu;
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mPopup:Landroid/widget/PopupMenu;
    return-object p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .registers 5
  .prologue
  .line 49
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .registers 5
  .prologue
  .line 49
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateIcon(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Z
  .registers 2
  .prologue
  .line 49
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mAnimateIconOfFirstTask:Z
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    return-object v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    return-object p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Z
  .registers 2
  .prologue
  .line 49
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingForWindowAnimation:Z
    return v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
  .registers 1
  .prologue
  .line 49
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->animateInIconOfFirstTask()V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
  .registers 2
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    return-object v0
.end method

.method private animateInIconOfFirstTask()V
  .registers 12
  .prologue
    const/4 v10, 0
    const/4 v1, 0
  .line 544
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  .line 545
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->isFirstScreenful()Z
    move-result v0
    if-nez v0, :L3
  .line 547
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWindowAnimationStartTime:J
    sub-long/2addr v2, v4
    long-to-int v0, v2
  .line 549
    rsub-int v0, v0, 150
    const/16 v2, 150
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 552
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 553
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v4, 0x3fc00000
    invoke-direct { v3, v4 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
  .line 554
    iget-object v4, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->initializeDrawListener(Landroid/view/View;)V
  .line 556
    const/4 v4, 3
    new-array v4, v4, [Landroid/view/View;
    iget-object v5, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    aput-object v5, v4, v1
    const/4 v5, 1
    iget-object v6, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    aput-object v6, v4, v5
    const/4 v5, 2
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->calloutLine:Landroid/view/View;
    aput-object v0, v4, v5
    array-length v5, v4
    move v0, v1
  :L0
    if-ge v0, v5, :L2
    aget-object v6, v4, v0
  .line 557
    if-eqz v6, :L1
  .line 558
    invoke-virtual { v6 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    invoke-virtual { v7, v10 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    invoke-virtual { v7, v10 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    const/high16 v8, 0x3f800000
  .line 559
    invoke-virtual { v7, v8 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    int-to-long v8, v2
    invoke-virtual { v7, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    const-wide/16 v8, 250
  .line 560
    invoke-virtual { v7, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
    invoke-virtual { v7, v3 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v7
  .line 561
    new-instance v8, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;
    invoke-direct { v8, v7, v6 }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;-><init>(Landroid/view/ViewPropertyAnimator;Landroid/view/View;)V
  :L1
  .line 556
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 564
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mItemToAnimateInWhenWindowAnimationIsFinished:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 565
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mAnimateIconOfFirstTask:Z
  :L3
  .line 567
    return-void
.end method

.method private createCustomAnimations(Landroid/animation/LayoutTransition;)V
  .registers 6
  .prologue
  .line 447
    const-wide/16 v0, 200
    invoke-virtual { p1, v0, v1 }, Landroid/animation/LayoutTransition;->setDuration(J)V
  .line 448
    const/4 v0, 1
    const-wide/16 v2, 0
    invoke-virtual { p1, v0, v2, v3 }, Landroid/animation/LayoutTransition;->setStartDelay(IJ)V
  .line 449
    const/4 v0, 3
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V
  .line 450
    return-void
.end method

.method private fadeHeight(Z)I
  .registers 5
  .prologue
  .line 773
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getBottom()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getTop()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
  .line 774
    if-eqz p1, :L0
  .line 775
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getTopPaddingOffset()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getBottomPaddingOffset()I
    move-result v2
    add-int/2addr v1, v2
    add-int/2addr v0, v1
  :L0
  .line 777
    return v0
.end method

.method private fadeTop(Z)I
  .registers 4
  .prologue
  .line 765
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getPaddingTop()I
    move-result v0
  .line 766
    if-eqz p1, :L0
  .line 767
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getTopPaddingOffset()I
    move-result v1
    add-int/2addr v0, v1
  :L0
  .line 769
    return v0
.end method

.method private pointInside(IILandroid/view/View;)Z
  .registers 8
  .prologue
  .line 269
    invoke-virtual { p3 }, Landroid/view/View;->getLeft()I
    move-result v0
  .line 270
    invoke-virtual { p3 }, Landroid/view/View;->getRight()I
    move-result v1
  .line 271
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result v2
  .line 272
    invoke-virtual { p3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 273
    if-lt p1, v0, :L1
    if-ge p1, v1, :L1
    if-lt p2, v2, :L1
    if-ge p2, v3, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private refreshRecentTasksList(Ljava/util/ArrayList;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 603
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-nez v0, :L1
    if-eqz p1, :L1
  .line 604
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onTasksLoaded(Ljava/util/ArrayList;Z)V
  :L0
  .line 608
    return-void
  :L1
  .line 606
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->loadTasksInBackground()V
    goto :L0
.end method

.method static sendCloseSystemWindows(Landroid/content/Context;Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 314
    return-void
.end method

.method private showIfReady()V
  .registers 2
  .prologue
  .line 307
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingToShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 308
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->showImpl(Z)V
  :L0
  .line 310
    return-void
.end method

.method private showImpl(Z)V
  .registers 7
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 317
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "recentapps"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->sendCloseSystemWindows(Landroid/content/Context;Ljava/lang/String;)V
  .line 319
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mShowing:Z
  .line 321
    if-eqz p1, :L5
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
  .line 324
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 325
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsNoApps:Landroid/view/View;
    const/high16 v4, 0x3f800000
    invoke-virtual { v3, v4 }, Landroid/view/View;->setAlpha(F)V
  .line 326
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsNoApps:Landroid/view/View;
    if-eqz v0, :L4
  :L1
    invoke-virtual { v3, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 328
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 329
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setFocusable(Z)V
  .line 330
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setFocusableInTouchMode(Z)V
  .line 331
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->requestFocus()Z
  :L2
  .line 340
    return-void
  :L3
    move v0, v2
  .line 324
    goto :L0
  :L4
  .line 326
    const/4 v2, 4
    goto :L1
  :L5
  .line 333
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingToShow:Z
  .line 335
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mCallUiHiddenBeforeNextReload:Z
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mPopup:Landroid/widget/PopupMenu;
    if-eqz v0, :L2
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mPopup:Landroid/widget/PopupMenu;
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->dismiss()V
    goto :L2
.end method

.method private startApplicationDetailsActivity(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 716
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    if-eqz v0, :L0
  .line 717
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;->appInfo(Ljava/lang/String;)V
  :L0
  .line 719
    return-void
.end method

.method private updateIcon(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .registers 10
  .prologue
  .line 453
    if-eqz p2, :L1
  .line 454
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 455
    if-eqz p3, :L1
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getVisibility()I
    move-result v0
    if-eqz v0, :L1
  .line 456
    if-eqz p4, :L0
  .line 457
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
  .line 458
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "anim"
    const-string v4, "rk44_recent_appear"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
  .line 457
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  :L0
  .line 460
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->iconView:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
  .line 463
    return-void
.end method

.method private updateThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .registers 10
  .prologue
  .line 466
    if-eqz p2, :L4
  .line 470
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v0, p2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 474
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
  .line 475
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    if-ne v0, v1, :L0
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
  .line 476
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    if-eq v0, v1, :L1
  :L0
  .line 477
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mFitThumbnailToXY:Z
    if-eqz v0, :L5
  .line 478
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L1
  .line 487
    if-eqz p3, :L3
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-eqz v0, :L3
  .line 488
    if-eqz p4, :L2
  .line 489
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
  .line 490
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "anim"
    const-string v4, "rk44_recent_appear"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
  .line 489
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V
  :L2
  .line 492
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L3
  .line 494
    iput-object p2, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
  :L4
  .line 496
    return-void
  :L5
  .line 480
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 481
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mThumbnailWidth:I
    int-to-float v1, v1
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
  .line 482
    invoke-virtual { v0, v1, v1 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 483
    iget-object v1, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 484
    iget-object v1, p1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
    goto :L1
.end method

.method private updateUiElements()V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L4
  .line 623
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    move v1, v0
  :L0
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/View;
    if-lez v1, :L5
    move v1, v2
  :L1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 628
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L6
  .line 629
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L2
  .line 631
    if-nez v0, :L7
  .line 633
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "string"
    const-string v3, "rk44_status_bar_no_recent_apps"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L3
  .line 638
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 639
    return-void
  :L4
    move v1, v2
  .line 623
    goto :L0
  :L5
  .line 625
    const/16 v1, 8
    goto :L1
  :L6
    move v0, v2
  .line 629
    goto :L2
  :L7
  .line 635
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 636
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "plurals"
    const-string v5, "rk44_status_bar_accessibility_recent_apps"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v4, v2
  .line 635
    invoke-virtual { v1, v3, v0, v4 }, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L3
.end method

.method public clearRecentTasksList()V
  .registers 2
  .prologue
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->cancelLoadingThumbnailsAndIcons(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
  .line 579
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onTaskLoadingCancelled()V
  :L0
  .line 581
    return-void
.end method

.method public dismiss()V
  .registers 2
  .prologue
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    if-eqz v0, :L0
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;->dismissAndGoHome()V
  :L0
  .line 355
    return-void
.end method

.method public dismissAndGoBack()V
  .registers 2
  .prologue
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    if-eqz v0, :L0
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;->dismissAndGoBack()V
  :L0
  .line 361
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 8
  .prologue
  .line 782
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 784
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getPaddingLeft()I
    move-result v0
  .line 785
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->isPaddingOffsetRequired()Z
    move-result v1
  .line 786
    if-eqz v1, :L0
  .line 787
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getLeftPaddingOffset()I
    move-result v2
    add-int/2addr v0, v2
  :L0
  .line 790
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getScrollX()I
    move-result v2
    add-int/2addr v2, v0
  .line 791
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getRight()I
    move-result v3
    add-int/2addr v3, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getLeft()I
    move-result v4
    sub-int/2addr v3, v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getPaddingRight()I
    move-result v4
    sub-int/2addr v3, v4
    sub-int/2addr v3, v0
  .line 792
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getScrollY()I
    move-result v0
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->fadeTop(Z)I
    move-result v4
    add-int/2addr v4, v0
  .line 793
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->fadeHeight(Z)I
    move-result v0
    add-int v5, v4, v0
  .line 795
    if-eqz v1, :L1
  .line 796
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getRightPaddingOffset()I
    move-result v0
    add-int/2addr v3, v0
  .line 797
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getBottomPaddingOffset()I
    move-result v0
    add-int/2addr v5, v0
  :L1
  .line 799
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    move-object v1, p1
    invoke-interface/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->drawFadedEdges(Landroid/graphics/Canvas;IIII)V
  .line 800
    return-void
.end method

.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 387
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 388
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 389
    if-ltz v0, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getWidth()I
    move-result v2
    if-ge v0, v2, :L1
    if-ltz v1, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getHeight()I
    move-result v0
    if-ge v1, v0, :L1
  .line 390
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L0
  .line 392
    return v0
  :L1
    const/4 v0, 1
    goto :L0
.end method

.method public handleLongPress(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
  .registers 9
  .prologue
  .line 731
    const/4 v0, 1
    invoke-virtual { p3, v0 }, Landroid/view/View;->setSelected(Z)V
  .line 732
    new-instance v0, Landroid/widget/PopupMenu;
  .line 733
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    if-nez p2, :L0
    move-object p2, p1
  :L0
    invoke-direct { v0, v1, p2 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 734
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mPopup:Landroid/widget/PopupMenu;
  .line 735
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "menu"
    const-string v4, "rk44_recent_popup_menu"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V
  .line 736
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 755
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;
    invoke-direct { v1, p0, p3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/widget/PopupMenu;->setOnDismissListener(Landroid/widget/PopupMenu$OnDismissListener;)V
  .line 761
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->show()V
  .line 762
    return-void
.end method

.method public handleOnClick(Landroid/view/View;)V
  .registers 10
  .prologue
    const/4 v2, 0
    const/4 v5, 1
    const/4 v4, 0
  .line 651
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 652
    iget-object v6, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 653
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
  .line 656
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v1, v1, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v1, :L7
  .line 657
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v1
  .line 658
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    iget-object v7, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v7 }, Landroid/widget/ImageView;->getWidth()I
    move-result v7
    if-ne v3, v7, :L6
  .line 659
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    iget-object v7, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v7 }, Landroid/widget/ImageView;->getHeight()I
    move-result v7
    if-ne v3, v7, :L6
    move v3, v4
  :L0
  .line 663
    if-eqz v3, :L1
  .line 664
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v1, v5 }, Landroid/widget/ImageView;->setDrawingCacheEnabled(Z)V
  .line 665
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v1
  :L1
  .line 667
    if-nez v1, :L5
    move-object v1, v2
  :L2
  .line 672
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(Z)V
  .line 673
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    if-eqz v2, :L3
  .line 674
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    invoke-interface { v2, v6, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;->launch(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;Landroid/os/Bundle;)V
  :L3
  .line 676
    if-eqz v3, :L4
  .line 677
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setDrawingCacheEnabled(Z)V
  :L4
  .line 679
    return-void
  :L5
  .line 670
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->thumbnailViewImage:Landroid/widget/ImageView;
  .line 669
    invoke-static { v2, v1, v4, v4 }, Landroid/app/ActivityOptions;->makeThumbnailScaleUpAnimation(Landroid/view/View;Landroid/graphics/Bitmap;II)Landroid/app/ActivityOptions;
    move-result-object v1
  .line 670
    invoke-virtual { v1 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v1
    goto :L2
  :L6
    move v3, v5
    goto :L0
  :L7
    move v3, v5
    move-object v1, v2
    goto :L0
.end method

.method public handleSwipe(Landroid/view/View;)V
  .registers 7
  .prologue
  .line 686
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 687
    if-nez v0, :L1
  .line 688
    const-string v0, "RecentsPanelView44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Not able to find activity description for swiped task; view="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " tag="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 689
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 688
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 713
    return-void
  :L1
  .line 693
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 694
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->remove(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  .line 699
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-nez v1, :L2
  .line 700
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->dismissAndGoBack()V
  :L2
  .line 705
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    if-eqz v1, :L3
  .line 706
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;->remove(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  :L3
  .line 710
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "rk44_accessibility_recents_item_dismissed"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getLabel()Ljava/lang/CharSequence;
    move-result-object v0
    aput-object v0, v3, v4
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 709
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 711
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->sendAccessibilityEvent(I)V
  .line 712
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setContentDescription(Ljava/lang/CharSequence;)V
    goto :L0
.end method

.method public isInContentArea(II)Z
  .registers 4
  .prologue
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/View;
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->pointInside(IILandroid/view/View;)Z
    move-result v0
    return v0
.end method

.method public isShowing()Z
  .registers 2
  .prologue
  .line 400
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mShowing:Z
    return v0
.end method

.method public numItemsInOneScreenful()I
  .registers 2
  .prologue
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->numItemsInOneScreenful()I
    move-result v0
    return v0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 364
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 367
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mShowing:Z
    if-eqz v0, :L1
  .line 368
    new-instance v1, Landroid/animation/LayoutTransition;
    invoke-direct { v1 }, Landroid/animation/LayoutTransition;-><init>()V
  .line 369
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .line 370
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->createCustomAnimations(Landroid/animation/LayoutTransition;)V
  :L0
  .line 374
    return-void
  :L1
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/ViewGroup;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
    goto :L0
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 377
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 380
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 415
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 417
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "recents_container"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->setOnScrollListener(Ljava/lang/Runnable;)V
  .line 424
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mListAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
  .line 425
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mListAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->setAdapter(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;)V
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->setCallback(Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;)V
  .line 428
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "recents_bg_protect"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsScrim:Landroid/view/View;
  .line 429
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "recents_no_apps"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsNoApps:Landroid/view/View;
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsScrim:Landroid/view/View;
    if-eqz v0, :L0
  .line 432
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHighEndGfx:Z
  .line 433
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHighEndGfx:Z
    if-nez v0, :L1
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsScrim:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 440
    return-void
  :L1
  .line 435
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsScrim:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v0, :L0
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsScrim:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;
    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/BitmapDrawable;->setTileModeY(Landroid/graphics/Shader$TileMode;)V
    goto :L0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 722
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mPopup:Landroid/widget/PopupMenu;
    if-eqz v0, :L1
  .line 723
    const/4 v0, 1
  :L0
  .line 725
    return v0
  :L1
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView",
      "<*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 682
    invoke-virtual { p0, p2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->handleOnClick(Landroid/view/View;)V
  .line 683
    return-void
.end method

.method public onTaskLoadingCancelled()V
  .registers 2
  .prologue
  .line 585
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 586
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
  .line 587
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mListAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->notifyDataSetInvalidated()V
  :L0
  .line 589
    return-void
.end method

.method onTaskThumbnailLoaded(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  .catchall { :L0 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 8
  .prologue
    const/4 v2, 0
  .line 514
    monitor-enter p1
  :L0
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    if-eqz v0, :L3
  .line 516
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/ViewGroup;
  .line 517
    instance-of v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    if-eqz v1, :L8
  .line 519
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v3, "recents_linear_layout"
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
  .line 518
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    move-object v1, v0
  :L1
  .line 522
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    if-ge v2, v0, :L3
  .line 523
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 524
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    instance-of v3, v3, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    if-eqz v3, :L2
  .line 525
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 526
    iget-boolean v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->loadedThumbnailAndIcon:Z
    if-nez v3, :L2
    iget-object v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
    if-ne v3, p1, :L2
  .line 531
    const/4 v3, 0
  .line 532
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    const/4 v5, 1
    invoke-direct { p0, v0, v4, v5, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateIcon(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .line 533
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    const/4 v5, 1
    invoke-direct { p0, v0, v4, v5, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  .line 534
    const/4 v3, 1
    iput-boolean v3, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->loadedThumbnailAndIcon:Z
  :L2
  .line 522
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L1
  :L3
  .line 539
    monitor-exit p1
  :L4
  .line 540
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->showIfReady()V
  .line 541
    return-void
  :L5
  .line 539
    move-exception v0
  :L6
    monitor-exit p1
  :L7
    throw v0
  :L8
    move-object v1, v0
    goto :L1
.end method

.method public onTasksLoaded(Ljava/util/ArrayList;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 611
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-nez v0, :L1
  .line 612
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
  :L0
  .line 617
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->refreshViews()V
  .line 619
    return-void
  :L1
  .line 614
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    goto :L0
.end method

.method public onUiHidden()V
  .registers 2
  .prologue
  .line 344
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mCallUiHiddenBeforeNextReload:Z
  .line 345
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mShowing:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTaskDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 346
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 347
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->clearRecentTasksList()V
  :L0
  .line 349
    return-void
.end method

.method public onWindowAnimationStart()V
  .registers 3
  .prologue
  .line 570
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingForWindowAnimation:Z
  .line 571
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWindowAnimationStartTime:J
  .line 572
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->animateInIconOfFirstTask()V
  .line 573
    return-void
.end method

.method public refreshRecentTasksList()V
  .registers 3
  .prologue
  .line 598
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->refreshRecentTasksList(Ljava/util/ArrayList;Z)V
  .line 599
    return-void
.end method

.method public refreshViews()V
  .registers 2
  .prologue
  .line 592
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mListAdapter:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$TaskDescriptionAdapter;->notifyDataSetInvalidated()V
  .line 593
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateUiElements()V
  .line 594
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->showIfReady()V
  .line 595
    return-void
.end method

.method replaceThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  .registers 8
  .prologue
    const/4 v3, 0
  .line 500
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    check-cast v0, Landroid/view/ViewGroup;
  .line 501
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "recents_linear_layout"
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
  .line 500
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    move v2, v3
  :L0
  .line 502
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v2, v1, :L2
  .line 503
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 504
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v4
    instance-of v4, v4, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
    if-eqz v4, :L1
  .line 505
    invoke-virtual { v1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 506
    iget-object v4, v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
    if-ne v4, p1, :L1
  .line 507
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->getThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    const/4 v5, 1
    invoke-direct { p0, v1, v4, v5, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->updateThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;Landroid/graphics/drawable/Drawable;ZZ)V
  :L1
  .line 502
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L0
  :L2
  .line 511
    return-void
.end method

.method public setHost(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;)V
  .registers 2
  .prologue
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mHost:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
  .line 66
    return-void
.end method

.method public setMinSwipeAlpha(F)V
  .registers 3
  .prologue
  .line 443
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->setMinSwipeAlpha(F)V
  .line 444
    return-void
.end method

.method public setRecentTasksLoader44(Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;)V
  .registers 2
  .prologue
  .line 404
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentTasksLoader:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  .line 405
    return-void
.end method

.method public show(Z)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 281
    const/4 v0, 0
    invoke-virtual { p0, p1, v0, v1, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(ZLjava/util/ArrayList;ZZ)V
  .line 282
    return-void
.end method

.method public show(ZLjava/util/ArrayList;ZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;",
      ">;ZZ)V"
    }
  .end annotation
  .registers 7
  .prologue
    const/4 v1, 0
  .line 286
    if-eqz p1, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mCallUiHiddenBeforeNextReload:Z
    if-eqz v0, :L2
  .line 287
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onUiHidden()V
  .line 288
    const/4 p2, 0
  .line 289
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mAnimateIconOfFirstTask:Z
  .line 290
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingForWindowAnimation:Z
  :L0
  .line 295
    if-eqz p1, :L3
  .line 296
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingToShow:Z
  .line 297
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->refreshRecentTasksList(Ljava/util/ArrayList;Z)V
  .line 298
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->showIfReady()V
  :L1
  .line 302
    return-void
  :L2
  .line 292
    iput-boolean p4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mAnimateIconOfFirstTask:Z
  .line 293
    iput-boolean p4, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mWaitingForWindowAnimation:Z
    goto :L0
  :L3
  .line 300
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->showImpl(Z)V
    goto :L1
.end method

.method public simulateClick(I)Z
  .registers 3
  .prologue
  .line 642
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mRecentsContainer:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;->findViewForTask(I)Landroid/view/View;
    move-result-object v0
  .line 643
    if-eqz v0, :L1
  .line 644
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->handleOnClick(Landroid/view/View;)V
  .line 645
    const/4 v0, 1
  :L0
  .line 647
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public updateValuesFromResources()V
  .registers 5
  .prologue
  .line 408
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 409
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "dimen"
    const-string v3, "rk44_status_bar_recents_thumbnail_width"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mThumbnailWidth:I
  .line 410
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "bool"
    const-string v3, "rk44_config_recents_thumbnail_image_fits_to_xy"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->mFitThumbnailToXY:Z
  .line 411
    return-void
.end method
