.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
.super Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;
.implements Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
.source "PatternUnlockScreen40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static MIN_PATTERN_BEFORE_POKE_WAKELOCK:I = 2

.field private final static PATTERN_CLEAR_TIMEOUT_MS:I = 2000

.field private final static TAG:Ljava/lang/String; = "UnlockScreen"

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_FIRST_DOTS_MS:I = 2000

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_MS:I = 7000

.field private mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;

.field private mCancelPatternRunnable:Ljava/lang/Runnable;

.field private mCountdownTimer:Landroid/os/CountDownTimer;

.field private mCreationOrientation:I

.field private mEnableFallback:Z

.field private mFailedPatternAttemptsSinceLastTimeout:I

.field private mForgotPatternButton:Landroid/widget/Button;

.field private final mForgotPatternClick:Landroid/view/View$OnClickListener;

.field private mKeyguardStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;

.field private mLastPokeTime:J

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;

.field private mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;

.field private mTotalFailedPatternAttempts:I

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .registers 15
  .prologue
    const/4 v7, 0
    const/4 v5, 1
    const/4 v6, 0
  .line 141
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;-><init>(Landroid/content/Context;)V
  .line 53
    iput v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 54
    iput v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mTotalFailedPatternAttempts:I
  .line 55
    iput-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 75
    const-wide/16 v0, -7000
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLastPokeTime:J
  .line 80
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCancelPatternRunnable:Ljava/lang/Runnable;
  .line 86
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternClick:Landroid/view/View$OnClickListener;
  .line 142
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 143
    iput-object p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 144
    iput-object p5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 145
    iput p6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mTotalFailedPatternAttempts:I
  .line 146
    rem-int/lit8 v0, p6, 5
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 155
    iget v0, p2, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCreationOrientation:I
  .line 157
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 159
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCreationOrientation:I
    const/4 v2, 2
    if-eq v1, v2, :L2
  .line 160
    const-string v1, "UnlockScreen"
    const-string v2, "portrait mode"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "layout"
    const-string v3, "l40_keyguard_screen_unlock_portrait"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v5 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L0
  .line 167
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 168
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    move-result-object v3
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;-><init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;Z)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mKeyguardStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "lockPattern"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "forgotPatternButton"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternButton:Landroid/widget/Button;
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "string"
    const-string v3, "kg40_lockscreen_forgot_pattern_button_text"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setText(I)V
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternButton:Landroid/widget/Button;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternClick:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->setDefaultTouchRecepient(Landroid/view/View;)V
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setSaveEnabled(Z)V
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setFocusable(Z)V
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;
    invoke-direct { v1, p0, v7 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setOnPatternListener(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;)V
  .line 185
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isVisiblePatternEnabled()Z
    move-result v0
    if-nez v0, :L3
    move v0, v5
  :L1
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setInStealthMode(Z)V
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isTactileFeedbackEnabled()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setTactileFeedbackEnabled(Z)V
  .line 191
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
  .line 193
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->setFocusableInTouchMode(Z)V
  .line 194
    return-void
  :L2
  .line 163
    const-string v1, "UnlockScreen"
    const-string v2, "landscape mode"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "layout"
    const-string v3, "l40_keyguard_screen_unlock_landscape"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, p0, v5 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    goto/16 :L0
  :L3
    move v0, v6
  .line 185
    goto :L1
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
  .registers 2
  .prologue
  .line 35
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCancelPatternRunnable:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mKeyguardStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    return-object v0
.end method

.method static synthetic access$608(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
  .registers 3
  .prologue
  .line 35
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mTotalFailedPatternAttempts:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mTotalFailedPatternAttempts:I
    return v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
  .registers 2
  .prologue
  .line 35
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$702(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;I)I
  .registers 2
  .prologue
  .line 35
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
    return p1
.end method

.method static synthetic access$708(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
  .registers 3
  .prologue
  .line 35
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;J)V
  .registers 4
  .prologue
  .line 35
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->handleAttemptLockout(J)V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Z
  .registers 2
  .prologue
  .line 35
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mEnableFallback:Z
    return v0
.end method

.method private handleAttemptLockout(J)V
  .registers 10
  .prologue
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPattern()V
  .line 380
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setEnabled(Z)V
  .line 381
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
  .line 382
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;
    sub-long v2, p1, v2
    const-wide/16 v4, 1000
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;JJ)V
  .line 407
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->start()Landroid/os/CountDownTimer;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 408
    return-void
.end method

.method private hideForgotPatternButton()V
  .registers 3
  .prologue
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternButton:Landroid/widget/Button;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setVisibility(I)V
  .line 103
    return-void
.end method

.method private showForgotPatternButton()V
  .registers 3
  .prologue
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mForgotPatternButton:Landroid/widget/Button;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setVisibility(I)V
  .line 107
    return-void
.end method

.method private updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
  .registers 3
  .prologue
  .line 110
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->ordinal()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 123
    return-void
  :L1
  .line 113
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->hideForgotPatternButton()V
    goto :L0
  :L2
  .line 117
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->showForgotPatternButton()V
    goto :L0
  :L3
  .line 121
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->hideForgotPatternButton()V
    goto :L0
  .line 110
  :L4
  .packed-switch 0
    :L1
    :L2
    :L3
  .end packed-switch
.end method

.method public cleanUp()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 299
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 300
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 301
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setOnPatternListener(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;)V
  .line 303
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
  .line 206
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 207
    if-eqz v0, :L0
  .line 208
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLastPokeTime:J
    sub-long/2addr v2, v4
    const-wide/16 v4, 6900
    cmp-long v1, v2, v4
    if-lez v1, :L0
  .line 210
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLastPokeTime:J
  :L0
  .line 212
    return v0
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 248
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 217
    invoke-super { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onAttachedToWindow()V
  .line 223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 226
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 232
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 238
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 241
    return-void
.end method

.method public onKeyboardChange(Z)V
  .registers 2
  .prologue
  .line 244
    return-void
.end method

.method public onPause()V
  .registers 2
  .prologue
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCountdownTimer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 254
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCountdownTimer:Landroid/os/CountDownTimer;
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  .line 255
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCountdownTimer:Landroid/os/CountDownTimer;
  :L0
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mKeyguardStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->onPause()V
  .line 258
    return-void
.end method

.method public onResume()V
  .registers 5
  .prologue
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mKeyguardStatusViewManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->onResume()V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->enableInput()V
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setEnabled(Z)V
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPattern()V
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->doesFallbackUnlockScreenExist()Z
    move-result v0
    if-eqz v0, :L3
  .line 272
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->showForgotPatternButton()V
  :L0
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getLockoutAttemptDeadline()J
    move-result-wide v0
  .line 279
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-eqz v2, :L1
  .line 280
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->handleAttemptLockout(J)V
  :L1
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->isVerifyUnlockOnly()Z
    move-result v0
    if-eqz v0, :L4
  .line 285
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
  :L2
  .line 293
    return-void
  :L3
  .line 274
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->hideForgotPatternButton()V
    goto :L0
  :L4
  .line 286
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mEnableFallback:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mTotalFailedPatternAttempts:I
    const/4 v1, 5
    if-lt v0, v1, :L5
  .line 288
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
    goto :L2
  :L5
  .line 290
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->updateFooter(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
    goto :L2
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
  .prologue
  .line 307
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onWindowFocusChanged(Z)V
  .line 308
    if-eqz p1, :L0
  .line 310
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->onResume()V
  :L0
  .line 312
    return-void
.end method

.method public setEnableFallback(Z)V
  .registers 2
  .prologue
  .line 198
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->mEnableFallback:Z
  .line 199
    return-void
.end method
