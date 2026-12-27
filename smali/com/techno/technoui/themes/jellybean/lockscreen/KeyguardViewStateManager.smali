.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$OnChallengeScrolledListener;
.implements Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
.source "KeyguardViewStateManager.java"

.field private final static SCREEN_ON_HINT_DURATION:I = 1000

.field private final static SCREEN_ON_RING_HINT_DELAY:I = 300

.field final static TRANSPORT_GONE:I = 0

.field final static TRANSPORT_INVISIBLE:I = 1

.field final static TRANSPORT_VISIBLE:I = 2

.field private mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;

.field mChallengeTop:I

.field private mCurrentPage:I

.field private mHideHintsRunnable:Ljava/lang/Runnable;

.field private mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.field private mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;

.field private mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;

.field mLastScrollState:I

.field mMainQueue:Landroid/os/Handler;

.field private mPageIndexOnPageBeginMoving:I

.field private mPageListeningToSlider:I

.field private mTmpLoc:[I

.field private mTmpPoint:[I

.field private mTransportState:I

.method public constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 6
  .prologue
    const/4 v1, 2
    const/4 v3, 0
    const/4 v2, -1
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpPoint:[I
  .line 31
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
  .line 36
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mMainQueue:Landroid/os/Handler;
  .line 43
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTransportState:I
  .line 45
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mLastScrollState:I
  .line 48
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
  .line 49
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
  .line 50
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageIndexOnPageBeginMoving:I
  .line 52
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeTop:I
  .line 291
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
  .line 55
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
  .line 56
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .registers 2
  .prologue
  .line 23
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
  .registers 2
  .prologue
  .line 23
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    return-object v0
.end method

.method private getChallengeTopRelativeToFrame(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;I)I
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpPoint:[I
    aput v1, v0, v1
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpPoint:[I
    aput p2, v0, v2
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpPoint:[I
    invoke-direct { p0, v0, p1, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mapPoint(Landroid/view/View;Landroid/view/View;[I)V
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpPoint:[I
    aget v0, v0, v2
    return v0
.end method

.method private mapPoint(Landroid/view/View;Landroid/view/View;[I)V
  .registers 11
  .prologue
    const/4 v6, 1
    const/4 v5, 0
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    aget v0, v0, v5
  .line 197
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    aget v1, v1, v6
  .line 199
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    invoke-virtual { p2, v2 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 200
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    aget v2, v2, v5
  .line 201
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTmpLoc:[I
    aget v3, v3, v6
  .line 203
    aget v4, p3, v5
    sub-int/2addr v0, v2
    add-int/2addr v0, v4
    aput v0, p3, v5
  .line 204
    aget v0, p3, v6
    sub-int/2addr v1, v3
    add-int/2addr v0, v1
    aput v0, p3, v6
  .line 205
    return-void
.end method

.method private updateEdgeSwiping()V
  .registers 3
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    if-eqz v0, :L0
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
    if-eqz v0, :L1
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setOnlyAllowEdgeSwipes(Z)V
  :L0
  .line 76
    return-void
  :L1
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setOnlyAllowEdgeSwipes(Z)V
    goto :L0
.end method

.method private userActivity()V
  .registers 2
  .prologue
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    if-eqz v0, :L0
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->onUserActivityTimeoutChanged()V
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->userActivity()V
  :L0
  .line 212
    return-void
.end method

.method public fadeInSecurity(I)V
  .registers 6
  .prologue
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 110
    return-void
.end method

.method public fadeOutSecurity(I)V
  .registers 6
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 106
    return-void
.end method

.method public getTransportState()I
  .registers 2
  .prologue
  .line 318
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTransportState:I
    return v0
.end method

.method public isBouncing()Z
  .registers 2
  .prologue
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isBouncing()Z
    move-result v0
    return v0
.end method

.method public isChallengeOverlapping()Z
  .registers 2
  .prologue
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L1
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
  :L0
  .line 89
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isChallengeShowing()Z
  .registers 2
  .prologue
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L1
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeShowing()Z
    move-result v0
  :L0
  .line 82
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onBouncerStateChanged(Z)V
  .registers 4
  .prologue
  .line 324
    if-eqz p1, :L1
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->zoomOutToBouncer()V
  :L0
  .line 332
    return-void
  :L1
  .line 327
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->zoomInFromBouncer()V
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    if-eqz v0, :L0
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
    goto :L0
.end method

.method public onPageBeginMoving()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    if-eqz v0, :L0
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 116
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->fadeOutChallenge()V
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getCurrentPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageIndexOnPageBeginMoving:I
  :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    if-eqz v0, :L1
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->clearAppWidgetToShow()V
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardHostView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
  :L1
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L2
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mMainQueue:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 127
    iput-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
  :L2
  .line 129
    return-void
.end method

.method public onPageEndMoving()V
  .registers 2
  .prologue
  .line 132
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageIndexOnPageBeginMoving:I
  .line 133
    return-void
.end method

.method public onPageSwitched(Landroid/view/View;I)V
  .registers 6
  .prologue
  .line 158
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
    if-ne v0, p2, :L1
  :L0
  .line 176
    return-void
  :L1
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L3
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v0
  .line 162
    if-eqz v0, :L2
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    if-eq v1, v2, :L2
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .line 163
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetToResetOnPageFadeOut()I
    move-result v2
    if-eq v1, v2, :L2
  .line 164
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->resetSize()V
  :L2
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v0
  .line 168
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v1
  .line 169
    if-eqz v1, :L3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->isSmall()Z
    move-result v1
    if-nez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    if-eq v1, p2, :L3
  .line 171
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->shrinkWidget()V
  :L3
  .line 175
    iput p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mCurrentPage:I
    goto :L0
.end method

.method public onPageSwitching(Landroid/view/View;I)V
  .registers 6
  .prologue
    const/4 v2, -1
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    if-eqz v0, :L1
  .line 137
    instance-of v1, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    if-nez v1, :L3
    const/4 v1, 1
  :L0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->setChallengeInteractive(Z)V
  :L1
  .line 143
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageIndexOnPageBeginMoving:I
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getNextPage()I
    move-result v1
    if-ne v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    if-eqz v0, :L2
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 146
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->fadeInChallenge()V
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setWidgetToResetOnPageFadeOut(I)V
  :L2
  .line 149
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageIndexOnPageBeginMoving:I
  .line 150
    return-void
  :L3
  .line 138
    const/4 v1, 0
    goto :L0
.end method

.method public onScrollPositionChanged(FI)V
  .registers 6
  .prologue
  .line 284
    iput p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeTop:I
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v0
  .line 286
    if-eqz v0, :L0
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mLastScrollState:I
    const/4 v2, 3
    if-eq v1, v2, :L0
  .line 287
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeTop:I
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->getChallengeTopRelativeToFrame(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->adjustFrame(I)V
  :L0
  .line 289
    return-void
.end method

.method public onScrollStateChanged(I)V
  .registers 6
  .prologue
    const/4 v3, 3
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-nez v0, :L1
  :L0
  .line 280
    return-void
  :L1
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
  .line 220
    if-nez p1, :L9
  .line 221
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v1
  .line 222
    if-eqz v1, :L0
  .line 224
    if-nez v0, :L2
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isPageMoving()Z
    move-result v0
    if-nez v0, :L7
  .line 226
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->resetSize()V
  .line 227
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->userActivity()V
  :L2
  .line 232
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->isSmall()Z
    move-result v0
    if-eqz v0, :L3
  .line 235
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->getSmallFrameHeight()I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->setFrameHeight(I)V
  :L3
  .line 237
    if-eq p1, v3, :L4
  .line 238
    invoke-virtual { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->hideFrame(Ljava/lang/Object;)V
  :L4
  .line 240
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->updateEdgeSwiping()V
  .line 242
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeShowing()Z
    move-result v0
    if-eqz v0, :L8
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    const/4 v1, 2
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onResume(I)V
  :L5
  .line 247
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
  :L6
  .line 279
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mLastScrollState:I
    goto :L0
  :L7
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setWidgetToResetOnPageFadeOut(I)V
    goto :L2
  :L8
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onPause()V
    goto :L5
  :L9
  .line 248
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mLastScrollState:I
    if-nez v0, :L6
  .line 252
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getNextPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v0
  .line 254
    if-eqz v0, :L0
  .line 257
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isBouncing()Z
    move-result v1
    if-nez v1, :L12
  .line 258
    if-eq p1, v3, :L10
  .line 259
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->showFrame(Ljava/lang/Object;)V
  :L10
  .line 264
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->isSmall()Z
    move-result v1
    if-nez v1, :L11
  .line 266
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getNextPage()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
  .line 267
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->shrinkWidget(Z)V
  :L11
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onPause()V
    goto :L6
  :L12
  .line 270
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->isSmall()Z
    move-result v0
    if-nez v0, :L11
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getNextPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mPageListeningToSlider:I
    goto :L11
.end method

.method public setChallengeLayout(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;)V
  .registers 2
  .prologue
  .line 64
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
  .line 65
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->updateEdgeSwiping()V
  .line 66
    return-void
.end method

.method public setPagedView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;)V
  .registers 2
  .prologue
  .line 59
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .line 60
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->updateEdgeSwiping()V
  .line 61
    return-void
.end method

.method public setSecurityViewContainer(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;)V
  .registers 2
  .prologue
  .line 93
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
  .line 94
    return-void
.end method

.method public setTransportState(I)V
  .registers 2
  .prologue
  .line 314
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mTransportState:I
  .line 315
    return-void
.end method

.method public showBouncer(Z)V
  .registers 3
  .prologue
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->showBouncer()V
  .line 98
    return-void
.end method

.method public showUsabilityHints()V
  .registers 5
  .prologue
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mMainQueue:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager$2;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)V
    const-wide/16 v2, 300
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->showInitialPageHints()V
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mMainQueue:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->mHideHintsRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 1000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 311
    return-void
.end method
