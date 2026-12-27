.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;
  }
.end annotation

.field final static APPWIDGET_HOST_ID:I = 19531

.field public static DEBUG:Z = false

.field private final static ENABLE_MENU_KEY_FILE:Ljava/lang/String; = "/data/local/enable_menu_key"

.field private final static TAG:Ljava/lang/String; = "KeyguardHostView44"

.field private final MAX_WIDGETS:I

.field private final mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;

.field private mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;

.field private mAppWidgetHost:Landroid/appwidget/AppWidgetHost;

.field private mAppWidgetManager:Landroid/appwidget/AppWidgetManager;

.field private mAppWidgetToShow:I

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;

.field private final mCameraWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;

.field private mCheckAppWidgetConsistencyOnBootCompleted:Z

.field private mCleanupAppWidgetsOnBootCompleted:Z

.field private mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;

.field protected mDismissAction:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;

.field private mIsVerifyUnlockOnly:Z

.field private mKeyguardSelectorView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mNullCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;

.field private mPatternView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;

.field mPickerHost:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$PickerHost;

.field private mSafeModeEnabled:Z

.field private mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;

.field protected mShowSecurityWhenReturn:Z

.field private mSlidingChallengeLayout:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;

.field mSwitchPageRunnable:Ljava/lang/Runnable;

.field private mTempRect:Landroid/graphics/Rect;

.field private mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mUserId:I

.field private mUserSetupCompleted:Z

.field private mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;

.field private mWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 58
    const/4 v0, 0
    sput-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 101
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 102
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 105
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 63
    const/4 v0, 5
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->MAX_WIDGETS:I
  .line 72
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCheckAppWidgetConsistencyOnBootCompleted:Z
  .line 73
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCleanupAppWidgetsOnBootCompleted:Z
  .line 81
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
  .line 154
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 285
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
  .line 423
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCameraWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
  .line 453
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .line 652
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$6;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSwitchPageRunnable:Ljava/lang/Runnable;
  .line 807
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Invalid:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  .line 809
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$7;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .line 931
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$8;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mNullCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .line 106
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getCurrentUser()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUserId:I
  .line 108
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->init(Landroid/content/Context;)V
  .line 109
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->init(Landroid/content/Context;)V
  .line 110
    new-instance v0, Landroid/appwidget/AppWidgetHost;
    const/16 v1, 19531
    invoke-direct { v0, p1, v1 }, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
  .line 111
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->cleanupAppWidgetIds()V
  .line 113
    invoke-static { p1 }, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
  .line 115
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
  .line 117
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSafeModeEnabled()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
  .line 118
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUserSetupCompleted:Z
  .line 119
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
  .registers 2
  .prologue
  .line 54
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCheckAppWidgetConsistencyOnBootCompleted:Z
    return v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)Z
  .registers 2
  .prologue
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCheckAppWidgetConsistencyOnBootCompleted:Z
    return p1
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
  .registers 2
  .prologue
  .line 54
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCleanupAppWidgetsOnBootCompleted:Z
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)Z
  .registers 2
  .prologue
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCleanupAppWidgetsOnBootCompleted:Z
    return p1
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)V
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showNextSecurityScreenOrFinish(Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->cleanupAppWidgetIds()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->shouldEnableAddWidget()Z
    move-result v0
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    return-object v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showAppropriateWidgetPage()V
    return-void
.end method

.method private addDefaultStatusWidget(I)V
  .registers 6
  .prologue
  .line 534
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 535
    const-string v1, "keyguard_status_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 536
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addWidget(Landroid/view/View;I)V
  .line 537
    return-void
.end method

.method private addDefaultWidgets()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 487
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 489
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
    if-nez v1, :L0
  .line 490
    const-string v1, "keyguard_add_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 491
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addWidget(Landroid/view/View;I)V
  .line 492
    const-string v1, "keyguard_add_widget_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 493
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 505
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUserSetupCompleted:Z
    if-eqz v0, :L1
  .line 506
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_enable_camera_default_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->bool(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 508
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCameraWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mActivityLauncher:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->create(Landroid/content/Context;Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44$Callbacks;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    move-result-object v0
  .line 509
    if-eqz v0, :L1
  .line 510
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addWidget(Landroid/view/View;)V
  :L1
  .line 514
    return-void
.end method

.method private addWidget(IIZ)Z
  .registers 7
  .prologue
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v0, p1 }, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;
    move-result-object v0
  .line 409
    if-eqz v0, :L1
  .line 410
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getAppWidgetHost()Landroid/appwidget/AppWidgetHost;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1, v2, p1, v0 }, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    move-result-object v0
  .line 411
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addWidget(Landroid/appwidget/AppWidgetHostView;I)V
  .line 412
    const/4 v0, 1
  :L0
  .line 419
    return v0
  :L1
  .line 414
    if-eqz p3, :L2
  .line 415
    const-string v0, "KeyguardHostView44"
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
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0, p1 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->removeAppWidget(I)Z
  :L2
  .line 419
    const/4 v0, 0
    goto :L0
.end method

.method private addWidgetsFromSettings()V
  .registers 6
  .prologue
  .line 540
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
    if-nez v0, :L0
  .line 544
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getInsertPageIndex()I
    move-result v1
  .line 547
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getAppWidgets()[I
    move-result-object v2
  .line 549
    if-nez v2, :L1
  .line 550
    const-string v0, "KeyguardHostView44"
    const-string v1, "Problem reading widgets"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 563
    return-void
  :L1
  .line 552
    array-length v0, v2
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L0
  .line 553
    aget v3, v2, v0
    const/4 v4, -2
    if-ne v3, v4, :L4
  .line 554
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addDefaultStatusWidget(I)V
  :L3
  .line 552
    add-int/lit8 v0, v0, -1
    goto :L2
  :L4
  .line 559
    aget v3, v2, v0
    const/4 v4, 1
    invoke-direct { p0, v3, v1, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addWidget(IIZ)Z
    goto :L3
.end method

.method private allocateIdForDefaultAppWidget()I
  .catch Ljava/lang/IllegalArgumentException; { :L2 .. :L3 } :L3
  .registers 7
  .prologue
    const/4 v1, 0
  .line 567
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 568
    new-instance v2, Landroid/content/ComponentName;
    const-string v3, "widget_default_package_name"
  .line 569
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v3
    const-string v4, "widget_default_class_name"
  .line 570
    invoke-static { v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v3, v0 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 573
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 589
    return v1
  :L1
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I
    move-result v0
  :L2
  .line 581
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetManager:Landroid/appwidget/AppWidgetManager;
    invoke-virtual { v3, v0, v2 }, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z
    move-result v2
    if-nez v2, :L4
  .line 582
    new-instance v2, Ljava/lang/IllegalArgumentException;
    const-string v3, "not allowed to bind"
    invoke-direct { v2, v3 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v2
  :L3
  .line 584
    move-exception v2
  .line 585
    const-string v3, "KeyguardHostView44"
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
  .line 586
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v2, v0 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
    move v0, v1
  :L4
    move v1, v0
  .line 589
    goto :L0
.end method

.method private cleanupAppWidgetIds()V
  .registers 8
  .prologue
    const/4 v0, 0
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->hasBootCompleted()Z
    move-result v1
    if-nez v1, :L1
  .line 125
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCleanupAppWidgetsOnBootCompleted:Z
  :L0
  .line 143
    return-void
  :L1
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getAppWidgets()[I
    move-result-object v1
  .line 134
    new-array v2, v0, [I
  :L2
  .line 135
    array-length v3, v2
    if-ge v0, v3, :L0
  .line 136
    aget v3, v2, v0
  .line 137
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->contains([II)Z
    move-result v4
    if-nez v4, :L3
  .line 138
    const-string v4, "KeyguardHostView44"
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
  .line 140
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v4, v3 }, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V
  :L3
  .line 135
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method private static contains([II)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 146
    array-length v2, p0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
    aget v3, p0, v1
  .line 147
    if-ne v3, p1, :L2
  .line 148
    const/4 v0, 1
  :L1
  .line 151
    return v0
  :L2
  .line 146
    add-int/lit8 v1, v1, 1
    goto :L0
.end method

.method private findCameraPage()Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
  .registers 3
  .prologue
  .line 737
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L3
  .line 738
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isCameraPage(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 739
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
  :L1
  .line 742
    return-object v0
  :L2
  .line 737
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
  .line 742
    const/4 v0, 0
    goto :L1
.end method

.method private getAppWidgetHost()Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method private getAppropriateWidgetPage(Z)I
  .registers 7
  .prologue
    const/4 v1, 0
  .line 751
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
    if-eqz v0, :L4
  .line 752
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v2
    move v0, v1
  :L0
  .line 753
    if-ge v0, v2, :L3
  .line 754
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContentAppWidgetId()I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
    if-ne v3, v4, :L2
  :L1
  .line 768
    return v0
  :L2
  .line 753
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 759
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
  :L4
  .line 763
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  .line 764
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isCameraPage(I)Z
    move-result v1
    if-eqz v1, :L5
  .line 765
    add-int/lit8 v0, v0, -1
  :L5
  .line 767
    sget-boolean v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v1, :L1
    const-string v1, "KeyguardHostView44"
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
  .line 523
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const-string v1, "keyguard_add_widget"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 524
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->indexOfChild(Landroid/view/View;)I
    move-result v0
  .line 525
    if-gez v0, :L1
  .line 526
    const/4 v0, 0
  :L0
  .line 530
    return v0
  :L1
  .line 528
    add-int/lit8 v0, v0, 1
    goto :L0
.end method

.method private getSecurityMode()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  .registers 2
  .prologue
  .line 878
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Pattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
  :L0
    return-object v0
  :L1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    goto :L0
.end method

.method private getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 885
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Pattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    if-ne p1, v0, :L2
  .line 886
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mPatternView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
  .line 887
    if-nez v0, :L0
  .line 888
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "keyguard_pattern_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
  .line 890
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->addView(Landroid/view/View;)V
    move-object v0, v1
  .line 891
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mPatternView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
  .line 892
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->updateSecurityView(Landroid/view/View;)V
    move-object v0, v1
  :L0
  .line 894
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  :L1
  .line 904
    return-object v0
  :L2
  .line 896
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mKeyguardSelectorView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
  .line 897
    if-nez v0, :L3
  .line 898
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "keyguard_selector_view"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->layout(Ljava/lang/String;)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v1
  .line 900
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->addView(Landroid/view/View;)V
    move-object v0, v1
  .line 901
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mKeyguardSelectorView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
  .line 902
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->updateSecurityView(Landroid/view/View;)V
    move-object v0, v1
  :L3
  .line 904
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    goto :L1
.end method

.method private getWidgetPosition(I)I
  .registers 5
  .prologue
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v1
  .line 193
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 194
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->getContent()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getId()I
    move-result v2
    if-ne v2, p1, :L2
  :L1
  .line 198
    return v0
  :L2
  .line 193
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 198
    const/4 v0, -1
    goto :L1
.end method

.method private numWidgets()I
  .registers 5
  .prologue
    const/4 v2, 0
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v3
    move v1, v2
    move v0, v2
  :L0
  .line 478
    if-ge v1, v3, :L2
  .line 479
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isWidgetPage(I)Z
    move-result v2
    if-eqz v2, :L1
  .line 480
    add-int/lit8 v0, v0, 1
  :L1
  .line 478
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 483
    return v0
.end method

.method private shouldEnableAddWidget()Z
  .registers 3
  .prologue
  .line 248
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->numWidgets()I
    move-result v0
    const/4 v1, 5
    if-ge v0, v1, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUserSetupCompleted:Z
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
  .line 732
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getAppropriateWidgetPage(Z)I
    move-result v0
  .line 733
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setCurrentPage(I)V
  .line 734
    return-void
.end method

.method private showNextSecurityScreenOrFinish(Z)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 943
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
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
  .line 945
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    if-ne v0, v3, :L6
  .line 946
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityMode()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    move-result-object v0
  .line 947
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->None:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    if-ne v3, v0, :L4
    move v0, v1
  :L1
  .line 957
    if-eqz v0, :L3
  .line 959
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mDismissAction:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;
    if-eqz v0, :L2
  .line 960
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mDismissAction:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;->onDismiss()Z
    move-result v2
  .line 961
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mDismissAction:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;
  :L2
  .line 963
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v0, :L3
  .line 964
    if-eqz v2, :L8
  .line 965
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->keyguardDonePending()V
  :L3
  .line 971
    return-void
  :L4
  .line 950
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showSecurityScreen(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)V
  :L5
    move v0, v2
    goto :L1
  :L6
  .line 952
    if-eqz p1, :L7
    move v0, v1
  .line 953
    goto :L1
  :L7
  .line 955
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
    goto :L5
  :L8
  .line 967
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->keyguardDone(Z)V
    goto :L3
.end method

.method private showSecurityScreen(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 908
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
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
  .line 909
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    if-ne p1, v0, :L2
  :L1
  .line 929
    return-void
  :L2
  .line 910
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;->Invalid:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    if-ne v0, v1, :L7
    const/4 v0, 0
    move-object v1, v0
  :L3
  .line 912
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
  .line 913
    if-eqz v1, :L4
  .line 914
    invoke-interface { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
  .line 915
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mNullCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    invoke-interface { v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  :L4
  .line 917
    const/4 v1, 2
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onResume(I)V
  .line 918
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  .line 919
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->needsInput()Z
    move-result v1
  .line 920
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v3, :L5
  .line 921
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v3, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->setNeedsInput(Z)V
  :L5
  .line 923
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v3
    move v1, v2
  :L6
  .line 924
    if-ge v1, v3, :L8
  .line 925
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v4, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 924
    add-int/lit8 v1, v1, 1
    goto :L6
  :L7
  .line 911
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
    move-object v1, v0
    goto :L3
  :L8
  .line 927
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    check-cast v0, Landroid/view/View;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->indexOfChild(Landroid/view/View;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->setDisplayedChild(I)V
  .line 928
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    goto :L1
.end method

.method private updateSecurityView(Landroid/view/View;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 852
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    if-eqz v0, :L2
  .line 853
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
  .line 854
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .line 856
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->isBouncing()Z
    move-result v0
    if-eqz v0, :L1
  .line 857
    invoke-interface { p1, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->showBouncer(I)V
  :L0
  .line 864
    return-void
  :L1
  .line 859
    invoke-interface { p1, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->hideBouncer(I)V
    goto :L0
  :L2
  .line 862
    const-string v0, "KeyguardHostView44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "View "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " is not a KeyguardSecurityView44"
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
  .line 845
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildCount()I
    move-result v1
  .line 846
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 847
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->updateSecurityView(Landroid/view/View;)V
  .line 846
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 849
    return-void
.end method

.method addWidget(Landroid/appwidget/AppWidgetHostView;I)V
  .registers 4
  .prologue
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->addWidget(Landroid/view/View;I)V
  .line 283
    return-void
.end method

.method appWidgetHost()Landroid/appwidget/AppWidgetHost;
  .registers 2
  .prologue
  .line 1054
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    return-object v0
.end method

.method public checkAppWidgetConsistency()V
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v0, 0
  .line 594
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->hasBootCompleted()Z
    move-result v1
    if-nez v1, :L1
  .line 595
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCheckAppWidgetConsistencyOnBootCompleted:Z
  :L0
  .line 650
    return-void
  :L1
  .line 598
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v3
    move v1, v0
  :L2
  .line 600
    if-ge v1, v3, :L7
  .line 601
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v4, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->isWidgetPage(I)Z
    move-result v4
    if-eqz v4, :L6
    move v1, v2
  :L3
  .line 606
    if-nez v1, :L0
  .line 607
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getInsertPageIndex()I
    move-result v1
  .line 612
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
    if-nez v3, :L4
  .line 614
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->allocateIdForDefaultAppWidget()I
    move-result v3
  .line 615
    if-eqz v3, :L4
  .line 616
    invoke-direct { p0, v3, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addWidget(IIZ)Z
    move-result v0
  :L4
  .line 640
    if-nez v0, :L5
  .line 641
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addDefaultStatusWidget(I)V
  :L5
  .line 645
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSafeModeEnabled:Z
    if-nez v0, :L0
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .line 647
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 646
    invoke-virtual { v0, v2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->onAddView(Landroid/view/View;I)V
    goto :L0
  :L6
  .line 600
    add-int/lit8 v1, v1, 1
    goto :L2
  :L7
    move v1, v0
    goto :L3
.end method

.method public cleanUp()V
  .registers 4
  .prologue
  .line 1026
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getChildCount()I
    move-result v1
  .line 1027
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 1028
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v2
  .line 1029
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->removeAllViews()V
  .line 1027
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 1031
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
  .line 1032
    return-void
.end method

.method public clearAppWidgetToShow()V
  .registers 2
  .prologue
  .line 392
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
  .line 393
    return-void
.end method

.method public dismiss()V
  .registers 2
  .prologue
  .line 1043
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showNextSecurityScreenOrFinish(Z)V
  .line 1044
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 3
  .prologue
  .line 185
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->keyguardDoneDrawing()V
  :L0
  .line 189
    return-void
.end method

.method public getUserActivityTimeout()J
  .registers 3
  .prologue
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    if-eqz v0, :L1
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getUserActivityTimeout()J
    move-result-wide v0
  :L0
  .line 342
    return-wide v0
  :L1
    const-wide/16 v0, -1
    goto :L0
.end method

.method public goToWidget(I)V
  .registers 3
  .prologue
  .line 790
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
  .line 791
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 792
    return-void
.end method

.method public handleBackKey()Z
  .registers 2
  .prologue
  .line 1039
    const/4 v0, 0
    return v0
.end method

.method public handleMenuKey()Z
  .registers 2
  .prologue
  .line 1035
    const/4 v0, 0
    return v0
.end method

.method isMusicPage(I)Z
  .registers 3
  .prologue
  .line 746
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 265
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onAttachedToWindow()V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->startListening()V
  .line 267
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 268
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 272
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onDetachedFromWindow()V
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetHost:Landroid/appwidget/AppWidgetHost;
    invoke-virtual { v0 }, Landroid/appwidget/AppWidgetHost;->stopListening()V
  .line 274
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mUpdateMonitorCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 275
    return-void
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 205
    const-string v0, "keyguard_widget_pager_delete_target"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 206
    const-string v0, "app_widget_container"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setVisibility(I)V
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mWidgetCallbacks:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setCallbacks(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$Callbacks;)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setDeleteDropTarget(Landroid/view/View;)V
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/high16 v1, 0x3f000000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setMinScale(F)V
  .line 212
    const-string v0, "sliding_layout"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    if-eqz v0, :L0
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setOnChallengeScrolledListener(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$OnChallengeScrolledListener;)V
  :L0
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setViewStateManager(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;)V
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSlidingChallengeLayout:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 220
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->setOnBouncerStateChangedListener(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout$OnBouncerStateChangedListener;)V
  .line 221
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;->getBouncerAnimationDuration()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setBouncerAnimationDuration(I)V
  .line 222
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->setPagedView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)V
  .line 223
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->setChallengeLayout(Lcom/techno/technoui/themes/common/lockscreen/ChallengeLayout;)V
  .line 224
    const-string v0, "view_flipper"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
  .line 225
    const-string v0, "keyguard_selector_view"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mKeyguardSelectorView:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->setSecurityViewContainer(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;)V
  .line 228
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getContext()Landroid/content/Context;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-nez v0, :L1
  .line 229
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSystemUiVisibility()I
    move-result v0
    const/high16 v1, 0x10000
    or-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->setSystemUiVisibility(I)V
  :L1
  .line 232
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addDefaultWidgets()V
  .line 234
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->addWidgetsFromSettings()V
  .line 235
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->shouldEnableAddWidget()Z
    move-result v0
    if-nez v0, :L2
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setAddWidgetEnabled(Z)V
  :L2
  .line 238
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->checkAppWidgetConsistency()V
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->showUsabilityHints()V
  .line 243
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
  .line 244
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->updateSecurityViews()V
  .line 245
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .prologue
  .line 704
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
    const-string v1, "onRestoreInstanceState"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 705
    instance-of v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;
    if-nez v0, :L2
  .line 706
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  :L1
  .line 714
    return-void
  :L2
  .line 709
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;
  .line 710
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 711
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    iget v1, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;->transportState:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->setTransportState(I)V
  .line 712
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;->appWidgetToShow:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
  .line 713
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->post(Ljava/lang/Runnable;)Z
    goto :L1
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .prologue
  .line 694
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
    const-string v1, "onSaveInstanceState"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 695
    invoke-super { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 696
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 697
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->getTransportState()I
    move-result v0
    iput v0, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;->transportState:I
  .line 698
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetToShow:I
    iput v0, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SavedState;->appWidgetToShow:I
  .line 699
    return-object v1
.end method

.method public onScreenTurnedOff()V
  .registers 3
  .prologue
  .line 996
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
    const-string v1, "screen off"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 997
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->clearAppWidgetToShow()V
  .line 998
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->checkAppWidgetConsistency()V
  .line 999
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
  .line 1000
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onPause()V
  .line 1001
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findCameraPage()Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;
    move-result-object v0
  .line 1002
    if-eqz v0, :L1
  .line 1003
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CameraWidgetFrame44;->onScreenTurnedOff()V
  :L1
  .line 1005
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->clearFocus()V
  .line 1006
    return-void
.end method

.method public onScreenTurnedOn()V
  .registers 3
  .prologue
  .line 984
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
    const-string v1, "screen on"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 985
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
  .line 986
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCurrentSecuritySelection:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityView(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;->onResume(I)V
  .line 987
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->requestLayout()V
  .line 988
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    if-eqz v0, :L1
  .line 989
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->showUsabilityHints()V
  :L1
  .line 991
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->requestFocus()Z
  .line 992
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v0, 0
  .line 174
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  .line 175
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 176
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 177
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    invoke-virtual { p1, v2, v3 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 178
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSecurityViewContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    if-nez v2, :L0
    if-eqz v1, :L1
  :L0
    const/4 v0, 1
  :L1
  .line 179
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    neg-int v1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    neg-int v2, v2
    int-to-float v2, v2
    invoke-virtual { p1, v1, v2 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 180
    return v0
.end method

.method public onUserActivityTimeoutChanged()V
  .registers 2
  .prologue
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->onUserActivityTimeoutChanged()V
  :L0
  .line 333
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 5
  .prologue
  .line 718
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewBase44;->onWindowFocusChanged(Z)V
  .line 719
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L1
    const-string v1, "KeyguardHostView44"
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
  .line 720
    if-eqz p1, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mShowSecurityWhenReturn:Z
    if-eqz v0, :L3
  .line 721
    const-string v0, "sliding_layout"
  .line 722
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
  .line 723
    if-eqz v0, :L2
  .line 724
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->setHandleAlpha(F)V
  .line 725
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(Z)V
  :L2
  .line 727
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mShowSecurityWhenReturn:Z
  :L3
  .line 729
    return-void
  :L4
  .line 719
    const-string v0, "unfocused"
    goto :L0
.end method

.method public reset()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 975
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mIsVerifyUnlockOnly:Z
  .line 976
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mAppWidgetContainer:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/4 v1, -2
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getWidgetPosition(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->setCurrentPage(I)V
  .line 977
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
  .line 978
    return-void
.end method

.method setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 2
  .prologue
  .line 867
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 868
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->updateSecurityViews()V
  .line 869
    return-void
.end method

.method protected setOnDismissAction(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;)V
  .registers 2
  .prologue
  .line 380
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mDismissAction:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$OnDismissAction;
  .line 381
    return-void
.end method

.method public show()V
  .registers 2
  .prologue
  .line 1010
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showPrimarySecurityScreen(Z)V
  .line 1011
    return-void
.end method

.method showPrimarySecurityScreen(Z)V
  .registers 5
  .prologue
  .line 872
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    if-eqz v0, :L0
    const-string v0, "KeyguardHostView44"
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
  .line 873
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getSecurityMode()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->showSecurityScreen(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$SecurityMode;)V
  .line 874
    return-void
.end method

.method public userActivity()V
  .registers 2
  .prologue
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    if-eqz v0, :L0
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mViewMediatorCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewMediator44$ViewMediatorCallback;->userActivity()V
  :L0
  .line 327
    return-void
.end method

.method public verifyUnlock()V
  .registers 3
  .prologue
  .line 1019
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->dismiss(Z)V
  .line 1020
    return-void
.end method

.method public wakeWhenReadyTq(I)V
  .registers 2
  .prologue
  .line 1015
    return-void
.end method
