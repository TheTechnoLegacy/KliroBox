.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;
  }
.end annotation

.field final static APPWIDGET_HOST_ID:I = 19531

.field public static DEBUG:Z = false

.field private final static ENABLE_MENU_KEY_FILE:Ljava/lang/String; = "/data/local/enable_menu_key"

.field private final static TAG:Ljava/lang/String; = "KeyguardHostView"

.field private final MAX_WIDGETS:I

.field private final mActivityLauncher:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;

.field private mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;

.field private mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

.field private mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

.field private mAppWidgetToShow:I

.field private mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;

.field private final mCameraWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$Callbacks;

.field private mCheckAppWidgetConsistencyOnBootCompleted:Z

.field private mCleanupAppWidgetsOnBootCompleted:Z

.field private mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;

.field protected mDismissAction:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;

.field private mIsVerifyUnlockOnly:Z

.field private mKeyguardSelectorView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mNullCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;

.field private mPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;

.field mPickerHost:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$PickerHost;

.field private mSafeModeEnabled:Z

.field private mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;

.field protected mShowSecurityWhenReturn:Z

.field private mSlidingChallengeLayout:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;

.field mSwitchPageRunnable:Ljava/lang/Runnable;

.field private mTempRect:Landroid/graphics/Rect;

.field private mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;

.field private mUserId:I

.field private mUserSetupCompleted:Z

.field private mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;

.field private mWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$Callbacks;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 58
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 101
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 102
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 105
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 63
    const/4 v0, 5
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->MAX_WIDGETS:I
  .line 72
    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCheckAppWidgetConsistencyOnBootCompleted:Z
  .line 73
    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCleanupAppWidgetsOnBootCompleted:Z
  .line 81
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
  .line 153
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
  .line 284
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$2;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$Callbacks;
  .line 422
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$3;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCameraWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$Callbacks;
  .line 452
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$4;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mActivityLauncher:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
  .line 651
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$6;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSwitchPageRunnable:Ljava/lang/Runnable;
  .line 806
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Invalid:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  .line 808
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$7;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
  .line 930
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$8;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mNullCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
  .line 106
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getCurrentUser()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUserId:I
  .line 108
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 109
    new-instance v0, Landroid/appwidget/AppWidgetHost;
    const/16 v1, 19531
    invoke-direct { v0, p1, v1 }, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
  .line 110
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->cleanupAppWidgetIds()V
  .line 112
    invoke-static { p1 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
  .line 114
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
  .line 116
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSafeModeEnabled()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
  .line 117
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUserSetupCompleted:Z
  .line 118
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
  .registers 2
  .prologue
  .line 54
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCheckAppWidgetConsistencyOnBootCompleted:Z
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)Z
  .registers 2
  .prologue
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCheckAppWidgetConsistencyOnBootCompleted:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
  .registers 2
  .prologue
  .line 54
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCleanupAppWidgetsOnBootCompleted:Z
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)Z
  .registers 2
  .prologue
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCleanupAppWidgetsOnBootCompleted:Z
    return p1
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)V
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showNextSecurityScreenOrFinish(Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->cleanupAppWidgetIds()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->shouldEnableAddWidget()Z
    move-result v0
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    return-object v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mActivityLauncher:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showAppropriateWidgetPage()V
    return-void
.end method

.method private addDefaultStatusWidget(I)V
  .registers 6
  .prologue
  .line 533
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 534
    const-string v1, "keyguard_status_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 535
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->addWidget(Landroid/view/View;I)V
  .line 536
    return-void
.end method

.method private addDefaultWidgets()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 486
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 488
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
    if-nez v1, :L0
  .line 489
    const-string v1, "keyguard_add_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 490
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->addWidget(Landroid/view/View;I)V
  .line 491
    const-string v1, "keyguard_add_widget_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 492
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$5;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 504
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUserSetupCompleted:Z
    if-eqz v0, :L1
  .line 505
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_enable_camera_default_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->bool(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 507
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCameraWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$Callbacks;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mActivityLauncher:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;->create(Landroid/content/Context;Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame$Callbacks;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardActivityLauncher;)Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    move-result-object v0
  .line 508
    if-eqz v0, :L1
  .line 509
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->addWidget(Landroid/view/View;)V
  :L1
  .line 513
    return-void
.end method

.method private addWidget(IIZ)Z
  .registers 7
  .prologue
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v0, p1 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;
    move-result-object v0
  .line 408
    if-eqz v0, :L1
  .line 409
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getAppWidgetHost()Landroid/appwidget/AppWidgetHost;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1, v2, p1, v0 }, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    move-result-object v0
  .line 410
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addWidget(Landroid/appwidget/AppWidgetHostView;I)V
  .line 411
    const/4 v0, 1
  :L0
  .line 418
    return v0
  :L1
  .line 413
    if-eqz p3, :L2
  .line 414
    const-string v0, "KeyguardHostView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "AppWidgetInfo for app widget id "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " was null, deleting"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0, p1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->removeAppWidget(I)Z
  :L2
  .line 418
    const/4 v0, 0
    goto :L0
.end method

.method private addWidgetsFromSettings()V
  .registers 6
  .prologue
  .line 539
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
    if-nez v0, :L0
  .line 543
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getInsertPageIndex()I
    move-result v1
  .line 546
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getAppWidgets()[I
    move-result-object v2
  .line 548
    if-nez v2, :L1
  .line 549
    const-string v0, "KeyguardHostView"
    const-string v1, "Problem reading widgets"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 562
    return-void
  :L1
  .line 551
    array-length v0, v2
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L0
  .line 552
    aget v3, v2, v0
    const/4 v4, -2
    if-ne v3, v4, :L4
  .line 553
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addDefaultStatusWidget(I)V
  :L3
  .line 551
    add-int/lit8 v0, v0, -1
    goto :L2
  :L4
  .line 558
    aget v3, v2, v0
    const/4 v4, 1
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addWidget(IIZ)Z
    goto :L3
.end method

.method private allocateIdForDefaultAppWidget()I
  .catch Ljava/lang/IllegalArgumentException; { :L2 .. :L3 } :L3
  .registers 7
  .prologue
    const/4 v1, 0
  .line 566
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 567
    new-instance v2, Landroid/content/ComponentName;
    const-string v3, "widget_default_package_name"
  .line 568
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "widget_default_class_name"
  .line 569
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v3, v0 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 572
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 588
    return v1
  :L1
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I
    move-result v0
  :L2
  .line 580
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v3, v0, v2 }, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z
    move-result v2
    if-nez v2, :L4
  .line 581
    new-instance v2, Ljava/lang/IllegalArgumentException;
    const-string v3, "not allowed to bind"
    invoke-direct { v2, v3 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v2
  :L3
  .line 583
    move-exception v2
  .line 584
    const-string v3, "KeyguardHostView"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Error when trying to bind default AppWidget: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v3, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 585
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v2, v0 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
    move v0, v1
  :L4
    move v1, v0
  .line 588
    goto :L0
.end method

.method private cleanupAppWidgetIds()V
  .registers 8
  .prologue
    const/4 v0, 0
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->hasBootCompleted()Z
    move-result v1
    if-nez v1, :L1
  .line 124
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCleanupAppWidgetsOnBootCompleted:Z
  :L0
  .line 142
    return-void
  :L1
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getAppWidgets()[I
    move-result-object v1
  .line 133
    new-array v2, v0, [I
  :L2
  .line 134
    array-length v3, v2
    if-ge v0, v3, :L0
  .line 135
    aget v3, v2, v0
  .line 136
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->contains([II)Z
    move-result v4
    if-nez v4, :L3
  .line 137
    const-string v4, "KeyguardHostView"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Found a appWidgetId that's not being used by keyguard, deleting id "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 139
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v4, v3 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  :L3
  .line 134
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method private static contains([II)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 145
    array-length v2, p0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
    aget v3, p0, v1
  .line 146
    if-ne v3, p1, :L2
  .line 147
    const/4 v0, 1
  :L1
  .line 150
    return v0
  :L2
  .line 145
    add-int/lit8 v1, v1, 1
    goto :L0
.end method

.method private findCameraPage()Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
  .registers 3
  .prologue
  .line 736
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L3
  .line 737
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isCameraPage(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 738
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
  :L1
  .line 741
    return-object v0
  :L2
  .line 736
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
  .line 741
    const/4 v0, 0
    goto :L1
.end method

.method private getAppWidgetHost()Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method private getAppropriateWidgetPage(Z)I
  .registers 7
  .prologue
    const/4 v1, 0
  .line 750
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
    if-eqz v0, :L4
  .line 751
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v2
    move v0, v1
  :L0
  .line 752
    if-ge v0, v2, :L3
  .line 753
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->getContentAppWidgetId()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
    if-ne v3, v4, :L2
  :L1
  .line 767
    return v0
  :L2
  .line 752
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 758
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
  :L4
  .line 762
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  .line 763
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isCameraPage(I)Z
    move-result v1
    if-eqz v1, :L5
  .line 764
    add-int/lit8 v0, v0, -1
  :L5
  .line 766
    sget-boolean v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v1, :L1
    const-string v1, "KeyguardHostView"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Show right-most page "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
.end method

.method private getInsertPageIndex()I
  .registers 3
  .prologue
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const-string v1, "keyguard_add_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 523
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->indexOfChild(Landroid/view/View;)I
    move-result v0
  .line 524
    if-gez v0, :L1
  .line 525
    const/4 v0, 0
  :L0
  .line 529
    return v0
  :L1
  .line 527
    add-int/lit8 v0, v0, 1
    goto :L0
.end method

.method private getSecurityMode()Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  .registers 2
  .prologue
  .line 877
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Pattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
  :L0
    return-object v0
  :L1
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    goto :L0
.end method

.method private getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 884
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Pattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    if-ne p1, v0, :L2
  .line 885
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
  .line 886
    if-nez v0, :L0
  .line 887
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "keyguard_pattern_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
  .line 889
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->addView(Landroid/view/View;)V
    move-object v0, v1
  .line 890
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
  .line 891
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->updateSecurityView(Landroid/view/View;)V
    move-object v0, v1
  :L0
  .line 893
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
  :L1
  .line 903
    return-object v0
  :L2
  .line 895
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mKeyguardSelectorView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
  .line 896
    if-nez v0, :L3
  .line 897
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "keyguard_selector_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->layout(Ljava/lang/String;)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
  .line 899
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->addView(Landroid/view/View;)V
    move-object v0, v1
  .line 900
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mKeyguardSelectorView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
  .line 901
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->updateSecurityView(Landroid/view/View;)V
    move-object v0, v1
  :L3
  .line 903
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    goto :L1
.end method

.method private getWidgetPosition(I)I
  .registers 5
  .prologue
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v1
  .line 192
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 193
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->getContent()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getId()I
    move-result v2
    if-ne v2, p1, :L2
  :L1
  .line 197
    return v0
  :L2
  .line 192
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 197
    const/4 v0, -1
    goto :L1
.end method

.method private numWidgets()I
  .registers 5
  .prologue
    const/4 v2, 0
  .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v3
    move v1, v2
    move v0, v2
  :L0
  .line 477
    if-ge v1, v3, :L2
  .line 478
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isWidgetPage(I)Z
    move-result v2
    if-eqz v2, :L1
  .line 479
    add-int/lit8 v0, v0, 1
  :L1
  .line 477
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 482
    return v0
.end method

.method private shouldEnableAddWidget()Z
  .registers 3
  .prologue
  .line 247
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->numWidgets()I
    move-result v0
    const/4 v1, 5
    if-ge v0, v1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUserSetupCompleted:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private showAppropriateWidgetPage()V
  .registers 3
  .prologue
  .line 731
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getAppropriateWidgetPage(Z)I
    move-result v0
  .line 732
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setCurrentPage(I)V
  .line 733
    return-void
.end method

.method private showNextSecurityScreenOrFinish(Z)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 942
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "showNextSecurityScreenOrFinish("
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ")"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v0, v3 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 944
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    if-ne v0, v3, :L6
  .line 945
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityMode()Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    move-result-object v0
  .line 946
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->None:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    if-ne v3, v0, :L4
    move v0, v1
  :L1
  .line 956
    if-eqz v0, :L3
  .line 958
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mDismissAction:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;
    if-eqz v0, :L2
  .line 959
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mDismissAction:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;->onDismiss()Z
    move-result v2
  .line 960
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mDismissAction:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;
  :L2
  .line 962
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v0, :L3
  .line 963
    if-eqz v2, :L8
  .line 964
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->keyguardDonePending()V
  :L3
  .line 970
    return-void
  :L4
  .line 949
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showSecurityScreen(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)V
  :L5
    move v0, v2
    goto :L1
  :L6
  .line 951
    if-eqz p1, :L7
    move v0, v1
  .line 952
    goto :L1
  :L7
  .line 954
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
    goto :L5
  :L8
  .line 966
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->keyguardDone(Z)V
    goto :L3
.end method

.method private showSecurityScreen(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 907
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "showSecurityScreen("
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ")"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 908
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    if-ne p1, v0, :L2
  :L1
  .line 928
    return-void
  :L2
  .line 909
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;->Invalid:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    if-ne v0, v1, :L7
    const/4 v0, 0
    move-object v1, v0
  :L3
  .line 911
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
  .line 912
    if-eqz v1, :L4
  .line 913
    invoke-interface { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onPause()V
  .line 914
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mNullCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    invoke-interface { v1, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->setKeyguardCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;)V
  :L4
  .line 916
    const/4 v1, 2
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onResume(I)V
  .line 917
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->setKeyguardCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;)V
  .line 918
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->needsInput()Z
    move-result v1
  .line 919
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v3, :L5
  .line 920
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v3, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->setNeedsInput(Z)V
  :L5
  .line 922
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->getChildCount()I
    move-result v3
    move v1, v2
  :L6
  .line 923
    if-ge v1, v3, :L8
  .line 924
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v4, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 923
    add-int/lit8 v1, v1, 1
    goto :L6
  :L7
  .line 910
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
    move-object v1, v0
    goto :L3
  :L8
  .line 926
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->indexOfChild(Landroid/view/View;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->setDisplayedChild(I)V
  .line 927
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    goto :L1
.end method

.method private updateSecurityView(Landroid/view/View;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 851
    instance-of v0, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    if-eqz v0, :L2
  .line 852
    check-cast p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
  .line 853
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->setKeyguardCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;)V
  .line 854
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->isBouncing()Z
    move-result v0
    if-eqz v0, :L1
  .line 856
    invoke-interface { p1, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->showBouncer(I)V
  :L0
  .line 863
    return-void
  :L1
  .line 858
    invoke-interface { p1, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->hideBouncer(I)V
    goto :L0
  :L2
  .line 861
    const-string v0, "KeyguardHostView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "View "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " is not a KeyguardSecurityView"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
.end method

.method private updateSecurityViews()V
  .registers 4
  .prologue
  .line 844
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->getChildCount()I
    move-result v1
  .line 845
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 846
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->updateSecurityView(Landroid/view/View;)V
  .line 845
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 848
    return-void
.end method

.method addWidget(Landroid/appwidget/AppWidgetHostView;I)V
  .registers 4
  .prologue
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->addWidget(Landroid/view/View;I)V
  .line 282
    return-void
.end method

.method appWidgetHost()Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 1053
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method public checkAppWidgetConsistency()V
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v0, 0
  .line 593
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->hasBootCompleted()Z
    move-result v1
    if-nez v1, :L1
  .line 594
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCheckAppWidgetConsistencyOnBootCompleted:Z
  :L0
  .line 649
    return-void
  :L1
  .line 597
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v3
    move v1, v0
  :L2
  .line 599
    if-ge v1, v3, :L7
  .line 600
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v4, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->isWidgetPage(I)Z
    move-result v4
    if-eqz v4, :L6
    move v1, v2
  :L3
  .line 605
    if-nez v1, :L0
  .line 606
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getInsertPageIndex()I
    move-result v1
  .line 611
    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
    if-nez v3, :L4
  .line 613
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->allocateIdForDefaultAppWidget()I
    move-result v3
  .line 614
    if-eqz v3, :L4
  .line 615
    invoke-direct { p0, v3, v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addWidget(IIZ)Z
    move-result v0
  :L4
  .line 639
    if-nez v0, :L5
  .line 640
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addDefaultStatusWidget(I)V
  :L5
  .line 644
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSafeModeEnabled:Z
    if-nez v0, :L0
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .line 646
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 645
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->onAddView(Landroid/view/View;I)V
    goto :L0
  :L6
  .line 599
    add-int/lit8 v1, v1, 1
    goto :L2
  :L7
    move v1, v0
    goto :L3
.end method

.method public cleanUp()V
  .registers 4
  .prologue
  .line 1025
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getChildCount()I
    move-result v1
  .line 1026
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 1027
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v2
  .line 1028
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->removeAllViews()V
  .line 1026
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 1030
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onPause()V
  .line 1031
    return-void
.end method

.method public clearAppWidgetToShow()V
  .registers 2
  .prologue
  .line 391
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
  .line 392
    return-void
.end method

.method public dismiss()V
  .registers 2
  .prologue
  .line 1042
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showNextSecurityScreenOrFinish(Z)V
  .line 1043
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 184
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->keyguardDoneDrawing()V
  :L0
  .line 188
    return-void
.end method

.method public getUserActivityTimeout()J
  .registers 3
  .prologue
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    if-eqz v0, :L1
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getUserActivityTimeout()J
    move-result-wide v0
  :L0
  .line 341
    return-wide v0
  :L1
    const-wide/16 v0, -1
    goto :L0
.end method

.method public goToWidget(I)V
  .registers 3
  .prologue
  .line 789
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
  .line 790
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 791
    return-void
.end method

.method public handleBackKey()Z
  .registers 2
  .prologue
  .line 1038
    const/4 v0, 0
    return v0
.end method

.method public handleMenuKey()Z
  .registers 2
  .prologue
  .line 1034
    const/4 v0, 0
    return v0
.end method

.method isMusicPage(I)Z
  .registers 3
  .prologue
  .line 745
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 264
    invoke-super { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onAttachedToWindow()V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->startListening()V
  .line 266
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->registerCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 267
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 271
    invoke-super { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onDetachedFromWindow()V
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->stopListening()V
  .line 273
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->removeCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 274
    return-void
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 204
    const-string v0, "keyguard_widget_pager_delete_target"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 205
    const-string v0, "app_widget_container"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setVisibility(I)V
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mWidgetCallbacks:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$Callbacks;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setCallbacks(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$Callbacks;)V
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setDeleteDropTarget(Landroid/view/View;)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/high16 v1, 0x3f000000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setMinScale(F)V
  .line 211
    const-string v0, "sliding_layout"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    if-eqz v0, :L0
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->setOnChallengeScrolledListener(Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$OnChallengeScrolledListener;)V
  :L0
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setViewStateManager(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;)V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 219
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->setOnBouncerStateChangedListener(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;)V
  .line 220
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->getBouncerAnimationDuration()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setBouncerAnimationDuration(I)V
  .line 221
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->setPagedView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;)V
  .line 222
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->setChallengeLayout(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;)V
  .line 223
    const-string v0, "view_flipper"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
  .line 224
    const-string v0, "keyguard_selector_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mKeyguardSelectorView:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSelectorView;
  .line 225
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->setSecurityViewContainer(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;)V
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getContext()Landroid/content/Context;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-nez v0, :L1
  .line 228
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSystemUiVisibility()I
    move-result v0
    const/high16 v1, 0x10000
    or-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->setSystemUiVisibility(I)V
  :L1
  .line 231
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addDefaultWidgets()V
  .line 233
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->addWidgetsFromSettings()V
  .line 234
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->shouldEnableAddWidget()Z
    move-result v0
    if-nez v0, :L2
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setAddWidgetEnabled(Z)V
  :L2
  .line 237
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->checkAppWidgetConsistency()V
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->showUsabilityHints()V
  .line 242
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
  .line 243
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->updateSecurityViews()V
  .line 244
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .prologue
  .line 703
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    const-string v1, "onRestoreInstanceState"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 704
    instance-of v0, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;
    if-nez v0, :L2
  .line 705
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  :L1
  .line 713
    return-void
  :L2
  .line 708
    check-cast p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;
  .line 709
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 710
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    iget v1, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->transportState:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->setTransportState(I)V
  .line 711
    iget v0, p1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
  .line 712
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->post(Ljava/lang/Runnable;)Z
    goto :L1
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .prologue
  .line 693
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    const-string v1, "onSaveInstanceState"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 694
    invoke-super { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 695
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 696
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->getTransportState()I
    move-result v0
    iput v0, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->transportState:I
  .line 697
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetToShow:I
    iput v0, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SavedState;->appWidgetToShow:I
  .line 698
    return-object v1
.end method

.method public onScreenTurnedOff()V
  .registers 3
  .prologue
  .line 995
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    const-string v1, "screen off"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 996
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->clearAppWidgetToShow()V
  .line 997
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->checkAppWidgetConsistency()V
  .line 998
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
  .line 999
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onPause()V
  .line 1000
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findCameraPage()Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;
    move-result-object v0
  .line 1001
    if-eqz v0, :L1
  .line 1002
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/CameraWidgetFrame;->onScreenTurnedOff()V
  :L1
  .line 1004
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->clearFocus()V
  .line 1005
    return-void
.end method

.method public onScreenTurnedOn()V
  .registers 3
  .prologue
  .line 983
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    const-string v1, "screen on"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 984
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
  .line 985
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityView(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityView;->onResume(I)V
  .line 986
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->requestLayout()V
  .line 987
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    if-eqz v0, :L1
  .line 988
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->showUsabilityHints()V
  :L1
  .line 990
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->requestFocus()Z
  .line 991
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 173
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  .line 174
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 175
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 176
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    invoke-virtual { p1, v2, v3 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 177
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSecurityViewContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityViewFlipper;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    if-nez v2, :L0
    if-eqz v1, :L1
  :L0
    const/4 v0, 1
  :L1
  .line 178
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    neg-int v1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    neg-int v2, v2
    int-to-float v2, v2
    invoke-virtual { p1, v1, v2 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 179
    return v0
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 2
  .prologue
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->onUserActivityTimeoutChanged()V
  :L0
  .line 332
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 5
  .prologue
  .line 717
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewBase;->onWindowFocusChanged(Z)V
  .line 718
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L1
    const-string v1, "KeyguardHostView"
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Window is "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    if-eqz p1, :L4
    const-string v0, "focused"
  :L0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 719
    if-eqz p1, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mShowSecurityWhenReturn:Z
    if-eqz v0, :L3
  .line 720
    const-string v0, "sliding_layout"
  .line 721
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
  .line 722
    if-eqz v0, :L2
  .line 723
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->setHandleAlpha(F)V
  .line 724
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->showChallenge(Z)V
  :L2
  .line 726
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mShowSecurityWhenReturn:Z
  :L3
  .line 728
    return-void
  :L4
  .line 718
    const-string v0, "unfocused"
    goto :L0
.end method

.method public reset()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 974
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mIsVerifyUnlockOnly:Z
  .line 975
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mAppWidgetContainer:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/4 v1, -2
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getWidgetPosition(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->setCurrentPage(I)V
  .line 976
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
  .line 977
    return-void
.end method

.method setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 2
  .prologue
  .line 866
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 867
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->updateSecurityViews()V
  .line 868
    return-void
.end method

.method protected setOnDismissAction(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;)V
  .registers 2
  .prologue
  .line 379
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mDismissAction:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$OnDismissAction;
  .line 380
    return-void
.end method

.method public show()V
  .registers 2
  .prologue
  .line 1009
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showPrimarySecurityScreen(Z)V
  .line 1010
    return-void
.end method

.method showPrimarySecurityScreen(Z)V
  .registers 5
  .prologue
  .line 871
    sget-boolean v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "showPrimarySecurityScreen(turningOff="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ")"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 872
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getSecurityMode()Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->showSecurityScreen(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$SecurityMode;)V
  .line 873
    return-void
.end method

.method public userActivity()V
  .registers 2
  .prologue
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mViewMediatorCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewMediator$ViewMediatorCallback;->userActivity()V
  :L0
  .line 326
    return-void
.end method

.method public verifyUnlock()V
  .registers 3
  .prologue
  .line 1018
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;->dismiss(Z)V
  .line 1019
    return-void
.end method

.method public wakeWhenReadyTq(I)V
  .registers 2
  .prologue
  .line 1014
    return-void
.end method
