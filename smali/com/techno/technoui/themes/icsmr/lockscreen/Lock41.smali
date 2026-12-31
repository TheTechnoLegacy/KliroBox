.class public final Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
.super Landroid/widget/LinearLayout;
.source "Lock41.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;,
    Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
  }
.end annotation

.field private final static ASSIST_ICON_METADATA_NAME:Ljava/lang/String; = "com.android.systemui.action_assist_icon"

.field private final static DBG:Z = false

.field private final static ENABLE_MENU_KEY_FILE:Ljava/lang/String; = "/data/local/enable_menu_key"

.field private final static ON_RESUME_PING_DELAY:I = 500

.field private final static TAG:Ljava/lang/String; = "LockScreen"

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;

.field private mCameraDisabled:Z

.field private mCreationOrientation:I

.field private mEnableMenuKeyInLockScreen:Z

.field private final mEnableRingSilenceFallback:Z

.field private mHasVibrator:Z

.field private final mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;

.field private final mOnResumePing:Ljava/lang/Runnable;

.field private mSearchDisabled:Z

.field private mSilentMode:Z

.field private final mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;

.field private mStatusViewManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;

.field private mUnlockWidget:Landroid/view/View;

.field private mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L6
  .registers 10
  .prologue
    const/4 v6, 1
    const/4 v5, 0
  .line 300
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16973931
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-direct { p0, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 228
    iput-boolean v5, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mEnableRingSilenceFallback:Z
  .line 230
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$1;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
  .line 249
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$2;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
  .line 464
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$4;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mOnResumePing:Ljava/lang/Runnable;
  .line 301
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 302
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 303
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 304
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 305
    new-instance v1, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$3;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .line 322
    const/high16 v1, 0x66000000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->setBackgroundColor(I)V
  .line 323
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->shouldEnableMenuKey()Z
    move-result v1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mEnableMenuKeyInLockScreen:Z
  .line 325
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCreationOrientation:I
  .line 327
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 329
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCreationOrientation:I
    const/4 v2, 2
    if-eq v1, v2, :L4
  .line 330
    const-string v1, "l41_keyguard_screen_tab_unlock"
    const-string v2, "layout"
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v6 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L0
  .line 335
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;-><init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;Z)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mStatusViewManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
  .line 338
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->setFocusable(Z)V
  .line 339
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->setFocusableInTouchMode(Z)V
  .line 340
    const/high16 v0, 0x60000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->setDescendantFocusability(I)V
  :L1
  .line 342
    const-class v0, Landroid/view/View;
    const-string v1, "setDefaultFocusHighlightEnabled"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    aput-object v3, v1, v2
    invoke-virtual { v0, p0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 347
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "audio"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mAudioManager:Landroid/media/AudioManager;
  .line 348
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->isSilentMode()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
  .line 350
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
  .line 351
    if-nez v0, :L5
  :L3
    iput-boolean v5, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mHasVibrator:Z
  .line 353
    const-string v0, "unlock_widget"
    const-string v1, "id"
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidget:Landroid/view/View;
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidget:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->createUnlockMethods(Landroid/view/View;)Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
  .line 358
    return-void
  :L4
  .line 332
    const-string v1, "l41_keyguard_screen_tab_unlock_land"
    const-string v2, "layout"
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v6 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    goto :L0
  :L5
  .line 351
    invoke-virtual { v0 }, Landroid/os/Vibrator;->hasVibrator()Z
    move-result v5
    goto :L3
  :L6
  .line 343
    move-exception v0
    goto :L2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
  .registers 2
  .prologue
  .line 42
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCameraDisabled:Z
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
  .registers 2
  .prologue
  .line 42
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
    return v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .registers 1
  .prologue
  .line 42
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->updateTargets()V
    return-void
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Z)Z
  .registers 2
  .prologue
  .line 42
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 42
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->array(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
  .registers 2
  .prologue
  .line 42
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSearchDisabled:Z
    return v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Landroid/content/Intent;
  .registers 2
  .prologue
  .line 42
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->assistIntent()Landroid/content/Intent;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
  .registers 4
  .prologue
  .line 42
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .registers 1
  .prologue
  .line 42
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->toggleRingMode()V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    return-object v0
.end method

.method private array(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 256
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private assistIntent()Landroid/content/Intent;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 216
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.ASSIST"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 217
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v0, v2 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v1
  .line 218
    if-eqz v1, :L3
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v2, :L3
  .line 219
    new-instance v2, Landroid/content/ComponentName;
    iget-object v3, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct { v2, v3, v1 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
  :L1
  .line 225
    return-object v0
  :L2
  .line 222
    move-exception v0
  :L3
  .line 225
    const/4 v0, 0
    goto :L1
.end method

.method private createUnlockMethods(Landroid/view/View;)Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
  .registers 5
  .prologue
  .line 361
    instance-of v0, p1, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    if-eqz v0, :L0
  .line 362
    check-cast p1, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
  .line 363
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .line 364
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setOnTriggerListener(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;)V
  .line 365
    return-object v0
  :L0
  .line 367
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Unrecognized unlock widget: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private isSilentMode()Z
  .registers 3
  .prologue
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mAudioManager:Landroid/media/AudioManager;
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private res(Ljava/lang/String;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 260
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p1, p2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private shouldEnableMenuKey()Z
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 283
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 284
    const-string v3, "config_disableMenuKeyInLockScreen"
    const-string v4, "bool"
    const-string v5, "android"
    invoke-virtual { v0, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 285
    if-eqz v3, :L3
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L3
    move v0, v1
  :L0
  .line 286
    invoke-static { }, Landroid/app/ActivityManager;->isRunningInTestHarness()Z
    move-result v3
  .line 287
    new-instance v4, Ljava/io/File;
    const-string v5, "/data/local/enable_menu_key"
    invoke-direct { v4, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v4
  .line 288
    if-eqz v0, :L1
    if-nez v3, :L1
    if-eqz v4, :L2
  :L1
    move v2, v1
  :L2
    return v2
  :L3
    move v0, v2
  .line 285
    goto :L0
.end method

.method private toggleRingMode()V
  .registers 5
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 265
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
    if-nez v0, :L3
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
  .line 266
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSilentMode:Z
    if-eqz v0, :L5
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mAudioManager:Landroid/media/AudioManager;
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mHasVibrator:Z
    if-eqz v3, :L4
  :L1
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L2
  .line 273
    return-void
  :L3
    move v0, v2
  .line 265
    goto :L0
  :L4
    move v1, v2
  .line 269
    goto :L1
  :L5
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mAudioManager:Landroid/media/AudioManager;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
    goto :L2
.end method

.method private updateTargets()V
  .registers 9
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
    move-result-object v0
    const/4 v1, 0
  .line 373
    invoke-virtual { v0, v1 }, Landroid/app/admin/DevicePolicyManager;->getCameraDisabled(Landroid/content/ComponentName;)Z
    move-result v7
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
  .line 375
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne v0, v1, :L10
  :L0
    move v1, v3
  :L1
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
    if-eqz v0, :L11
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
    const-string v4, "i41_ic_lockscreen_camera"
    const-string v5, "drawable"
    invoke-direct { p0, v4, v5 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->isTargetPresent(I)Z
    move-result v0
    move v4, v0
  :L2
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
    if-eqz v0, :L12
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
    const-string v5, "i41_ic_action_assist_generic"
    const-string v6, "drawable"
    invoke-direct { p0, v5, v6 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->isTargetPresent(I)Z
    move-result v0
    move v6, v0
  :L3
  .line 386
    if-eqz v7, :L13
  .line 387
    const-string v0, "LockScreen"
    const-string v5, "Camera disabled by Device Policy"
    invoke-static { v0, v5 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L4
  .line 391
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->assistIntent()Landroid/content/Intent;
    move-result-object v0
    if-eqz v0, :L14
    move v5, v3
  :L5
  .line 392
    if-nez v7, :L6
    if-nez v1, :L6
    if-nez v4, :L15
  :L6
    move v0, v3
  :L7
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCameraDisabled:Z
  .line 393
    if-nez v1, :L8
    if-eqz v5, :L8
    if-nez v6, :L9
  :L8
    move v2, v3
  :L9
    iput-boolean v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSearchDisabled:Z
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;->updateResources()V
  .line 395
    return-void
  :L10
    move v1, v2
  .line 375
    goto :L1
  :L11
    move v4, v2
  .line 380
    goto :L2
  :L12
    move v6, v2
  .line 384
    goto :L3
  :L13
  .line 388
    if-eqz v1, :L4
  .line 389
    const-string v0, "LockScreen"
    const-string v5, "Camera disabled by Sim State"
    invoke-static { v0, v5 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    goto :L4
  :L14
    move v5, v2
  .line 391
    goto :L5
  :L15
    move v0, v2
  .line 392
    goto :L7
.end method

.method public cleanUp()V
  .registers 3
  .prologue
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mOnResumePing:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 484
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;->cleanUp()V
  .line 487
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->release()V
  .line 488
    return-void
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 453
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 1
  .prologue
  .line 418
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 419
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->updateConfiguration()V
  .line 420
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->requestFocus()Z
  .line 421
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->onResume()V
  .line 422
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 447
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 448
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->updateConfiguration()V
  .line 449
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 1
  .prologue
  .line 440
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  .line 441
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->onPause()V
  .line 442
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->cleanUp()V
  .line 443
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 403
    const/16 v0, 82
    if-ne p1, v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mEnableMenuKeyInLockScreen:Z
    if-eqz v0, :L0
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->goToUnlockScreen()V
  :L0
  .line 406
    const/4 v0, 0
    return v0
.end method

.method public onPause()V
  .registers 3
  .prologue
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mStatusViewManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->onPause()V
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;->reset(Z)V
  .line 462
    return-void
.end method

.method public onPhoneStateChanged(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 491
    return-void
.end method

.method public onResume()V
  .registers 5
  .prologue
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 477
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mStatusViewManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->onResume()V
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mOnResumePing:Ljava/lang/Runnable;
    const-wide/16 v2, 500
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 479
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 6
  .prologue
  .line 431
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onWindowFocusChanged(Z)V
  .line 432
    if-eqz p1, :L0
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mOnResumePing:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mOnResumePing:Ljava/lang/Runnable;
    const-wide/16 v2, 500
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 436
    return-void
.end method

.method updateConfiguration()V
  .registers 4
  .prologue
  .line 410
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 411
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCreationOrientation:I
    if-eq v1, v2, :L0
  .line 412
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 414
    return-void
.end method
