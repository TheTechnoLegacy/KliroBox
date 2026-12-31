.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;
.implements Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;
.source "KeyguardViewStateManager44.java"

.field private final static SCREEN_ON_HINT_DURATION:I = 1000

.field private final static SCREEN_ON_RING_HINT_DELAY:I = 300

.field private final static SHOW_INITIAL_PAGE_HINTS:Z = false

.field final static TRANSPORT_GONE:I = 0

.field final static TRANSPORT_INVISIBLE:I = 1

.field final static TRANSPORT_VISIBLE:I = 2

.field private mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;

.field mChallengeTop:I

.field private mCurrentPage:I

.field private mHideHintsRunnable:Ljava/lang/Runnable;

.field private mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.field private mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;

.field private mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;

.field mLastScrollState:I

.field mMainQueue:Landroid/os/Handler;

.field private mPageIndexOnPageBeginMoving:I

.field private mPageListeningToSlider:I

.field private mTmpLoc:[I

.field private mTmpPoint:[I

.field private mTransportState:I

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 6
  .prologue
    const/4 v1, 2
    const/4 v3, 0
    const/4 v2, -1
  .line 55
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 31
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpPoint:[I
  .line 32
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
  .line 37
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mMainQueue:Landroid/os/Handler;
  .line 44
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTransportState:I
  .line 46
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mLastScrollState:I
  .line 49
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
  .line 50
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
  .line 51
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageIndexOnPageBeginMoving:I
  .line 53
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeTop:I
  .line 296
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
  .line 57
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .registers 2
  .prologue
  .line 23
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .registers 2
  .prologue
  .line 23
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    return-object v0
.end method

.method private getChallengeTopRelativeToFrame(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;I)I
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpPoint:[I
    aput v1, v0, v1
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpPoint:[I
    aput p2, v0, v2
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpPoint:[I
    invoke-direct { p0, v0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mapPoint(Landroid/view/View;Landroid/view/View;[I)V
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpPoint:[I
    aget v0, v0, v2
    return v0
.end method

.method private mapPoint(Landroid/view/View;Landroid/view/View;[I)V
  .registers 11
  .prologue
    const/4 v6, 1
    const/4 v5, 0
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    aget v0, v0, v5
  .line 202
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    aget v1, v1, v6
  .line 204
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    invoke-virtual { p2, v2 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 205
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    aget v2, v2, v5
  .line 206
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTmpLoc:[I
    aget v3, v3, v6
  .line 208
    aget v4, p3, v5
    sub-int/2addr v0, v2
    add-int/2addr v0, v4
    aput v0, p3, v5
  .line 209
    aget v0, p3, v6
    sub-int/2addr v1, v3
    add-int/2addr v0, v1
    aput v0, p3, v6
  .line 210
    return-void
.end method

.method private updateEdgeSwiping()V
  .registers 3
  .prologue
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    if-eqz v0, :L0
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
    if-eqz v0, :L1
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setOnlyAllowEdgeSwipes(Z)V
  :L0
  .line 77
    return-void
  :L1
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setOnlyAllowEdgeSwipes(Z)V
    goto :L0
.end method

.method private userActivity()V
  .registers 2
  .prologue
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    if-eqz v0, :L0
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->onUserActivityTimeoutChanged()V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->userActivity()V
  :L0
  .line 217
    return-void
.end method

.method public fadeInSecurity(I)V
  .registers 6
  .prologue
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 111
    return-void
.end method

.method public fadeOutSecurity(I)V
  .registers 6
  .prologue
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 107
    return-void
.end method

.method public getTransportState()I
  .registers 2
  .prologue
  .line 325
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTransportState:I
    return v0
.end method

.method public isBouncing()Z
  .registers 2
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isBouncing()Z
    move-result v0
    return v0
.end method

.method public isChallengeOverlapping()Z
  .registers 2
  .prologue
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L1
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
  :L0
  .line 90
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isChallengeShowing()Z
  .registers 2
  .prologue
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L1
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeShowing()Z
    move-result v0
  :L0
  .line 83
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onBouncerStateChanged(Z)V
  .registers 4
  .prologue
  .line 331
    if-eqz p1, :L1
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->zoomOutToBouncer()V
  :L0
  .line 339
    return-void
  :L1
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->zoomInFromBouncer()V
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    if-eqz v0, :L0
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->setOnDismissAction(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;)V
    goto :L0
.end method

.method public onPageBeginMoving()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    if-eqz v0, :L0
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 117
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->fadeOutChallenge()V
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getCurrentPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageIndexOnPageBeginMoving:I
  :L0
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    if-eqz v0, :L1
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->clearAppWidgetToShow()V
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardHostView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->setOnDismissAction(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;)V
  :L1
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L2
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mMainQueue:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 128
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
  :L2
  .line 130
    return-void
.end method

.method public onPageEndMoving()V
  .registers 2
  .prologue
  .line 133
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageIndexOnPageBeginMoving:I
  .line 134
    return-void
.end method

.method public onPageSwitched(Landroid/view/View;I)V
  .registers 6
  .prologue
  .line 163
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
    if-ne v0, p2, :L1
  :L0
  .line 181
    return-void
  :L1
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-eqz v0, :L3
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 167
    if-eqz v0, :L2
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    if-eq v1, v2, :L2
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .line 168
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetToResetOnPageFadeOut()I
    move-result v2
    if-eq v1, v2, :L2
  .line 169
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->resetSize()V
  :L2
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 173
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v1
  .line 174
    if-eqz v1, :L3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->isSmall()Z
    move-result v1
    if-nez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    if-eq v1, p2, :L3
  .line 176
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->shrinkWidget()V
  :L3
  .line 180
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mCurrentPage:I
    goto :L0
.end method

.method public onPageSwitching(Landroid/view/View;I)V
  .registers 7
  .prologue
    const/4 v3, -1
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    if-eqz v0, :L1
  .line 138
    instance-of v2, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 140
    if-nez v2, :L3
    const/4 v1, 1
  :L0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setChallengeInteractive(Z)V
  .line 141
    if-eqz v2, :L1
  .line 142
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->fadeOutChallenge()V
  :L1
  .line 148
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageIndexOnPageBeginMoving:I
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getNextPage()I
    move-result v1
    if-ne v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    instance-of v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    if-eqz v0, :L2
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 151
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->fadeInChallenge()V
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setWidgetToResetOnPageFadeOut(I)V
  :L2
  .line 154
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageIndexOnPageBeginMoving:I
  .line 155
    return-void
  :L3
  .line 140
    const/4 v1, 0
    goto :L0
.end method

.method public onScrollPositionChanged(FI)V
  .registers 6
  .prologue
  .line 289
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeTop:I
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 291
    if-eqz v0, :L0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mLastScrollState:I
    const/4 v2, 3
    if-eq v1, v2, :L0
  .line 292
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeTop:I
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->getChallengeTopRelativeToFrame(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->adjustFrame(I)V
  :L0
  .line 294
    return-void
.end method

.method public onScrollStateChanged(I)V
  .registers 6
  .prologue
    const/4 v3, 3
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    if-nez v0, :L1
  :L0
  .line 285
    return-void
  :L1
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeOverlapping()Z
    move-result v0
  .line 225
    if-nez p1, :L9
  .line 226
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v1
  .line 227
    if-eqz v1, :L0
  .line 229
    if-nez v0, :L2
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isPageMoving()Z
    move-result v0
    if-nez v0, :L7
  .line 231
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->resetSize()V
  .line 232
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->userActivity()V
  :L2
  .line 237
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->isSmall()Z
    move-result v0
    if-eqz v0, :L3
  .line 240
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getSmallFrameHeight()I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->setFrameHeight(I)V
  :L3
  .line 242
    if-eq p1, v3, :L4
  .line 243
    invoke-virtual { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->hideFrame(Ljava/lang/Object;)V
  :L4
  .line 245
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->updateEdgeSwiping()V
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isChallengeShowing()Z
    move-result v0
    if-eqz v0, :L8
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    const/4 v1, 2
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onResume(I)V
  :L5
  .line 252
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
  :L6
  .line 284
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mLastScrollState:I
    goto :L0
  :L7
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setWidgetToResetOnPageFadeOut(I)V
    goto :L2
  :L8
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
    goto :L5
  :L9
  .line 253
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mLastScrollState:I
    if-nez v0, :L6
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getNextPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 259
    if-eqz v0, :L0
  .line 262
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->isBouncing()Z
    move-result v1
    if-nez v1, :L12
  .line 263
    if-eq p1, v3, :L10
  .line 264
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->showFrame(Ljava/lang/Object;)V
  :L10
  .line 269
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->isSmall()Z
    move-result v1
    if-nez v1, :L11
  .line 271
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getNextPage()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
  .line 272
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->shrinkWidget(Z)V
  :L11
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
    goto :L6
  :L12
  .line 275
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->isSmall()Z
    move-result v0
    if-nez v0, :L11
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getNextPage()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mPageListeningToSlider:I
    goto :L11
.end method

.method public setChallengeLayout(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;)V
  .registers 2
  .prologue
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
  .line 66
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->updateEdgeSwiping()V
  .line 67
    return-void
.end method

.method public setPagedView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)V
  .registers 2
  .prologue
  .line 60
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardWidgetPager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .line 61
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->updateEdgeSwiping()V
  .line 62
    return-void
.end method

.method public setSecurityViewContainer(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;)V
  .registers 2
  .prologue
  .line 94
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mKeyguardSecurityContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .line 95
    return-void
.end method

.method public setTransportState(I)V
  .registers 2
  .prologue
  .line 321
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mTransportState:I
  .line 322
    return-void
.end method

.method public showBouncer(Z)V
  .registers 3
  .prologue
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mChallengeLayout:Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->showBouncer()V
  .line 99
    return-void
.end method

.method public showUsabilityHints()V
  .registers 5
  .prologue
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mMainQueue:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
    const-wide/16 v2, 300
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mMainQueue:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->mHideHintsRunnable:Ljava/lang/Runnable;
    const-wide/16 v2, 1000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 318
    return-void
.end method
