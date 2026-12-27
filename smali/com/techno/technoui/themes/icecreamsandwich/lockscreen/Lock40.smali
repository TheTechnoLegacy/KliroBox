.class public final Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
.super Landroid/widget/LinearLayout;
.source "Lock40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;
  }
.end annotation

.field private final static DBG:Z = false

.field private final static ENABLE_MENU_KEY_FILE:Ljava/lang/String; = "/data/local/enable_menu_key"

.field private final static ON_RESUME_PING_DELAY:I = 500

.field private final static TAG:Ljava/lang/String; = "LockScreen"

.field private final ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;

.field private mCreationOrientation:I

.field private mEnableMenuKeyInLockScreen:Z

.field private mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;

.field private final mOnResumePing:Ljava/lang/Runnable;

.field private mSilentMode:Z

.field private mStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;

.field private mUnlockWidget:Landroid/view/View;

.field private mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 10
  .prologue
    const/4 v5, 0
    const/4 v6, 1
  .line 207
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16973931
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-direct { p0, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 339
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mOnResumePing:Ljava/lang/Runnable;
  .line 208
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .line 209
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 210
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 211
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 212
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .line 229
    const/high16 v1, 0x66000000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->setBackgroundColor(I)V
  .line 230
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->shouldEnableMenuKey()Z
    move-result v1
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mEnableMenuKeyInLockScreen:Z
  .line 232
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCreationOrientation:I
  .line 234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 236
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCreationOrientation:I
    const/4 v2, 2
    if-eq v1, v2, :L3
  .line 237
    const-string v1, "l40_keyguard_screen_tab_unlock"
    const-string v2, "layout"
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v6 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L0
  .line 242
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;-><init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;Z)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
  .line 245
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->setFocusable(Z)V
  .line 246
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->setFocusableInTouchMode(Z)V
  .line 247
    const/high16 v0, 0x60000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->setDescendantFocusability(I)V
  :L1
  .line 249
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
  .line 254
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "audio"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mAudioManager:Landroid/media/AudioManager;
  .line 255
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->isSilentMode()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
  .line 257
    const-string v0, "unlock_widget"
    const-string v1, "id"
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidget:Landroid/view/View;
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidget:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    if-eqz v0, :L4
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidget:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
  .line 260
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
  .line 261
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setOnTriggerListener(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;)V
  .line 262
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;->updateResources()V
  .line 272
    return-void
  :L3
  .line 239
    const-string v1, "l40_keyguard_screen_tab_unlock_land"
    const-string v2, "layout"
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->res(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v6 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    goto :L0
  :L4
  .line 264
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Unrecognized unlock widget: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidget:Landroid/view/View;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
  .line 250
    move-exception v0
    goto :L2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->array(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Z
  .registers 2
  .prologue
  .line 41
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->toggleRingMode()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    return-object v0
.end method

.method private array(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 159
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "array"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private isSilentMode()Z
  .registers 3
  .prologue
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mAudioManager:Landroid/media/AudioManager;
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
  .line 163
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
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
  .line 190
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 191
    const-string v3, "config_disableMenuKeyInLockScreen"
    const-string v4, "bool"
    const-string v5, "android"
    invoke-virtual { v0, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 192
    if-eqz v3, :L3
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L3
    move v0, v1
  :L0
  .line 193
    invoke-static { }, Landroid/app/ActivityManager;->isRunningInTestHarness()Z
    move-result v3
  .line 194
    new-instance v4, Ljava/io/File;
    const-string v5, "/data/local/enable_menu_key"
    invoke-direct { v4, v5 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v4
  .line 195
    if-eqz v0, :L1
    if-nez v3, :L1
    if-eqz v4, :L2
  :L1
    move v2, v1
  :L2
    return v2
  :L3
    move v0, v2
  .line 192
    goto :L0
.end method

.method private toggleRingMode()V
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, 1
  .line 168
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
    if-nez v0, :L4
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
  .line 169
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
    if-eqz v0, :L7
  .line 171
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "vibrate_in_silent"
  .line 170
    invoke-static { v0, v3, v1 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v1, :L5
    move v0, v1
  :L1
  .line 174
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mAudioManager:Landroid/media/AudioManager;
    if-eqz v0, :L6
  :L2
    invoke-virtual { v3, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
  :L3
  .line 180
    return-void
  :L4
    move v0, v2
  .line 168
    goto :L0
  :L5
    move v0, v2
  .line 170
    goto :L1
  :L6
    move v1, v2
  .line 176
    goto :L2
  :L7
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mAudioManager:Landroid/media/AudioManager;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/media/AudioManager;->setRingerMode(I)V
    goto :L3
.end method

.method public cleanUp()V
  .registers 2
  .prologue
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mOnResumePing:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->release()V
  .line 356
    return-void
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 330
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 1
  .prologue
  .line 295
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onAttachedToWindow()V
  .line 296
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->updateConfiguration()V
  .line 297
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->requestFocus()Z
  .line 298
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->onResume()V
  .line 299
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 324
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 325
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->updateConfiguration()V
  .line 326
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 1
  .prologue
  .line 317
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  .line 318
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->onPause()V
  .line 319
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->cleanUp()V
  .line 320
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
  .prologue
  .line 280
    const/16 v0, 82
    if-ne p1, v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mEnableMenuKeyInLockScreen:Z
    if-eqz v0, :L0
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->goToUnlockScreen()V
  :L0
  .line 283
    const/4 v0, 0
    return v0
.end method

.method public onPause()V
  .registers 3
  .prologue
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->onPause()V
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;->reset(Z)V
  .line 337
    return-void
.end method

.method public onPhoneStateChanged(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 367
    return-void
.end method

.method public onResume()V
  .registers 5
  .prologue
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->onResume()V
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mOnResumePing:Ljava/lang/Runnable;
    const-wide/16 v2, 500
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 349
    return-void
.end method

.method public onRingerModeChanged(I)V
  .registers 4
  .prologue
  .line 359
    const/4 v0, 2
    if-eq v0, p1, :L2
    const/4 v0, 1
  :L0
  .line 360
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
    if-eq v0, v1, :L1
  .line 361
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mSilentMode:Z
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mUnlockWidgetMethods:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;->updateResources()V
  :L1
  .line 364
    return-void
  :L2
  .line 359
    const/4 v0, 0
    goto :L0
.end method

.method public onWindowFocusChanged(Z)V
  .registers 6
  .prologue
  .line 308
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onWindowFocusChanged(Z)V
  .line 309
    if-eqz p1, :L0
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mOnResumePing:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mOnResumePing:Ljava/lang/Runnable;
    const-wide/16 v2, 500
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 313
    return-void
.end method

.method updateConfiguration()V
  .registers 4
  .prologue
  .line 287
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 288
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCreationOrientation:I
    if-eq v1, v2, :L0
  .line 289
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 291
    return-void
.end method
