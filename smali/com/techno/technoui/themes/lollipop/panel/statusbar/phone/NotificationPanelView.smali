.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper$Callback;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;
.source "NotificationPanelView.java"

.field private final static CAP_HEIGHT:I = 1456

.field private final static DEBUG:Z = false

.field public final static DOZE_ANIMATION_DURATION:J = 700L

.field private final static FONT_HEIGHT:I = 2163

.field private final static HEADER_RUBBERBAND_FACTOR:F = 2.05F

.field private final static LOCK_ICON_ACTIVE_SCALE:F = 1.2F

.field private mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;

.field private final mAnimateHeaderSlidingInListener:Landroid/animation/Animator$AnimatorListener;

.field private final mAnimateKeyguardBottomAreaInvisibleEndRunnable:Ljava/lang/Runnable;

.field private final mAnimateKeyguardStatusBarInvisibleEndRunnable:Ljava/lang/Runnable;

.field private final mAnimateKeyguardStatusViewInvisibleEndRunnable:Ljava/lang/Runnable;

.field private final mAnimateKeyguardStatusViewVisibleEndRunnable:Ljava/lang/Runnable;

.field private mAnimateNextTopPaddingChange:Z

.field private mBlockTouches:Z

.field private mClockAnimationTarget:I

.field private mClockAnimator:Landroid/animation/ObjectAnimator;

.field private mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;

.field private mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;

.field private mClockView:Landroid/widget/TextView;

.field private mConflictingQsExpansionGesture:Z

.field private mDozeAnimationInterpolator:Landroid/view/animation/Interpolator;

.field private mDozing:Z

.field private mEmptyDragAmount:F

.field private mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;

.field private mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;

.field private mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;

.field private mHeaderAnimatingIn:Z

.field private mInitialHeightOnTouch:F

.field private mInitialTouchX:F

.field private mInitialTouchY:F

.field private mIntercepting:Z

.field private mIsExpanding:Z

.field private mIsLaunchTransitionFinished:Z

.field private mIsLaunchTransitionRunning:Z

.field private mKeyguardShowing:Z

.field private mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;

.field private mKeyguardStatusBarAnimateAlpha:F

.field private mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;

.field private mKeyguardStatusViewAnimating:Z

.field private mKeyguardUserSwitcher:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;

.field private mLastAnnouncementWasQuickSettings:Z

.field private mLastOverscroll:F

.field private mLastTouchX:F

.field private mLastTouchY:F

.field private mLaunchAnimationEndRunnable:Ljava/lang/Runnable;

.field private mNotificationContainerParent:Landroid/view/View;

.field private mNotificationScrimWaitDistance:I

.field private mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;

.field private mNotificationTopPadding:I

.field private mNotificationsHeaderCollideDistance:I

.field private mOldLayoutDirection:I

.field private mOnlyAffordanceInThisMotion:Z

.field private mQsAnimatorExpand:Z

.field private mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;

.field private mQsContainerAnimator:Landroid/animation/ObjectAnimator;

.field private final mQsContainerAnimatorUpdater:Landroid/view/View$OnLayoutChangeListener;

.field private mQsExpandImmediate:Z

.field private mQsExpanded:Z

.field private mQsExpandedWhenExpandingStarted:Z

.field private mQsExpansionAnimator:Landroid/animation/ValueAnimator;

.field private mQsExpansionEnabled:Z

.field private mQsExpansionFromOverscroll:Z

.field private mQsExpansionHeight:F

.field private mQsFalsingThreshold:I

.field private mQsFullyExpanded:Z

.field private mQsMaxExpansionHeight:I

.field private mQsMinExpansionHeight:I

.field private mQsNavbarScrim:Landroid/view/View;

.field private mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.field private mQsPeekHeight:I

.field private mQsScrimEnabled:Z

.field private mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;

.field private mQsTouchAboveFalsingThreshold:Z

.field private mQsTracking:Z

.field private mReserveNotificationSpace:Landroid/view/View;

.field private mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;

.field private mScrollYOverride:I

.field private mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;

.field private mShadeEmpty:Z

.field private mStackScrollerOverscrolling:Z

.field private final mStartHeaderSlidingIn:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final mStatusBarAnimateAlphaListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mStatusBarMinHeight:I

.field private mStatusBarState:I

.field private mTopPaddingAdjustment:I

.field private mTrackingPointer:I

.field private mTwoFingerQsExpandPossible:Z

.field private mUnlockIconActive:Z

.field private mUnlockMoveDistance:I

.field private final mUpdateHeader:Ljava/lang/Runnable;

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .prologue
    const/4 v2, -1
    const/4 v1, 1
  .line 181
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 128
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
  .line 141
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimationTarget:I
  .line 143
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
  .line 145
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
  .line 159
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
  .line 172
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsScrimEnabled:Z
  .line 177
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBarAnimateAlpha:F
  .line 898
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$6;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusViewInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 906
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$7;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$7;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusViewVisibleEndRunnable:Ljava/lang/Runnable;
  .line 913
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$8;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateHeaderSlidingInListener:Landroid/animation/Animator$AnimatorListener;
  .line 923
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainerAnimatorUpdater:Landroid/view/View$OnLayoutChangeListener;
  .line 940
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$10;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$10;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStartHeaderSlidingIn:Landroid/view/ViewTreeObserver$OnPreDrawListener;
  .line 973
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$11;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$11;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusBarInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 993
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarAnimateAlphaListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 1013
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$13;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$13;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardBottomAreaInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 1942
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$18;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$18;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUpdateHeader:Ljava/lang/Runnable;
  .line 182
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setWillNotDraw(Z)V
  .line 183
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)V
  .registers 2
  .prologue
  .line 56
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestScrollerTopPaddingUpdate(Z)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 1
  .prologue
  .line 56
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateQsState()V
    return-void
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$1102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)Z
  .registers 2
  .prologue
  .line 56
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
    return p1
.end method

.method static synthetic access$1202(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)Z
  .registers 2
  .prologue
  .line 56
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeaderAnimatingIn:Z
    return p1
.end method

.method static synthetic access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainerAnimator:Landroid/animation/ObjectAnimator;
    return-object v0
.end method

.method static synthetic access$1302(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainerAnimator:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method static synthetic access$1400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/view/View$OnLayoutChangeListener;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainerAnimatorUpdater:Landroid/view/View$OnLayoutChangeListener;
    return-object v0
.end method

.method static synthetic access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)I
  .registers 2
  .prologue
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPeekHeight:I
    return v0
.end method

.method static synthetic access$1600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/Animator$AnimatorListener;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateHeaderSlidingInListener:Landroid/animation/Animator$AnimatorListener;
    return-object v0
.end method

.method static synthetic access$1700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    return-object v0
.end method

.method static synthetic access$1802(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;F)F
  .registers 2
  .prologue
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBarAnimateAlpha:F
    return p1
.end method

.method static synthetic access$1900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;F)V
  .registers 2
  .prologue
  .line 56
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    return-object v0
.end method

.method static synthetic access$2000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    return-object v0
.end method

.method static synthetic access$2102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;I)I
  .registers 2
  .prologue
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    return p1
.end method

.method static synthetic access$2202(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimator:Landroid/animation/ObjectAnimator;
    return-object v0
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 56
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimator:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)I
  .registers 2
  .prologue
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimationTarget:I
    return v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;I)I
  .registers 2
  .prologue
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimationTarget:I
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/view/animation/Interpolator;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)Z
  .registers 2
  .prologue
  .line 56
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    return p1
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)Z
  .registers 2
  .prologue
  .line 56
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionFromOverscroll:Z
    return p1
.end method

.method private animateHeaderSlidingIn()V
  .registers 3
  .prologue
  .line 968
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeaderAnimatingIn:Z
  .line 969
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStartHeaderSlidingIn:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 971
    return-void
.end method

.method private animateKeyguardStatusBarIn()V
  .registers 5
  .prologue
  .line 1002
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setVisibility(I)V
  .line 1003
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setAlpha(F)V
  .line 1004
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
  .line 1005
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 0
  .line 1006
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 700
  .line 1007
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozeAnimationInterpolator:Landroid/view/animation/Interpolator;
  .line 1008
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarAnimateAlphaListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 1009
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1010
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 1011
    return-void
.end method

.method private animateKeyguardStatusBarOut()V
  .registers 7
  .prologue
  .line 983
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
  .line 984
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 985
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDelay()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 986
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDuration()J
    move-result-wide v2
    const-wide/16 v4, 2
    div-long/2addr v2, v4
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_OUT:Landroid/view/animation/Interpolator;
  .line 987
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarAnimateAlphaListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 988
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusBarInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 989
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 990
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 991
    return-void
.end method

.method private calculatePanelHeightQsExpanded()I
  .registers 6
  .prologue
  .line 1392
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1393
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getEmptyBottomMargin()I
    move-result v1
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1394
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getTopPadding()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
  .line 1399
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v1
    if-nez v1, :L6
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mShadeEmpty:Z
    if-eqz v1, :L6
  .line 1401
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getEmptyShadeViewHeight()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1402
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getBottomStackPeekSize()I
    move-result v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1403
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCollapseSecondCardPadding()I
    move-result v1
    add-int/2addr v0, v1
    int-to-float v0, v0
    move v1, v0
  :L0
  .line 1405
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
  .line 1408
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    if-eqz v2, :L1
  .line 1409
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
  .line 1411
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1412
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotificationTopPadding()I
    move-result v2
    add-int v3, v0, v2
  .line 1413
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    const/4 v4, 1
    if-ne v2, v4, :L4
  .line 1414
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPadding:I
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTopPaddingAdjustment:I
    sub-int/2addr v2, v4
  :L2
  .line 1411
    invoke-static { v3, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
  .line 1417
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    cmpl-float v2, v1, v2
    if-lez v2, :L5
  .line 1418
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1419
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getMinStackHeight()I
    move-result v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1420
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotificationTopPadding()I
    move-result v1
    add-int/2addr v0, v1
  .line 1421
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getScrollViewScrollY()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
  .line 1422
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  :L3
  .line 1424
    float-to-int v0, v0
    return v0
  :L4
  .line 1415
    const/4 v2, 0
    goto :L2
  :L5
    move v0, v1
    goto :L3
  :L6
    move v1, v0
    goto :L0
.end method

.method private calculatePanelHeightShade()I
  .registers 3
  .prologue
  .line 1384
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getEmptyBottomMargin()I
    move-result v0
  .line 1385
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getHeight()I
    move-result v1
    sub-int v0, v1, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTopPaddingAdjustment:I
    sub-int/2addr v0, v1
  .line 1387
    int-to-float v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getTopPaddingOverflow()F
    move-result v1
    add-float/2addr v0, v1
    float-to-int v0, v0
  .line 1388
    return v0
.end method

.method private calculateQsTopPadding()F
  .registers 5
  .prologue
  .line 1176
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandedWhenExpandingStarted:Z
    if-eqz v0, :L3
  :L0
  .line 1183
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPadding:I
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPaddingAdjustment:I
    sub-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationTopPadding:I
    sub-int v1, v0, v1
  .line 1186
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getTempQsMaxExpansion()I
    move-result v0
  .line 1187
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    const/4 v3, 1
    if-ne v2, v3, :L1
  .line 1188
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L1
  .line 1190
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedFraction()F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v2, v2
    int-to-float v0, v0
    invoke-static { v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->interpolate(FFF)F
    move-result v0
    float-to-int v0, v0
    int-to-float v0, v0
  :L2
  .line 1202
    return v0
  :L3
  .line 1192
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L4
  .line 1193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    int-to-float v0, v0
    goto :L2
  :L4
  .line 1194
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    const/4 v1, -1
    if-ne v0, v1, :L5
  .line 1198
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1199
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getIntrinsicPadding()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationTopPadding:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v2, v2
  .line 1198
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->interpolate(FFF)F
    move-result v0
    goto :L2
  :L5
  .line 1202
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    goto :L2
.end method

.method private cancelAnimation()V
  .registers 2
  .prologue
  .line 1237
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 1238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 1240
    return-void
.end method

.method private flingExpandsQs(F)Z
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 621
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isBelowFalsingThreshold()Z
    move-result v2
    if-eqz v2, :L1
    move v0, v1
  :L0
  .line 627
    return v0
  :L1
  .line 624
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getMinVelocityPxPerSecond()F
    move-result v3
    cmpg-float v2, v2, v3
    if-gez v2, :L2
  .line 625
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v2
    const/high16 v3, 0x3f000000
    cmpl-float v2, v2, v3
    if-gtz v2, :L0
    move v0, v1
    goto :L0
  :L2
  .line 627
    const/4 v2, 0
    cmpl-float v2, p1, v2
    if-gtz v2, :L0
    move v0, v1
    goto :L0
.end method

.method private flingQsWithCurrentVelocity(Z)V
  .registers 4
  .prologue
  .line 616
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getCurrentVelocity()F
    move-result v1
  .line 617
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingExpandsQs(F)Z
    move-result v0
    if-eqz v0, :L1
    if-nez p1, :L1
    const/4 v0, 1
  :L0
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZ)V
  .line 618
    return-void
  :L1
  .line 617
    const/4 v0, 0
    goto :L0
.end method

.method private flingSettings(FZ)V
  .registers 4
  .prologue
  .line 1243
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZLjava/lang/Runnable;)V
  .line 1244
    return-void
.end method

.method private flingSettings(FZLjava/lang/Runnable;)V
  .registers 10
  .prologue
    const/4 v5, 1
  .line 1247
    if-eqz p2, :L2
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v0, v0
  :L0
  .line 1248
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    cmpl-float v1, v0, v1
    if-nez v1, :L3
  .line 1249
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
  .line 1250
    if-eqz p3, :L1
  .line 1251
    invoke-interface { p3 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 1285
    return-void
  :L2
  .line 1247
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    goto :L0
  :L3
  .line 1255
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isBelowFalsingThreshold()Z
    move-result v1
  .line 1256
    if-eqz v1, :L4
  .line 1257
    const/4 p1, 0
  :L4
  .line 1259
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v2, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->setBlockFlinging(Z)V
  .line 1260
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v3, 0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    aput v4, v2, v3
    aput v0, v2, v5
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 1261
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    invoke-virtual { v3, v2, v4, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->apply(Landroid/animation/Animator;FFF)V
  .line 1262
    if-eqz v1, :L5
  .line 1263
    const-wide/16 v0, 350
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  :L5
  .line 1265
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$14;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$14;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1271
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$15;
    invoke-direct { v0, p0, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$15;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Ljava/lang/Runnable;)V
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1282
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->start()V
  .line 1283
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
  .line 1284
    iput-boolean p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsAnimatorExpand:Z
    goto :L1
.end method

.method private getCurrentVelocity()F
  .registers 3
  .prologue
  .line 1229
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L1
  .line 1230
    const/4 v0, 0
  :L0
  .line 1233
    return v0
  :L1
  .line 1232
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 1233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    goto :L0
.end method

.method private getFalsingThreshold()I
  .registers 3
  .prologue
  .line 800
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
  .line 801
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFalsingThreshold:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
  :L1
  .line 800
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method private getHeaderExpansionFraction()F
  .registers 2
  .prologue
  .line 1159
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-nez v0, :L1
  .line 1160
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v0
  :L0
  .line 1162
    return v0
  :L1
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method private getHeaderTranslation()F
  .registers 5
  .prologue
    const v3, 1073951539
    const/4 v0, 0
  .line 1499
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    const/4 v2, 1
    if-eq v1, v2, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1500
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    const/4 v2, 2
    if-ne v1, v2, :L1
  :L0
  .line 1510
    return v0
  :L1
  .line 1503
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v1
    if-nez v1, :L2
  .line 1504
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mExpandedHeight:F
    div-float/2addr v1, v3
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v2, v2
    cmpl-float v1, v1, v2
    if-gez v1, :L0
  .line 1507
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mExpandedHeight:F
    div-float/2addr v0, v3
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    goto :L0
  :L2
  .line 1510
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getTranslationY()F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    div-float/2addr v0, v3
    goto :L0
.end method

.method private getKeyguardOrLockScreenString()Ljava/lang/String;
  .registers 3
  .prologue
  .line 1145
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1146
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->accessibility_desc_lock_screen:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 1148
    return-object v0
  :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->accessibility_desc_notification_shade:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method private getNotificationsTopY()F
  .registers 2
  .prologue
  .line 1538
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v0
    if-nez v0, :L1
  .line 1539
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedHeight()F
    move-result v0
  :L0
  .line 1541
    return v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotificationsTopY()F
    move-result v0
    goto :L0
.end method

.method private getQsExpansionFraction()F
  .registers 5
  .prologue
  .line 636
    const/high16 v0, 0x3f800000
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
  .line 637
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getTempQsMaxExpansion()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    sub-int/2addr v2, v3
    int-to-float v2, v2
    div-float/2addr v1, v2
  .line 636
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method private getScrollViewScrollY()I
  .registers 3
  .prologue
  .line 1428
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
    if-nez v0, :L1
  .line 1429
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
  :L0
  .line 1431
    return v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v0
    goto :L0
.end method

.method private getTempQsMaxExpansion()I
  .registers 4
  .prologue
  .line 1376
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
  .line 1377
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    const/4 v2, -1
    if-eq v1, v2, :L0
  .line 1378
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    sub-int/2addr v0, v1
  :L0
  .line 1380
    return v0
.end method

.method private handleQsDown(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 704
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 705
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    const/high16 v2, 0xbf800000
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->shouldQuickSettingsIntercept(FFF)Z
    move-result v0
    if-eqz v0, :L0
  .line 706
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 707
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 708
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 709
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 710
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  .line 713
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v0, :L0
  .line 714
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onExpandingFinished()V
  :L0
  .line 717
    return-void
.end method

.method private initVelocityTracker()V
  .registers 2
  .prologue
  .line 1222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 1223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  :L0
  .line 1225
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 1226
    return-void
.end method

.method private static interpolate(FFF)F
  .registers 5
  .prologue
  .line 1895
    const/high16 v0, 0x3f800000
    sub-float/2addr v0, p0
    mul-float/2addr v0, p1
    mul-float v1, p0, p2
    add-float/2addr v0, v1
    return v0
.end method

.method private isBelowFalsingThreshold()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 632
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTouchAboveFalsingThreshold:Z
    if-nez v1, :L1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-ne v1, v0, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private isInQsArea(FF)Z
  .registers 5
  .prologue
  .line 698
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getLeft()I
    move-result v0
    int-to-float v0, v0
    cmpl-float v0, p1, v0
    if-ltz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getRight()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, p1, v0
    if-gtz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 699
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getBottomMostNotificationBottom()F
    move-result v0
    cmpg-float v0, p2, v0
    if-lez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
  .line 700
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getHeight()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    cmpg-float v0, p2, v0
    if-gtz v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 698
    return v0
  :L2
  .line 700
    const/4 v0, 0
    goto :L1
.end method

.method private isInSettings()Z
  .registers 2
  .prologue
  .line 1334
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    return v0
.end method

.method private onQsExpansionStarted()V
  .registers 2
  .prologue
  .line 846
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted(I)V
  .line 847
    return-void
.end method

.method private onQsExpansionStarted(I)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 850
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->cancelAnimation()V
  .line 853
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v1
    int-to-float v1, v1
    sub-float/2addr v0, v1
    int-to-float v1, p1
    sub-float/2addr v0, v1
  .line 854
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v1
    if-eqz v1, :L0
  .line 855
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
  :L0
  .line 857
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v1, v2, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->scrollTo(II)V
  .line 858
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 859
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  .line 860
    return-void
.end method

.method private onQsTouch(Landroid/view/MotionEvent;)V
  .registers 8
  .prologue
    const/4 v5, -1
    const/4 v2, 1
    const/4 v1, 0
  .line 736
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 737
    if-gez v0, :L0
  .line 739
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    move v0, v1
  :L0
  .line 741
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v3
  .line 742
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
  .line 744
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
    packed-switch v4, :L15
  :L1
  .line 797
    return-void
  :L2
  .line 746
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 747
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 748
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  .line 749
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 750
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 751
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->initVelocityTracker()V
  .line 752
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
    goto :L1
  :L3
  .line 756
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
  .line 757
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    if-ne v3, v0, :L1
  .line 759
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    if-eq v3, v0, :L5
  :L4
  .line 760
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 761
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
  .line 762
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
  .line 763
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 764
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 765
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
    goto :L1
  :L5
    move v1, v2
  .line 759
    goto :L4
  :L6
  .line 770
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    sub-float v0, v3, v0
  .line 771
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
    add-float/2addr v1, v0
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 772
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getFalsingThreshold()I
    move-result v1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L7
  .line 773
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTouchAboveFalsingThreshold:Z
  :L7
  .line 775
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
    goto :L1
  :L8
  .line 780
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 781
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
  .line 782
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 783
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v0
  .line 784
    const/4 v4, 0
    cmpl-float v4, v0, v4
    if-nez v4, :L9
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    cmpl-float v4, v3, v4
    if-ltz v4, :L14
  :L9
    const/high16 v4, 0x3f800000
    cmpl-float v0, v0, v4
    if-nez v0, :L10
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    cmpg-float v0, v3, v0
    if-gtz v0, :L14
  :L10
  .line 787
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v3, 3
    if-ne v0, v3, :L13
  :L11
  .line 786
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingQsWithCurrentVelocity(Z)V
  :L12
  .line 791
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
  .line 792
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 793
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    goto/16 :L1
  :L13
    move v2, v1
  .line 787
    goto :L11
  :L14
  .line 789
    iput v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
    goto :L12
  .line 744
  :L15
  .packed-switch 0
    :L2
    :L8
    :L6
    :L8
    :L1
    :L1
    :L3
  .end packed-switch
.end method

.method private positionClockAndNotifications()V
  .registers 10
  .prologue
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isAddOrRemoveAnimationPending()Z
    move-result v8
  .line 365
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    const/4 v1, 1
    if-eq v0, v1, :L3
  .line 366
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getCollapsedHeight()I
    move-result v0
  .line 367
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-nez v1, :L2
  .line 368
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPeekHeight:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationTopPadding:I
    add-int/2addr v0, v1
  :L0
  .line 370
    const/4 v1, 0
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTopPaddingAdjustment:I
  :L1
  .line 390
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setIntrinsicPadding(I)V
  .line 391
    invoke-direct { p0, v8 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestScrollerTopPaddingUpdate(Z)V
  .line 392
    return-void
  :L2
  .line 369
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->getHeight()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationTopPadding:I
    add-int/2addr v0, v1
    goto :L0
  :L3
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 373
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getMaxKeyguardNotifications()I
    move-result v1
  .line 374
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getMaxPanelHeight()I
    move-result v2
  .line 375
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedHeight()F
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 376
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v4
  .line 377
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeight()I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
  .line 378
    invoke-virtual { v6 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->getHeight()I
    move-result v6
    iget v7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mEmptyDragAmount:F
  .line 372
    invoke-virtual/range { v0 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->setup(IIFIIIF)V
  .line 380
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->run(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;)V
  .line 381
    if-nez v8, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimator:Landroid/animation/ObjectAnimator;
    if-eqz v0, :L6
  :L4
  .line 382
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockY:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->startClockAnimation(I)V
  :L5
  .line 386
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockAlpha:F
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockScale:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateClock(FF)V
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPadding:I
  .line 388
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPaddingAdjustment:I
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTopPaddingAdjustment:I
    goto :L1
  :L6
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionResult:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
    iget v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockY:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setY(F)V
    goto :L5
.end method

.method private requestScrollerTopPaddingUpdate(Z)V
  .registers 9
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 1207
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->calculateQsTopPadding()F
    move-result v4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
  .line 1208
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getScrollY()I
    move-result v5
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateNextTopPaddingChange:Z
    if-nez v0, :L0
    if-eqz p1, :L3
  :L0
    move v0, v2
  :L1
    iget-boolean v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v6, :L4
    iget-boolean v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v6, :L2
    iget-boolean v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v6, :L4
    iget-boolean v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandedWhenExpandingStarted:Z
    if-eqz v6, :L4
  :L2
  .line 1207
    invoke-virtual { v3, v4, v5, v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateTopPadding(FIZZ)V
  .line 1212
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateNextTopPaddingChange:Z
  .line 1213
    return-void
  :L3
    move v0, v1
  .line 1208
    goto :L1
  :L4
    move v2, v1
    goto :L2
.end method

.method private resetDownStates(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 598
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L0
  .line 599
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mOnlyAffordanceInThisMotion:Z
  .line 600
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTouchAboveFalsingThreshold:Z
  :L0
  .line 602
    return-void
.end method

.method private setKeyguardBottomAreaVisibility(IZ)V
  .registers 9
  .prologue
    const/high16 v2, 0x3f800000
  .line 1022
    if-eqz p2, :L1
  .line 1023
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1024
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
  .line 1025
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1026
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDelay()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1027
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDuration()J
    move-result-wide v2
    const-wide/16 v4, 2
    div-long/2addr v2, v4
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_OUT:Landroid/view/animation/Interpolator;
  .line 1028
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardBottomAreaInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 1029
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1030
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L0
  .line 1041
    return-void
  :L1
  .line 1031
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-ne p1, v0, :L3
  :L2
  .line 1033
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1034
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setVisibility(I)V
  .line 1035
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setAlpha(F)V
    goto :L0
  :L3
  .line 1037
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1038
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setVisibility(I)V
  .line 1039
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setAlpha(F)V
    goto :L0
.end method

.method private setKeyguardStatusViewVisibility(IZZ)V
  .registers 12
  .prologue
    const-wide/16 v6, 0
    const/4 v5, 0
    const/high16 v4, 0x3f800000
    const/4 v3, 0
    const/4 v2, 1
  .line 1045
    if-nez p2, :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-ne v0, v2, :L0
    if-ne p1, v2, :L1
  :L0
    if-eqz p3, :L3
  :L1
  .line 1047
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1048
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
  .line 1049
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1050
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1051
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 160
  .line 1052
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_OUT:Landroid/view/animation/Interpolator;
  .line 1053
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusViewInvisibleEndRunnable:Ljava/lang/Runnable;
  .line 1054
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 1055
    if-eqz p2, :L2
  .line 1056
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1057
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDelay()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1058
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getKeyguardFadingAwayDuration()J
    move-result-wide v2
    const-wide/16 v4, 2
    div-long/2addr v2, v4
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1059
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L2
  .line 1084
    return-void
  :L3
  .line 1061
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    const/4 v1, 2
    if-ne v0, v1, :L4
    if-ne p1, v2, :L4
  .line 1063
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1064
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setVisibility(I)V
  .line 1065
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
  .line 1066
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setAlpha(F)V
  .line 1067
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1068
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 1069
    invoke-virtual { v0, v6, v7 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 320
  .line 1070
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_IN:Landroid/view/animation/Interpolator;
  .line 1071
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateKeyguardStatusViewVisibleEndRunnable:Ljava/lang/Runnable;
  .line 1072
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    goto :L2
  :L4
  .line 1073
    if-ne p1, v2, :L5
  .line 1074
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1075
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
  .line 1076
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setVisibility(I)V
  .line 1077
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setAlpha(F)V
    goto :L2
  :L5
  .line 1079
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 1080
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
  .line 1081
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setVisibility(I)V
  .line 1082
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setAlpha(F)V
    goto :L2
.end method

.method private setListening(Z)V
  .registers 3
  .prologue
  .line 1571
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setListening(Z)V
  .line 1572
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setListening(Z)V
  .line 1573
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setListening(Z)V
  .line 1574
    return-void
.end method

.method private setQsExpanded(Z)V
  .registers 3
  .prologue
  .line 863
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eq v0, p1, :L2
    const/4 v0, 1
  :L0
  .line 864
    if-eqz v0, :L1
  .line 865
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
  .line 866
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateQsState()V
  .line 867
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  .line 868
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setInterceptDelegateEnabled(Z)V
  .line 869
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->setQsExpanded(Z)V
  .line 870
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setExpanded(Z)V
  :L1
  .line 872
    return-void
  :L2
  .line 863
    const/4 v0, 0
    goto :L0
.end method

.method private setQsExpansion(F)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 1108
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v3, v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 1109
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v0, v0
    cmpl-float v0, v3, v0
    if-nez v0, :L5
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
  .line 1110
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    cmpl-float v0, v3, v0
    if-lez v0, :L6
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v0, :L6
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-nez v0, :L6
  .line 1111
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpanded(Z)V
  :L1
  .line 1119
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
  .line 1120
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeaderExpansionFraction()F
    move-result v4
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setExpansion(F)V
  .line 1121
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsTranslation(F)V
  .line 1122
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestScrollerTopPaddingUpdate(Z)V
  .line 1123
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateNotificationScrim(F)V
  .line 1124
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L2
  .line 1125
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateHeaderKeyguard()V
  :L2
  .line 1127
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-nez v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-nez v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsScrimEnabled:Z
    if-eqz v0, :L3
  .line 1129
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsNavbarScrim:Landroid/view/View;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setAlpha(F)V
  :L3
  .line 1134
    const/4 v0, 0
    cmpl-float v0, v3, v0
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastAnnouncementWasQuickSettings:Z
    if-nez v0, :L4
  .line 1135
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$string;->accessibility_desc_quick_settings:I
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->announceForAccessibility(Ljava/lang/CharSequence;)V
  .line 1137
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastAnnouncementWasQuickSettings:Z
  :L4
  .line 1142
    return-void
  :L5
    move v0, v2
  .line 1109
    goto :L0
  :L6
  .line 1112
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    cmpg-float v0, v3, v0
    if-gtz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L1
  .line 1113
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpanded(Z)V
  .line 1114
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastAnnouncementWasQuickSettings:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTracking:Z
    if-nez v0, :L1
  .line 1115
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getKeyguardOrLockScreenString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->announceForAccessibility(Ljava/lang/CharSequence;)V
  .line 1116
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastAnnouncementWasQuickSettings:Z
    goto :L1
.end method

.method private setQsTranslation(F)V
  .registers 6
  .prologue
  .line 1167
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeaderAnimatingIn:Z
    if-nez v0, :L0
  .line 1168
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getDesiredHeight()I
    move-result v1
    int-to-float v1, v1
    sub-float v1, p1, v1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeaderTranslation()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->setY(F)V
  :L0
  .line 1170
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L1
  .line 1171
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getHeight()I
    move-result v2
    neg-int v2, v2
    int-to-float v2, v2
    const/4 v3, 0
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->interpolate(FFF)F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setY(F)V
  :L1
  .line 1173
    return-void
.end method

.method private shouldQuickSettingsIntercept(FFF)Z
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 1291
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-nez v0, :L1
  :L0
  .line 1300
    return v2
  :L1
  .line 1294
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
  :L2
  .line 1295
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    int-to-float v3, v3
    cmpl-float v3, p1, v3
    if-ltz v3, :L6
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v3
    int-to-float v3, v3
    cmpg-float v3, p1, v3
    if-gtz v3, :L6
  .line 1296
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v3
    int-to-float v3, v3
    cmpl-float v3, p2, v3
    if-ltz v3, :L6
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, p2, v0
    if-gtz v0, :L6
    move v0, v1
  :L3
  .line 1297
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v3, :L7
  .line 1298
    if-nez v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->isScrolledToBottom()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
    cmpg-float v0, p3, v0
    if-gez v0, :L0
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isInQsArea(FF)Z
    move-result v0
    if-eqz v0, :L0
  :L4
    move v2, v1
    goto :L0
  :L5
  .line 1294
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    goto :L2
  :L6
    move v0, v2
  .line 1296
    goto :L3
  :L7
    move v2, v0
  .line 1300
    goto :L0
.end method

.method private startClockAnimation(I)V
  .registers 4
  .prologue
  .line 395
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimationTarget:I
    if-ne v0, p1, :L1
  :L0
  .line 422
    return-void
  :L1
  .line 398
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockAnimationTarget:I
  .line 399
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    goto :L0
.end method

.method private startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;)V
  .registers 10
  .prologue
  .line 1746
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 200
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    new-instance v7, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;
    invoke-direct { v7, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;)V
    move-object v1, p1
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 1755
    return-void
.end method

.method private startQsSizeChangeAnimation(II)V
  .registers 7
  .prologue
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 337
    const/4 v0, 2
    new-array v0, v0, [I
    const/4 v1, 0
    aput p1, v0, v1
    const/4 v1, 1
    aput p2, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 300
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 356
    return-void
.end method

.method private trackMovement(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 1216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L0
  .line 1217
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastTouchX:F
  .line 1218
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastTouchY:F
  .line 1219
    return-void
.end method

.method private updateClock(FF)V
  .registers 4
  .prologue
  .line 425
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusViewAnimating:Z
    if-nez v0, :L0
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setAlpha(F)V
  :L0
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setScaleX(F)V
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setScaleY(F)V
  .line 430
    return-void
.end method

.method private updateEmptyShadeView()V
  .registers 3
  .prologue
  .line 1927
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mShadeEmpty:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateEmptyShadeView(Z)V
  .line 1928
    return-void
  :L1
  .line 1927
    const/4 v0, 0
    goto :L0
.end method

.method private updateHeader()V
  .registers 3
  .prologue
  .line 1482
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1483
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L2
  :L0
  .line 1484
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateHeaderKeyguard()V
  :L1
  .line 1489
    return-void
  :L2
  .line 1486
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateHeaderShade()V
    goto :L1
.end method

.method private updateHeaderKeyguard()V
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
  .line 1515
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1519
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getNotificationsTopY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
  .line 1521
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->getHeight()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationsHeaderCollideDistance:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
  :L0
  .line 1528
    const/4 v1, 0
    invoke-static { v0, v1, v4 }, Lcom/techno/technoui/themes/lollipop/panel/MathUtils;->constrain(FFF)F
    move-result v0
  .line 1529
    float-to-double v0, v0
    const-wide v2, 4604930618986332160L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 1530
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v1
    const/high16 v2, 0x40000000
    mul-float/2addr v1, v2
    invoke-static { v4, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    sub-float v1, v4, v1
  .line 1531
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBarAnimateAlpha:F
    mul-float/2addr v1, v3
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setAlpha(F)V
  .line 1533
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getQsExpansionFraction()F
    move-result v2
    sub-float v2, v4, v2
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setAlpha(F)V
  .line 1534
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsTranslation(F)V
  .line 1535
    return-void
  :L1
  .line 1526
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getNotificationsTopY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    goto :L0
.end method

.method private updateHeaderShade()V
  .registers 3
  .prologue
  .line 1492
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeaderAnimatingIn:Z
    if-nez v0, :L0
  .line 1493
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getHeaderTranslation()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setTranslationY(F)V
  :L0
  .line 1495
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsTranslation(F)V
  .line 1496
    return-void
.end method

.method private updateNotificationScrim(F)V
  .registers 5
  .prologue
  .line 1153
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationScrimWaitDistance:I
    add-int/2addr v0, v1
  .line 1154
    int-to-float v1, v0
    sub-float v1, p1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    sub-int v0, v2, v0
    int-to-float v0, v0
    div-float v0, v1, v0
  .line 1155
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
  .line 1156
    return-void
.end method

.method private updateNotificationTranslucency()V
  .registers 8
  .prologue
    const/4 v6, 0
    const/4 v5, 2
    const/high16 v4, 0x3f800000
  .line 1435
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getNotificationsTopY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getItemHeight()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1436
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getBottomStackPeekSize()I
    move-result v2
    add-int/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1437
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCollapseSecondCardPadding()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 1438
    const/4 v1, 0
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 1439
    float-to-double v0, v0
    const-wide v2, 4604930618986332160L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 1440
    cmpl-float v1, v0, v4
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLayerType()I
    move-result v1
    if-eq v1, v5, :L1
  .line 1441
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v5, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
  .line 1446
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setAlpha(F)V
  .line 1447
    return-void
  :L1
  .line 1442
    cmpl-float v1, v0, v4
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1443
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLayerType()I
    move-result v1
    if-ne v1, v5, :L0
  .line 1444
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    const/4 v2, 0
    invoke-virtual { v1, v2, v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setLayerType(ILandroid/graphics/Paint;)V
    goto :L0
.end method

.method private updateQsState()V
  .registers 7
  .prologue
    const/4 v4, 4
    const/4 v2, 1
    const/4 v1, 0
  .line 1087
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-eqz v0, :L12
  :L0
    move v0, v2
  :L1
  .line 1088
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v3, :L2
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-nez v3, :L13
  :L2
    move v3, v1
  :L3
    invoke-virtual { v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setVisibility(I)V
  .line 1089
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-nez v3, :L4
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v3, :L14
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-nez v3, :L14
  :L4
    move v3, v2
  :L5
    invoke-virtual { v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setExpanded(Z)V
  .line 1090
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-eq v3, v2, :L15
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v3, :L6
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionFromOverscroll:Z
    if-eqz v3, :L15
  :L6
    move v3, v2
  :L7
    invoke-virtual { v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setScrollingEnabled(Z)V
  .line 1093
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    if-eqz v0, :L16
    move v3, v1
  :L8
    invoke-virtual { v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setVisibility(I)V
  .line 1094
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
  .line 1095
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v5, :L17
    if-nez v0, :L17
    move v0, v4
  :L9
  .line 1094
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->setVisibility(I)V
  .line 1096
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->setTouchEnabled(Z)V
  .line 1097
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateEmptyShadeView()V
  .line 1098
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsNavbarScrim:Landroid/view/View;
  .line 1099
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
    if-nez v3, :L18
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v3, :L18
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-nez v3, :L18
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsScrimEnabled:Z
    if-eqz v3, :L18
  :L10
  .line 1098
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 1102
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardUserSwitcher:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;
    if-eqz v0, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
    if-nez v0, :L11
  .line 1103
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardUserSwitcher:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;->hideIfNotSimple(Z)V
  :L11
  .line 1105
    return-void
  :L12
    move v0, v1
  .line 1087
    goto :L1
  :L13
    move v3, v4
  .line 1088
    goto :L3
  :L14
    move v3, v1
  .line 1089
    goto :L5
  :L15
    move v3, v1
  .line 1090
    goto :L7
  :L16
    move v3, v4
  .line 1093
    goto :L8
  :L17
    move v0, v1
  .line 1095
    goto :L9
  :L18
    move v1, v4
  .line 1101
    goto :L10
.end method

.method private updateUnlockIcon()V
  .registers 9
  .prologue
  .line 1460
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1461
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L3
  :L0
  .line 1462
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedHeight()F
    move-result v1
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockMoveDistance:I
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L4
    const/4 v0, 1
  :L1
  .line 1463
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getLockIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v1
  .line 1464
    if-eqz v0, :L5
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockIconActive:Z
    if-nez v2, :L5
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTracking:Z
    if-eqz v2, :L5
  .line 1465
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 1466
    const v2, 1067030938
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
  :L2
  .line 1474
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockIconActive:Z
  :L3
  .line 1476
    return-void
  :L4
  .line 1462
    const/4 v0, 0
    goto :L1
  :L5
  .line 1468
    if-nez v0, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockIconActive:Z
    if-eqz v2, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTracking:Z
    if-eqz v2, :L2
  .line 1469
    const/high16 v2, 0x3f000000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 1471
    const/high16 v2, 0x3f800000
    const/4 v3, 1
    const-wide/16 v4, 150
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
    goto :L2
.end method

.method public animateCloseQs()V
  .registers 3
  .prologue
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L2
  .line 462
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsAnimatorExpand:Z
    if-nez v0, :L1
  :L0
  .line 470
    return-void
  :L1
  .line 465
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
  .line 466
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 467
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  :L2
  .line 469
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZ)V
    goto :L0
.end method

.method public animateToFullShade(J)V
  .registers 4
  .prologue
  .line 433
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAnimateNextTopPaddingChange:Z
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->goToFullShade(J)V
  .line 435
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestLayout()V
  .line 436
    return-void
.end method

.method public closeQs()V
  .registers 2
  .prologue
  .line 456
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->cancelAnimation()V
  .line 457
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 458
    return-void
.end method

.method public closeQsDetail()V
  .registers 2
  .prologue
  .line 1863
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->closeDetail()V
  .line 1864
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 2
  .prologue
  .line 1960
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 1982
    return-void
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
  .registers 4
  .prologue
  .line 497
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I
    move-result v0
    const/16 v1, 32
    if-ne v0, v1, :L1
  .line 498
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;
    move-result-object v0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getKeyguardOrLockScreenString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 499
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastAnnouncementWasQuickSettings:Z
  .line 500
    const/4 v0, 1
  :L0
  .line 503
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    move-result v0
    goto :L0
.end method

.method public expandWithQs()V
  .registers 2
  .prologue
  .line 480
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v0, :L0
  .line 481
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
  :L0
  .line 483
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->expand()V
  .line 484
    return-void
.end method

.method public fling(FZ)V
  .registers 7
  .prologue
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBarView;->mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getGestureRecorder()Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/GestureRecorder;
    move-result-object v1
  .line 489
    if-eqz v1, :L1
  .line 490
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "fling "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-lez v0, :L2
    const-string v0, "open"
  :L0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "notifications,v="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/GestureRecorder;->tag(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 492
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->fling(FZ)V
  .line 493
    return-void
  :L2
  .line 490
    const-string v0, "closed"
    goto :L0
.end method

.method protected flingExpands(FF)Z
  .registers 5
  .prologue
  .line 721
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->flingExpands(FF)Z
    move-result v0
  .line 724
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L0
  .line 725
    const/4 v0, 1
  :L0
  .line 727
    return v0
.end method

.method public flingTopOverscroll(FZ)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 832
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastOverscroll:F
  .line 833
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 834
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-nez v1, :L0
    if-eqz p2, :L0
    move p1, v0
  :L0
    if-eqz p2, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v0, :L2
    const/4 v0, 1
  :L1
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZLjava/lang/Runnable;)V
  .line 843
    return-void
  :L2
  .line 834
    const/4 v0, 0
    goto :L1
.end method

.method protected fullyExpandedClearAllVisible()Z
  .registers 2
  .prologue
  .line 1827
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isDismissViewNotGone()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1828
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrolledToBottom()Z
    move-result v0
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
  .line 1827
    return v0
  :L1
  .line 1828
    const/4 v0, 0
    goto :L0
.end method

.method public getAffordanceFalsingFactor()F
  .registers 2
  .prologue
  .line 1804
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->isScreenOnComingFromTouch()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, 0x3fc00000
  :L0
    return v0
  :L1
    const/high16 v0, 0x3f800000
    goto :L0
.end method

.method protected getCannedFlingDurationFactor()F
  .registers 2
  .prologue
  .line 1818
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L1
  .line 1819
    const v0, 1060320051
  :L0
  .line 1821
    return v0
  :L1
    const v0, 1058642330
    goto :L0
.end method

.method public getCenterIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 2
  .prologue
  .line 1778
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getLockIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    return-object v0
.end method

.method protected getClearAllHeight()I
  .registers 2
  .prologue
  .line 1838
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getDismissViewHeight()I
    move-result v0
    return v0
.end method

.method public getLeftIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 3
  .prologue
  .line 1771
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1772
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getCameraView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
  :L0
  .line 1771
    return-object v0
  :L1
  .line 1773
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getPhoneView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    goto :L0
.end method

.method public getLeftPreview()Landroid/view/View;
  .registers 3
  .prologue
  .line 1790
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1791
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getCameraPreview()Landroid/view/View;
    move-result-object v0
  :L0
  .line 1790
    return-object v0
  :L1
  .line 1792
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getPhonePreview()Landroid/view/View;
    move-result-object v0
    goto :L0
.end method

.method protected getMaxPanelHeight()I
  .registers 4
  .prologue
  .line 1316
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarMinHeight:I
  .line 1317
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    const/4 v2, 1
    if-eq v1, v2, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1318
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v1
    if-nez v1, :L0
  .line 1319
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v1, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getOverExpansionAmount()F
    move-result v2
    add-float/2addr v1, v2
    const v2, 1073951539
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 1321
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L0
  .line 1324
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v1, :L3
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandedWhenExpandingStarted:Z
    if-eqz v1, :L3
  :L1
  .line 1325
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->calculatePanelHeightQsExpanded()I
    move-result v1
  :L2
  .line 1329
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1330
    return v0
  :L3
  .line 1327
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->calculatePanelHeightShade()I
    move-result v1
    goto :L2
.end method

.method protected getOverExpansionAmount()F
  .registers 3
  .prologue
  .line 1451
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrollAmount(Z)F
    move-result v0
    return v0
.end method

.method protected getOverExpansionPixels()F
  .registers 3
  .prologue
  .line 1456
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getCurrentOverScrolledPixels(Z)F
    move-result v0
    return v0
.end method

.method public getPageWidth()F
  .registers 2
  .prologue
  .line 1759
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    return v0
.end method

.method protected getPeekHeight()F
  .registers 3
  .prologue
  .line 1809
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v0
    if-lez v0, :L1
  .line 1810
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getPeekHeight()I
    move-result v0
    int-to-float v0, v0
  :L0
  .line 1812
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    const v1, 1073951539
    mul-float/2addr v0, v1
    goto :L0
.end method

.method public getRightIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
  .registers 3
  .prologue
  .line 1783
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1784
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getPhoneView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
  :L0
  .line 1783
    return-object v0
  :L1
  .line 1785
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getCameraView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    goto :L0
.end method

.method public getRightPreview()Landroid/view/View;
  .registers 3
  .prologue
  .line 1797
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 1798
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getPhonePreview()Landroid/view/View;
    move-result-object v0
  :L0
  .line 1797
    return-object v0
  :L1
  .line 1799
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getCameraPreview()Landroid/view/View;
    move-result-object v0
    goto :L0
.end method

.method protected hasConflictingGestures()Z
  .registers 2
  .prologue
  .line 732
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public instantExpand()V
  .registers 2
  .prologue
  .line 1578
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->instantExpand()V
  .line 1579
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setListening(Z)V
  .line 1580
    return-void
.end method

.method protected isClearAllVisible()Z
  .registers 2
  .prologue
  .line 1833
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isDismissViewVisible()Z
    move-result v0
    return v0
.end method

.method public isDozing()Z
  .registers 2
  .prologue
  .line 1916
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozing:Z
    return v0
.end method

.method protected isInContentBounds(FF)Z
  .registers 6
  .prologue
  .line 591
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getY()F
    move-result v0
    sub-float v0, p2, v0
  .line 592
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getX()F
    move-result v1
  .line 593
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isInContentBounds(F)Z
    move-result v0
    if-eqz v0, :L1
    cmpg-float v0, v1, p1
    if-gez v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 594
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getWidth()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, v1
    cmpg-float v0, p1, v0
    if-gez v0, :L1
    const/4 v0, 1
  :L0
  .line 593
    return v0
  :L1
  .line 594
    const/4 v0, 0
    goto :L0
.end method

.method public isLaunchTransitionFinished()Z
  .registers 2
  .prologue
  .line 1872
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionFinished:Z
    return v0
.end method

.method public isLaunchTransitionRunning()Z
  .registers 2
  .prologue
  .line 1876
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionRunning:Z
    return v0
.end method

.method public isQsDetailShowing()Z
  .registers 2
  .prologue
  .line 1859
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->isShowingDetail()Z
    move-result v0
    return v0
.end method

.method public isQsExpanded()Z
  .registers 2
  .prologue
  .line 1855
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    return v0
.end method

.method protected isScrolledToBottom()Z
  .registers 3
  .prologue
    const/4 v0, 1
  .line 1306
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isInSettings()Z
    move-result v1
    if-nez v1, :L2
  .line 1307
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v1
    if-eq v1, v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1308
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->isScrolledToBottom()Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 1310
    return v0
  :L1
  .line 1308
    const/4 v0, 0
    goto :L0
  :L2
  .line 1310
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->isScrolledToBottom()Z
    move-result v0
    goto :L0
.end method

.method protected isTrackingBlocked()Z
  .registers 2
  .prologue
  .line 1843
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mConflictingQsExpansionGesture:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method protected loadDimens()V
  .registers 4
  .prologue
  .line 239
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->loadDimens()V
  .line 240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notifications_top_padding:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationTopPadding:I
  .line 242
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v1
    const v2, 1053609165
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
  .line 243
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->status_bar_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarMinHeight:I
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_peek_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPeekHeight:I
  .line 247
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->header_notifications_collide_distance:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationsHeaderCollideDistance:I
  .line 248
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->unlock_move_distance:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockMoveDistance:I
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockPositionAlgorithm:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->loadDimens(Landroid/content/res/Resources;)V
  .line 251
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_scrim_wait_distance:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationScrimWaitDistance:I
  .line 252
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_falsing_threshold:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFalsingThreshold:I
  .line 254
    return-void
.end method

.method public notifyVisibleChildrenChanged()V
  .registers 3
  .prologue
  .line 1847
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v0
    if-eqz v0, :L1
  .line 1848
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mReserveNotificationSpace:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 1852
    return-void
  :L1
  .line 1850
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mReserveNotificationSpace:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
.end method

.method public onAnimationToSideEnded()V
  .registers 2
  .prologue
  .line 1705
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionRunning:Z
  .line 1706
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionFinished:Z
  .line 1707
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLaunchAnimationEndRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 1708
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLaunchAnimationEndRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 1709
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLaunchAnimationEndRunnable:Ljava/lang/Runnable;
  :L0
  .line 1711
    return-void
.end method

.method public onAnimationToSideStarted(ZFF)V
  .registers 8
  .prologue
    const/4 v0, 1
  .line 1684
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L2
  :L0
  .line 1685
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionRunning:Z
  .line 1686
    const/4 v1, 0
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLaunchAnimationEndRunnable:Ljava/lang/Runnable;
  .line 1687
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getDisplayDensity()F
    move-result v1
  .line 1688
    div-float v2, p2, v1
    float-to-int v2, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 1689
    div-float v1, p3, v1
    float-to-int v1, v1
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
  .line 1690
    if-eqz p1, :L4
  .line 1691
    const/4 v3, 2
    invoke-static { v3, v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/EventLogTags;->writeSysuiLockscreenGesture(III)V
  .line 1693
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->launchPhone()V
  :L1
  .line 1699
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->startLaunchTransitionTimeout()V
  .line 1700
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mBlockTouches:Z
  .line 1701
    return-void
  :L2
  .line 1684
    if-nez p1, :L3
    move p1, v0
    goto :L0
  :L3
    const/4 p1, 0
    goto :L0
  :L4
  .line 1695
    const/4 v3, 3
    invoke-static { v3, v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/EventLogTags;->writeSysuiLockscreenGesture(III)V
  .line 1697
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;->startSecureCameraLaunch()V
    goto :L1
.end method

.method public onAttachedToWindow()V
  .registers 2
  .prologue
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;->create()V
  .line 325
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 1672
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    if-ne p1, v0, :L0
  .line 1673
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 1674
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L1
  .line 1675
    const/4 v0, 0
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZ)V
  :L0
  .line 1680
    return-void
  :L1
  .line 1676
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v0, :L0
  .line 1677
    const/4 v0, 1
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZ)V
    goto :L0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 3
  .prologue
  .line 1658
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 1659
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->onConfigurationChanged()V
  .line 1660
    return-void
.end method

.method public onDetachedFromWindow()V
  .registers 2
  .prologue
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;->destroy()V
  .line 330
    return-void
.end method

.method protected onEdgeClicked(Z)V
  .registers 5
  .prologue
    const/4 v0, 1
  .line 1715
    if-eqz p1, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getRightIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->getVisibility()I
    move-result v1
    if-nez v1, :L2
  :L0
    if-nez p1, :L1
  .line 1716
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLeftIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->getVisibility()I
    move-result v1
    if-nez v1, :L2
  :L1
  .line 1717
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->isDozing()Z
    move-result v1
    if-eqz v1, :L3
  :L2
  .line 1734
    return-void
  :L3
  .line 1720
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHintAnimationRunning:Z
  .line 1721
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$16;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v1, p1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->startHintAnimation(ZLjava/lang/Runnable;)V
  .line 1728
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getLayoutDirection()I
    move-result v1
    if-ne v1, v0, :L5
  :L4
  .line 1729
    if-eqz p1, :L7
  .line 1730
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onPhoneHintStarted()V
    goto :L2
  :L5
  .line 1728
    if-nez p1, :L6
    move p1, v0
    goto :L4
  :L6
    const/4 p1, 0
    goto :L4
  :L7
  .line 1732
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onCameraHintStarted()V
    goto :L2
.end method

.method public onEmptySpaceClicked(FF)V
  .registers 3
  .prologue
  .line 1955
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onEmptySpaceClick(F)Z
  .line 1956
    return-void
.end method

.method protected onExpandingFinished()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 1557
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onExpandingFinished()V
  .line 1558
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onExpansionStopped()V
  .line 1559
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
  .line 1560
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollYOverride:I
  .line 1561
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mExpandedHeight:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L1
  .line 1562
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setListening(Z)V
  :L0
  .line 1566
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
  .line 1567
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTwoFingerQsExpandPossible:Z
  .line 1568
    return-void
  :L1
  .line 1564
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setListening(Z)V
    goto :L0
.end method

.method protected onExpandingStarted()V
  .registers 2
  .prologue
  .line 1546
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onExpandingStarted()V
  .line 1547
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->onExpansionStarted()V
  .line 1548
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
  .line 1549
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandedWhenExpandingStarted:Z
  .line 1550
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L0
  .line 1551
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  :L0
  .line 1553
    return-void
.end method

.method protected onFinishInflate()V
  .registers 4
  .prologue
  .line 191
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onFinishInflate()V
  .line 192
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->header:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 194
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->keyguard_header:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
  .line 195
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->keyguard_status_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
  .line 196
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->quick_settings_container:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
  .line 197
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->quick_settings_panel:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
  .line 198
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->clock_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockView:Landroid/widget/TextView;
  .line 199
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->scroll_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->setListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView$Listener;)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->setFocusable(Z)V
  .line 202
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->reserve_notification_space:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mReserveNotificationSpace:Landroid/view/View;
  .line 203
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->notification_container_parent:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationContainerParent:Landroid/view/View;
  .line 204
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->notification_stack_scroller:I
  .line 205
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverscrollTopChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnOverscrollTopChangedListener;)V
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOnEmptySpaceClickListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$OnEmptySpaceClickListener;)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setScrollView(Landroid/view/ViewGroup;)V
  .line 210
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563661
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 212
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563663
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563662
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozeAnimationInterpolator:Landroid/view/animation/Interpolator;
  .line 216
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->keyguard_bottom_area:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
  .line 217
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->qs_navbar_scrim:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsNavbarScrim:Landroid/view/View;
  .line 218
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper$Callback;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
  .line 219
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
  .line 220
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 235
    return-void
.end method

.method public onHeightChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 3
  .prologue
  .line 1638
    if-nez p1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L1
  :L0
  .line 1642
    return-void
  :L1
  .line 1641
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
    goto :L0
.end method

.method protected onHeightUpdated(F)V
  .registers 6
  .prologue
  .line 1339
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandedWhenExpandingStarted:Z
    if-eqz v0, :L1
  :L0
  .line 1340
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->positionClockAndNotifications()V
  :L1
  .line 1342
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
    if-nez v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionFromOverscroll:Z
    if-nez v0, :L4
  :L2
  .line 1345
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L5
  .line 1348
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getMaxPanelHeight()I
    move-result v0
    int-to-float v0, v0
    div-float v0, p1, v0
  :L3
  .line 1359
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v1, v1
  .line 1360
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getTempQsMaxExpansion()I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    sub-int/2addr v2, v3
    int-to-float v2, v2
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
  .line 1359
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  :L4
  .line 1362
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setStackHeight(F)V
  .line 1363
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateHeader()V
  .line 1364
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateUnlockIcon()V
  .line 1365
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateNotificationTranslucency()V
  .line 1369
    return-void
  :L5
  .line 1353
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getIntrinsicPadding()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
  .line 1354
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getMinStackHeight()I
    move-result v1
    add-int/2addr v0, v1
    int-to-float v0, v0
  .line 1355
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->calculatePanelHeightQsExpanded()I
    move-result v1
    int-to-float v1, v1
  .line 1356
    sub-float v2, p1, v0
    sub-float v0, v1, v0
    div-float v0, v2, v0
    goto :L3
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 508
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mBlockTouches:Z
    if-eqz v0, :L1
    move v2, v1
  :L0
  .line 586
    return v2
  :L1
  .line 511
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->resetDownStates(Landroid/view/MotionEvent;)V
  .line 512
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 513
    if-gez v0, :L2
  .line 515
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    move v0, v1
  :L2
  .line 517
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v3
  .line 518
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
  .line 520
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
    packed-switch v4, :L15
  :L3
  .line 586
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    goto :L0
  :L4
  .line 522
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
  .line 523
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 524
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  .line 525
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->initVelocityTracker()V
  .line 526
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 527
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    const/4 v4, 0
    invoke-direct { p0, v0, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->shouldQuickSettingsIntercept(FFF)Z
    move-result v0
    if-eqz v0, :L5
  .line 528
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L5
  .line 530
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L3
  .line 531
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 532
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 533
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 534
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
  .line 535
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
    goto :L3
  :L6
  .line 539
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
  .line 540
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
    if-ne v3, v0, :L3
  .line 542
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v3
    if-eq v3, v0, :L8
  :L7
  .line 543
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTrackingPointer:I
  .line 544
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  .line 545
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    goto :L3
  :L8
    move v1, v2
  .line 542
    goto :L7
  :L9
  .line 550
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
    sub-float v4, v0, v4
  .line 551
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 552
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
    if-eqz v5, :L10
  .line 557
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
    add-float/2addr v0, v4
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 558
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 559
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
    goto/16 :L0
  :L10
  .line 562
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTouchSlop:I
    int-to-float v6, v6
    cmpl-float v5, v5, v6
    if-lez v5, :L3
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
    sub-float v6, v3, v6
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v5, v5, v6
    if-lez v5, :L3
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 563
    invoke-direct { p0, v5, v6, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->shouldQuickSettingsIntercept(FFF)Z
    move-result v4
    if-eqz v4, :L3
  .line 564
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 565
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 566
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 567
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 568
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  .line 569
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
  .line 570
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->removeLongPressCallback()V
    goto/16 :L0
  :L11
  .line 577
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->trackMovement(Landroid/view/MotionEvent;)V
  .line 578
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
    if-eqz v0, :L13
  .line 580
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v3, 3
    if-ne v0, v3, :L14
  :L12
  .line 579
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingQsWithCurrentVelocity(Z)V
  .line 581
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  :L13
  .line 583
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
    goto/16 :L3
  :L14
    move v2, v1
  .line 580
    goto :L12
  .line 520
  :L15
  .packed-switch 0
    :L4
    :L11
    :L9
    :L11
    :L3
    :L3
    :L6
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 10
  .prologue
    const/4 v1, 0
  .line 284
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onLayout(ZIIII)V
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setPivotX(F)V
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    const v2, 1051770880
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mClockView:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getTextSize()F
    move-result v3
    mul-float/2addr v2, v3
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->setPivotY(F)V
  .line 291
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
  .line 292
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-eqz v0, :L3
    move v0, v1
  :L0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getExpandedHeight()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getDesiredHeight()I
    move-result v3
    add-int/2addr v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
  .line 294
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->positionClockAndNotifications()V
  .line 295
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
    if-eqz v0, :L4
  .line 296
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
  .line 297
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestScrollerTopPaddingUpdate(Z)V
  .line 298
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  .line 301
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    if-eq v0, v2, :L1
  .line 302
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->startQsSizeChangeAnimation(II)V
  :L1
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedHeight()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setStackHeight(F)V
  .line 308
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateHeader()V
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
  .line 310
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getCollapsedHeight()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPeekHeight:I
    add-int/2addr v1, v2
  .line 309
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->updateIsSmallScreen(I)V
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsSizeChangeAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L2
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsContainer:Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getDesiredHeight()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->setHeightOverride(I)V
  :L2
  .line 320
    return-void
  :L3
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getCollapsedHeight()I
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsPeekHeight:I
    add-int/2addr v0, v3
    goto :L0
  :L4
  .line 304
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v0, :L1
  .line 305
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastOverscroll:F
    add-float/2addr v0, v1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
    goto :L1
.end method

.method public onOverscrollTopChanged(FZ)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
    const/4 v4, 0
  .line 818
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->cancelAnimation()V
  .line 819
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-nez v0, :L7
    move v0, v4
  :L0
  .line 822
    const/high16 v3, 0x3f800000
    cmpl-float v3, v0, v3
    if-ltz v3, :L4
    move v3, v0
  :L1
  .line 823
    cmpl-float v0, v3, v4
    if-eqz v0, :L5
    if-eqz p2, :L5
    move v0, v1
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStackScrollerOverscrolling:Z
  .line 824
    cmpl-float v0, v3, v4
    if-eqz v0, :L6
  :L3
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionFromOverscroll:Z
  .line 825
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastOverscroll:F
  .line 826
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateQsState()V
  .line 827
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMinExpansionHeight:I
    int-to-float v0, v0
    add-float/2addr v0, v3
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  .line 828
    return-void
  :L4
    move v3, v4
  .line 822
    goto :L1
  :L5
    move v0, v2
  .line 823
    goto :L2
  :L6
    move v1, v2
  .line 824
    goto :L3
  :L7
    move v0, p1
    goto :L0
.end method

.method public onOverscrolled(FFI)V
  .registers 5
  .prologue
  .line 806
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIntercepting:Z
    if-eqz v0, :L0
    const/high16 v0, 0xbf800000
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->shouldQuickSettingsIntercept(FFF)Z
    move-result v0
    if-eqz v0, :L0
  .line 808
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 809
    invoke-direct { p0, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted(I)V
  .line 810
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 811
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastTouchY:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 812
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLastTouchX:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  :L0
  .line 814
    return-void
.end method

.method public onReset(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 2
  .prologue
  .line 1646
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
  .registers 3
  .prologue
  .line 1664
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mOldLayoutDirection:I
    if-eq p1, v0, :L0
  .line 1665
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->onRtlPropertiesChanged()V
  .line 1666
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mOldLayoutDirection:I
  :L0
  .line 1668
    return-void
.end method

.method public onScreenTurnedOn()V
  .registers 2
  .prologue
  .line 1950
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusView:Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->refreshTime()V
  .line 1951
    return-void
.end method

.method public onScrollChanged()V
  .registers 2
  .prologue
  .line 1650
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-eqz v0, :L0
  .line 1651
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestScrollerTopPaddingUpdate(Z)V
  .line 1652
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  :L0
  .line 1654
    return-void
.end method

.method public onSwipingStarted()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 1764
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mSecureCameraLaunchManager:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/SecureCameraLaunchManager;->onSwipingStarted()V
  .line 1765
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestDisallowInterceptTouchEvent(Z)V
  .line 1766
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mOnlyAffordanceInThisMotion:Z
  .line 1767
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v0, 0
    const/4 v4, 0
    const/4 v1, 1
  .line 642
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mBlockTouches:Z
    if-eqz v2, :L1
  :L0
  .line 694
    return v0
  :L1
  .line 645
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->resetDownStates(Landroid/view/MotionEvent;)V
  .line 646
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsExpanding:Z
    if-eqz v2, :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHintAnimationRunning:Z
    if-eqz v2, :L3
  :L2
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 648
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v2
    if-eqz v2, :L3
  .line 649
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L3
  .line 651
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mOnlyAffordanceInThisMotion:Z
    if-eqz v2, :L4
    move v0, v1
  .line 652
    goto :L0
  :L4
  .line 654
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    if-nez v2, :L5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getExpandedFraction()F
    move-result v2
    const/high16 v3, 0x3f800000
    cmpl-float v2, v2, v3
    if-nez v2, :L5
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 655
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v2
    if-eq v2, v1, :L5
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpanded:Z
    if-nez v2, :L5
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v2, :L5
  .line 659
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
  .line 660
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mConflictingQsExpansionGesture:Z
  .line 661
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsExpansionStarted()V
  .line 662
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialHeightOnTouch:F
  .line 663
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchY:F
  .line 664
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mInitialTouchX:F
  :L5
  .line 666
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mExpandedHeight:F
    cmpl-float v2, v2, v4
    if-eqz v2, :L6
  .line 667
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->handleQsDown(Landroid/view/MotionEvent;)V
  :L6
  .line 669
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-nez v2, :L7
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsTracking:Z
    if-eqz v2, :L7
  .line 670
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->onQsTouch(Landroid/view/MotionEvent;)V
  .line 671
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mConflictingQsExpansionGesture:Z
    if-nez v2, :L7
    move v0, v1
  .line 672
    goto :L0
  :L7
  .line 675
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    const/4 v3, 3
    if-eq v2, v3, :L8
  .line 676
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    if-ne v2, v1, :L9
  :L8
  .line 677
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mConflictingQsExpansionGesture:Z
  :L9
  .line 679
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L10
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mExpandedHeight:F
    cmpl-float v0, v0, v4
    if-nez v0, :L10
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v0, :L10
  .line 681
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTwoFingerQsExpandPossible:Z
  :L10
  .line 683
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mTwoFingerQsExpandPossible:Z
    if-eqz v0, :L11
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v2, 5
    if-ne v0, v2, :L11
  .line 684
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    const/4 v2, 2
    if-ne v0, v2, :L11
  .line 685
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarMinHeight:I
    int-to-float v2, v2
    cmpg-float v0, v0, v2
    if-gez v0, :L11
  .line 686
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
  .line 687
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  .line 691
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setListening(Z)V
  :L11
  .line 693
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move v0, v1
  .line 694
    goto/16 :L0
.end method

.method protected onTrackingStarted()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 1602
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStarted()V
  .line 1603
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsFullyExpanded:Z
    if-eqz v0, :L0
  .line 1604
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
  :L0
  .line 1606
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-eq v0, v1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1607
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L2
  :L1
  .line 1608
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->animateHideLeftRightIcon()V
  :L2
  .line 1610
    return-void
.end method

.method protected onTrackingStopped(Z)V
  .registers 10
  .prologue
    const-wide/16 v4, 100
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 1
  .line 1614
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->onTrackingStopped(Z)V
  .line 1615
    if-eqz p1, :L0
  .line 1616
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, v2, v3, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrolledPixels(FZZ)V
  :L0
  .line 1619
    if-eqz p1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-eq v0, v3, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1620
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-ne v0, v1, :L2
  :L1
  .line 1621
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHintAnimationRunning:Z
    if-nez v0, :L2
  .line 1622
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->reset(Z)V
  :L2
  .line 1625
    if-nez p1, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-eq v0, v3, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 1626
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-ne v0, v1, :L4
  :L3
  .line 1627
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getLockIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v1
  .line 1628
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    const/4 v7, 0
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 1629
    const/high16 v2, 0x40000000
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mFastOutLinearInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
  :L4
  .line 1631
    return-void
.end method

.method public openQs()V
  .registers 2
  .prologue
  .line 473
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->cancelAnimation()V
  .line 474
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
    if-eqz v0, :L0
  .line 475
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsMaxExpansionHeight:I
    int-to-float v0, v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsExpansion(F)V
  :L0
  .line 477
    return-void
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 3
  .prologue
  .line 609
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->isHandlingTouchEvent()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 613
    return-void
  :L1
  .line 612
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->requestDisallowInterceptTouchEvent(Z)V
    goto :L0
.end method

.method public resetViews()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 445
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mIsLaunchTransitionFinished:Z
  .line 446
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mBlockTouches:Z
  .line 447
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUnlockIconActive:Z
  .line 448
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mAfforanceHelper:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardAffordanceHelper;->reset(Z)V
  .line 449
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->closeQs()V
  .line 450
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->dismissPopups()V
  .line 451
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1, v3, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZZ)V
  .line 453
    return-void
.end method

.method public setBarState(IZZ)V
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 876
    if-eq p1, v0, :L0
    const/4 v2, 2
    if-ne p1, v2, :L4
  :L0
  .line 878
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
    if-nez v2, :L1
    if-eqz v0, :L1
  .line 879
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionHeight:F
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setQsTranslation(F)V
  .line 880
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setTranslationY(F)V
  :L1
  .line 882
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setKeyguardStatusViewVisibility(IZZ)V
  .line 883
    invoke-direct { p0, p1, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->setKeyguardBottomAreaVisibility(IZ)V
  .line 884
    if-eqz p3, :L5
  .line 885
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->animateKeyguardStatusBarOut()V
  :L2
  .line 890
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBarState:I
  .line 891
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardShowing:Z
  .line 892
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateQsState()V
  .line 893
    if-eqz p3, :L3
  .line 894
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->animateHeaderSlidingIn()V
  :L3
  .line 896
    return-void
  :L4
    move v0, v1
  .line 876
    goto :L0
  :L5
  .line 887
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    const/high16 v3, 0x3f800000
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setAlpha(F)V
  .line 888
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    if-eqz v0, :L7
  :L6
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setVisibility(I)V
    goto :L2
  :L7
    const/4 v1, 4
    goto :L6
.end method

.method public setDozing(ZZ)V
  .registers 6
  .prologue
    const/4 v2, 4
    const/4 v1, 0
  .line 1899
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozing:Z
    if-ne p1, v0, :L1
  :L0
  .line 1912
    return-void
  :L1
  .line 1900
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozing:Z
  .line 1901
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mDozing:Z
    if-eqz v0, :L2
  .line 1902
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setVisibility(I)V
  .line 1903
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setVisibility(I)V
    goto :L0
  :L2
  .line 1905
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->setVisibility(I)V
  .line 1906
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->setVisibility(I)V
  .line 1907
    if-eqz p2, :L0
  .line 1908
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->animateKeyguardStatusBarIn()V
  .line 1909
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->startFinishDozeAnimation()V
    goto :L0
.end method

.method public setEmptyDragAmount(F)V
  .registers 5
  .prologue
    const v0, 1053609165
  .line 1884
    const v1, 1061997773
  .line 1885
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getNotGoneChildCount()I
    move-result v2
    if-lez v2, :L1
  :L0
  .line 1890
    mul-float/2addr v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mEmptyDragAmount:F
  .line 1891
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->positionClockAndNotifications()V
  .line 1892
    return-void
  :L1
  .line 1887
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->hasActiveNotifications()Z
    move-result v2
    if-eqz v2, :L0
    move v0, v1
    goto :L0
.end method

.method public setKeyguardUserSwitcher(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;)V
  .registers 2
  .prologue
  .line 1939
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mKeyguardUserSwitcher:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/KeyguardUserSwitcher;
  .line 1940
    return-void
.end method

.method public setLaunchTransitionEndRunnable(Ljava/lang/Runnable;)V
  .registers 2
  .prologue
  .line 1880
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mLaunchAnimationEndRunnable:Ljava/lang/Runnable;
  .line 1881
    return-void
.end method

.method protected setOverExpansion(FZ)V
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 1
  .line 1584
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mConflictingQsExpansionGesture:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpandImmediate:Z
    if-eqz v0, :L1
  :L0
  .line 1598
    return-void
  :L1
  .line 1587
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->getBarState()I
    move-result v0
    if-eq v0, v2, :L0
  .line 1588
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
  .line 1589
    if-eqz p2, :L3
  .line 1590
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrolledPixels(FZZ)V
  :L2
  .line 1596
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOnHeightChangedListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView$OnHeightChangedListener;)V
    goto :L0
  :L3
  .line 1593
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0, p1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setOverScrollAmount(FZZ)V
    goto :L2
.end method

.method public setQsExpansionEnabled(Z)V
  .registers 3
  .prologue
  .line 439
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsExpansionEnabled:Z
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setClickable(Z)V
  .line 441
    return-void
.end method

.method public setQsScrimEnabled(Z)V
  .registers 3
  .prologue
  .line 1931
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsScrimEnabled:Z
    if-eq v0, p1, :L2
    const/4 v0, 1
  :L0
  .line 1932
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mQsScrimEnabled:Z
  .line 1933
    if-eqz v0, :L1
  .line 1934
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateQsState()V
  :L1
  .line 1936
    return-void
  :L2
  .line 1931
    const/4 v0, 0
    goto :L0
.end method

.method public setShadeEmpty(Z)V
  .registers 2
  .prologue
  .line 1920
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mShadeEmpty:Z
  .line 1921
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->updateEmptyShadeView()V
  .line 1922
    return-void
.end method

.method public setStatusBar(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;)V
  .registers 2
  .prologue
  .line 186
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
  .line 187
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .prologue
  .line 1868
    const/4 v0, 1
    return v0
.end method

.method protected startUnlockHintAnimation()V
  .registers 2
  .prologue
  .line 1738
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimation()V
  .line 1739
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getCenterIcon()Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;)V
  .line 1740
    return-void
.end method

.method public updateResources()V
  .registers 5
  .prologue
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_panel_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$integer;->notification_panel_layout_gravity:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v2
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 260
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
    if-eq v3, v1, :L0
  .line 261
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 262
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 263
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mHeader:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mUpdateHeader:Ljava/lang/Runnable;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 268
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
    if-eq v3, v1, :L1
  .line 269
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 270
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 271
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mNotificationStackScroller:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;
  .line 275
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
    if-eq v3, v1, :L2
  .line 276
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I
  .line 277
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 278
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->mScrollView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ObservableScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 280
    return-void
.end method
