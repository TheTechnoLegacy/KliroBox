.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
.source "ExpandableNotificationRow.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;
  }
.end annotation

.field private mClearable:Z

.field private mExpandable:Z

.field private mExpansionDisabled:Z

.field private mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;

.field private mHasUserChangedExpansion:Z

.field private mIsHeadsUp:Z

.field private mIsSystemExpanded:Z

.field private mLogger:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;

.field private mLoggingKey:Ljava/lang/String;

.field private mMaxExpandHeight:I

.field private mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;

.field private mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;

.field private mRowMaxHeight:I

.field private mRowMinHeight:I

.field private mSensitive:Z

.field private mShowingPublic:Z

.field private mShowingPublicForIntrinsicHeight:Z

.field private mShowingPublicInitialized:Z

.field private mStatusBarNotification:Landroid/service/notification/StatusBarNotification;

.field private mUserExpanded:Z

.field private mUserLocked:Z

.field private mVetoButton:Landroid/view/View;

.field private mWasReset:Z

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 137
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 138
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
  .registers 2
  .prologue
  .line 32
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    return-object v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
  .registers 2
  .prologue
  .line 32
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    return-object p1
.end method

.method private animateShowingPublic(JJ)V
  .registers 10
  .prologue
    const/4 v2, 0
    const/4 v3, 0
  .line 403
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  :L0
  .line 404
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-eqz v1, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  :L1
  .line 405
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 406
    invoke-virtual { v1, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 407
    invoke-virtual { v1, v3 }, Landroid/view/View;->setAlpha(F)V
  .line 408
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 409
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 410
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
  .line 411
    invoke-virtual { v2, v3 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
  .line 412
    invoke-virtual { v2, p1, p2 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
  .line 413
    invoke-virtual { v2, p3, p4 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v2
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;Landroid/view/View;)V
  .line 414
    invoke-virtual { v2, v3 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 420
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
  .line 421
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 422
    invoke-virtual { v0, p1, p2 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 423
    invoke-virtual { v0, p3, p4 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 424
    return-void
  :L2
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    goto :L0
  :L3
  .line 404
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    goto :L1
.end method

.method private getShowingLayout()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  .registers 2
  .prologue
  .line 484
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  :L0
    return-object v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    goto :L0
.end method

.method private isExpanded()Z
  .registers 2
  .prologue
  .line 345
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpansionDisabled:Z
    if-nez v0, :L3
  .line 346
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->hasUserChangedExpansion()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isSystemExpanded()Z
    move-result v0
    if-nez v0, :L1
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isUserExpanded()Z
    move-result v0
    if-eqz v0, :L3
  :L1
    const/4 v0, 1
  :L2
  .line 345
    return v0
  :L3
  .line 346
    const/4 v0, 0
    goto :L2
.end method

.method private logExpansionEvent(ZZ)V
  .registers 6
  .prologue
  .line 494
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 495
    if-eq p2, v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mLogger:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;
    if-eqz v1, :L0
  .line 496
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mLogger:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mLoggingKey:Ljava/lang/String;
    invoke-interface { v1, v2, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;->logNotificationExpansion(Ljava/lang/String;ZZ)V
  :L0
  .line 498
    return-void
.end method

.method private setIconAnimationRunning(ZLcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)V
  .registers 5
  .prologue
  .line 80
    if-eqz p2, :L0
  .line 81
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getContractedChild()Landroid/view/View;
    move-result-object v0
  .line 82
    invoke-virtual { p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getExpandedChild()Landroid/view/View;
    move-result-object v1
  .line 83
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconAnimationRunningForChild(ZLandroid/view/View;)V
  .line 84
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconAnimationRunningForChild(ZLandroid/view/View;)V
  :L0
  .line 86
    return-void
.end method

.method private setIconAnimationRunningForChild(ZLandroid/view/View;)V
  .registers 7
  .prologue
  .line 89
    if-eqz p2, :L0
  .line 90
    const v0, 16908294
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 91
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconRunning(Landroid/widget/ImageView;Z)V
  .line 93
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "right_icon"
    const-string v2, "id"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 92
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 94
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconRunning(Landroid/widget/ImageView;Z)V
  :L0
  .line 96
    return-void
.end method

.method private setIconRunning(Landroid/widget/ImageView;Z)V
  .registers 5
  .prologue
  .line 99
    if-eqz p1, :L0
  .line 100
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 101
    instance-of v1, v0, Landroid/graphics/drawable/AnimationDrawable;
    if-eqz v1, :L2
  .line 102
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;
  .line 103
    if-eqz p2, :L1
  .line 104
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  :L0
  .line 117
    return-void
  :L1
  .line 106
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->stop()V
    goto :L0
  :L2
  .line 108
    instance-of v1, v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
    if-eqz v1, :L0
  .line 109
    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
  .line 110
    if-eqz p2, :L3
  .line 111
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V
    goto :L0
  :L3
  .line 113
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->stop()V
    goto :L0
.end method

.method private updateMaxExpandHeight()V
  .registers 3
  .prologue
  .line 361
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v0
  .line 362
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getMaxHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
  .line 363
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getIntrinsicHeight()I
    move-result v1
    if-eq v0, v1, :L0
  .line 364
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->notifyHeightChanged()V
  :L0
  .line 366
    return-void
.end method

.method private updateVetoButton()V
  .registers 3
  .prologue
  .line 428
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mVetoButton:Landroid/view/View;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isClearable()Z
    move-result v0
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 429
    return-void
  :L1
  .line 428
    const/16 v0, 8
    goto :L0
.end method

.method public applyExpansionToLayout()V
  .registers 2
  .prologue
  .line 314
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 315
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpandable:Z
    if-eqz v0, :L1
  .line 316
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setActualHeight(I)V
  :L0
  .line 320
    return-void
  :L1
  .line 318
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setActualHeight(I)V
    goto :L0
.end method

.method protected filterMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 175
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsHeadsUp:Z
    if-nez v0, :L0
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->filterMotionEvent(Landroid/view/MotionEvent;)Z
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

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 324
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isUserLocked()Z
    move-result v0
    if-eqz v0, :L1
  .line 325
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getActualHeight()I
    move-result v0
  :L0
  .line 333
    return v0
  :L1
  .line 327
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 328
    if-nez v0, :L2
  .line 330
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
    goto :L0
  :L2
  .line 333
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicForIntrinsicHeight:Z
    if-eqz v0, :L3
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
    goto :L0
  :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getMaxExpandHeight()I
    move-result v0
    goto :L0
.end method

.method public getMaxExpandHeight()I
  .registers 2
  .prologue
  .line 432
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicForIntrinsicHeight:Z
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
    goto :L0
.end method

.method public getMaxHeight()I
  .registers 2
  .prologue
  .line 454
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getShowingLayout()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    move-result-object v0
  .line 455
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getMaxHeight()I
    move-result v0
    return v0
.end method

.method public getMinHeight()I
  .registers 2
  .prologue
  .line 460
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getShowingLayout()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    move-result-object v0
  .line 461
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getMinHeight()I
    move-result v0
    return v0
.end method

.method public getStatusBarNotification()Landroid/service/notification/StatusBarNotification;
  .registers 2
  .prologue
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mStatusBarNotification:Landroid/service/notification/StatusBarNotification;
    return-object v0
.end method

.method public hasUserChangedExpansion()Z
  .registers 2
  .prologue
  .line 235
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mHasUserChangedExpansion:Z
    return v0
.end method

.method public isClearable()Z
  .registers 2
  .prologue
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mStatusBarNotification:Landroid/service/notification/StatusBarNotification;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mStatusBarNotification:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isContentExpandable()Z
  .registers 2
  .prologue
  .line 437
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getShowingLayout()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    move-result-object v0
  .line 438
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->isContentExpandable()Z
    move-result v0
    return v0
.end method

.method public isExpandable()Z
  .registers 2
  .prologue
  .line 224
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpandable:Z
    return v0
.end method

.method public isMaxExpandHeightInitialized()Z
  .registers 2
  .prologue
  .line 480
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isSystemExpanded()Z
  .registers 2
  .prologue
  .line 272
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsSystemExpanded:Z
    return v0
.end method

.method public isUserExpanded()Z
  .registers 2
  .prologue
  .line 239
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserExpanded:Z
    return v0
.end method

.method public isUserLocked()Z
  .registers 2
  .prologue
  .line 261
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserLocked:Z
    return v0
.end method

.method public notifyContentUpdated()V
  .registers 2
  .prologue
  .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->notifyContentUpdated()V
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->notifyContentUpdated()V
  .line 477
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 180
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->onFinishInflate()V
  .line 181
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->expandedPublic:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  .line 182
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->expanded:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
  .line 183
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->notification_guts_stub:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewStub;
  .line 184
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewStub;->setOnInflateListener(Landroid/view/ViewStub$OnInflateListener;)V
  .line 192
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->veto:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mVetoButton:Landroid/view/View;
  .line 193
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 351
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->onLayout(ZIIII)V
  .line 352
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
    if-nez v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mWasReset:Z
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 353
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->updateMaxExpandHeight()V
  .line 354
    if-eqz v0, :L1
  .line 355
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->applyExpansionToLayout()V
  :L1
  .line 357
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mWasReset:Z
  .line 358
    return-void
  :L2
    move v0, v1
  .line 352
    goto :L0
.end method

.method public onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
  .registers 4
  .prologue
  .line 197
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->onRequestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    move-result v0
    if-eqz v0, :L1
  .line 200
    invoke-static { }, Landroid/view/accessibility/AccessibilityEvent;->obtain()Landroid/view/accessibility/AccessibilityEvent;
    move-result-object v0
  .line 201
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 202
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
  .line 203
    invoke-virtual { p2, v0 }, Landroid/view/accessibility/AccessibilityEvent;->appendRecord(Landroid/view/accessibility/AccessibilityRecord;)V
  .line 204
    const/4 v0, 1
  :L0
  .line 206
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public reset()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 145
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->reset()V
  .line 146
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
  .line 147
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 148
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMaxHeight:I
  .line 149
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpandable:Z
  .line 150
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mHasUserChangedExpansion:Z
  .line 151
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserLocked:Z
  .line 152
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
  .line 153
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mSensitive:Z
  .line 154
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicInitialized:Z
  .line 155
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsSystemExpanded:Z
  .line 156
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpansionDisabled:Z
  .line 157
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsHeadsUp:Z
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->reset(Z)V
  .line 158
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsHeadsUp:Z
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->reset(Z)V
  .line 159
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->resetHeight()V
  .line 160
    invoke-direct { p0, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->logExpansionEvent(ZZ)V
  .line 161
    return-void
.end method

.method public resetHeight()V
  .registers 2
  .prologue
  .line 164
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsHeadsUp:Z
    if-eqz v0, :L0
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->resetActualHeight()V
  :L0
  .line 167
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mMaxExpandHeight:I
  .line 168
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mWasReset:Z
  .line 169
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->onHeightReset()V
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->requestLayout()V
  .line 171
    return-void
.end method

.method public resetUserExpansion()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 256
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mHasUserChangedExpansion:Z
  .line 257
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserExpanded:Z
  .line 258
    return-void
.end method

.method public setActualHeight(IZ)V
  .registers 4
  .prologue
  .line 443
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setActualHeight(I)V
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setActualHeight(I)V
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    if-eqz v0, :L0
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;->setActualHeight(I)V
  :L0
  .line 448
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->invalidate()V
  .line 449
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setActualHeight(IZ)V
  .line 450
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 3
  .prologue
  .line 466
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setClipTopAmount(I)V
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setClipTopAmount(I)V
  .line 468
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setClipTopAmount(I)V
  .line 469
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    if-eqz v0, :L0
  .line 470
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mGuts:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationGuts;->setClipTopAmount(I)V
  :L0
  .line 472
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 6
  .prologue
  .line 211
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setDark(ZZJ)V
  .line 212
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->getShowingLayout()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    move-result-object v0
  .line 213
    if-eqz v0, :L0
  .line 214
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setDark(ZZJ)V
  :L0
  .line 216
    return-void
.end method

.method public setExpandable(Z)V
  .registers 2
  .prologue
  .line 228
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpandable:Z
  .line 229
    return-void
.end method

.method public setExpansionDisabled(Z)V
  .registers 4
  .prologue
  .line 293
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpansionDisabled:Z
    if-eq p1, v0, :L0
  .line 294
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 295
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpansionDisabled:Z
  .line 296
    const/4 v1, 0
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->logExpansionEvent(ZZ)V
  .line 297
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v1
    if-eq v0, v1, :L0
  .line 298
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->notifyHeightChanged()V
  :L0
  .line 301
    return-void
.end method

.method public setExpansionLogger(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 488
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mLogger:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow$ExpansionLogger;
  .line 489
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mLoggingKey:Ljava/lang/String;
  .line 490
    return-void
.end method

.method public setHeadsUp(Z)V
  .registers 2
  .prologue
  .line 129
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsHeadsUp:Z
  .line 130
    return-void
.end method

.method public setHeightRange(II)V
  .registers 3
  .prologue
  .line 219
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMinHeight:I
  .line 220
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mRowMaxHeight:I
  .line 221
    return-void
.end method

.method public setHideSensitive(ZZJJ)V
  .registers 14
  .prologue
    const/4 v3, 4
    const/4 v1, 1
    const/high16 v5, 0x3f800000
    const/4 v2, 0
  .line 378
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
  .line 379
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mSensitive:Z
    if-eqz v0, :L2
    if-eqz p1, :L2
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
  .line 380
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicInitialized:Z
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-ne v0, v4, :L3
  :L1
  .line 400
    return-void
  :L2
    move v0, v2
  .line 379
    goto :L0
  :L3
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->getChildCount()I
    move-result v0
    if-eqz v0, :L1
  .line 387
    if-nez p2, :L9
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setAlpha(F)V
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setAlpha(F)V
  .line 392
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-eqz v0, :L7
    move v0, v2
  :L4
    invoke-virtual { v4, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setVisibility(I)V
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublic:Z
    if-eqz v4, :L8
  :L5
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;->setVisibility(I)V
  :L6
  .line 398
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->updateVetoButton()V
  .line 399
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicInitialized:Z
    goto :L1
  :L7
    move v0, v3
  .line 392
    goto :L4
  :L8
    move v3, v2
  .line 393
    goto :L5
  :L9
  .line 395
    invoke-direct { p0, p3, p4, p5, p6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->animateShowingPublic(JJ)V
    goto :L6
.end method

.method public setHideSensitiveForIntrinsicHeight(Z)V
  .registers 3
  .prologue
  .line 373
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mSensitive:Z
    if-eqz v0, :L1
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mShowingPublicForIntrinsicHeight:Z
  .line 374
    return-void
  :L1
  .line 373
    const/4 v0, 0
    goto :L0
.end method

.method public setIconAnimationRunning(Z)V
  .registers 3
  .prologue
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPublicLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconAnimationRunning(ZLcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)V
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mPrivateLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->setIconAnimationRunning(ZLcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationContentView;)V
  .line 77
    return-void
.end method

.method public setSensitive(Z)V
  .registers 2
  .prologue
  .line 369
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mSensitive:Z
  .line 370
    return-void
.end method

.method public setStatusBarNotification(Landroid/service/notification/StatusBarNotification;)V
  .registers 2
  .prologue
  .line 120
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mStatusBarNotification:Landroid/service/notification/StatusBarNotification;
  .line 121
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->updateVetoButton()V
  .line 122
    return-void
.end method

.method public setSystemExpanded(Z)V
  .registers 4
  .prologue
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsSystemExpanded:Z
    if-eq p1, v0, :L0
  .line 282
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 283
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mIsSystemExpanded:Z
  .line 284
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->notifyHeightChanged()V
  .line 285
    const/4 v1, 0
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->logExpansionEvent(ZZ)V
  :L0
  .line 287
    return-void
.end method

.method public setUserExpanded(Z)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 248
    if-eqz p1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mExpandable:Z
    if-nez v0, :L1
  :L0
  .line 253
    return-void
  :L1
  .line 249
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->isExpanded()Z
    move-result v0
  .line 250
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mHasUserChangedExpansion:Z
  .line 251
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserExpanded:Z
  .line 252
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->logExpansionEvent(ZZ)V
    goto :L0
.end method

.method public setUserLocked(Z)V
  .registers 2
  .prologue
  .line 265
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableNotificationRow;->mUserLocked:Z
  .line 266
    return-void
.end method
