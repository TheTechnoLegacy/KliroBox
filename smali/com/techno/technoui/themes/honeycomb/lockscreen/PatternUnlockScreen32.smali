.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
.super Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;
.implements Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
.source "PatternUnlockScreen32.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;,
    Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;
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

.field private mEmergencyAlone:Landroid/widget/Button;

.field private mEmergencyTogether:Landroid/widget/Button;

.field private mEnableFallback:Z

.field private mFailedPatternAttemptsSinceLastTimeout:I

.field private mFooterForgotPattern:Landroid/view/ViewGroup;

.field private mFooterNormal:Landroid/view/ViewGroup;

.field private mForgotPatternButton:Landroid/widget/Button;

.field private mLastPokeTime:J

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;

.field private mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;

.field private mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;

.field private mTotalFailedPatternAttempts:I

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .registers 14
  .prologue
    const/4 v6, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 139
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;-><init>(Landroid/content/Context;)V
  .line 55
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 56
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mTotalFailedPatternAttempts:I
  .line 57
    iput-object v6, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 81
    const-wide/16 v4, -7000
    iput-wide v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLastPokeTime:J
  .line 86
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCancelPatternRunnable:Ljava/lang/Runnable;
  .line 140
    iput-object p3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 141
    iput-object p4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 142
    iput-object p5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 143
    iput p6, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mTotalFailedPatternAttempts:I
  .line 144
    rem-int/lit8 v0, p6, 5
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 153
    iget v0, p2, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCreationOrientation:I
  .line 155
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 157
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCreationOrientation:I
    const/4 v4, 2
    if-eq v3, v4, :L2
  .line 158
    const-string v3, "UnlockScreen"
    const-string v4, "portrait mode"
    invoke-static { v3, v4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 159
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "layout"
    const-string v5, "lp32_keyguard_screen_unlock_portrait"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L0
  .line 165
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-direct { v0, p0, v3, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;-><init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_lockscreen_pattern_instructions"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setHelpMessage(II)V
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "lockPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "footerNormal"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterNormal:Landroid/view/ViewGroup;
  .line 173
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "footerForgotPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterForgotPattern:Landroid/view/ViewGroup;
  .line 176
    new-instance v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$2;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$2;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
  .line 182
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "id"
    const-string v5, "emergencyCallAlone"
    invoke-static { v0, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyAlone:Landroid/widget/Button;
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setFocusable(Z)V
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 185
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "id"
    const-string v5, "emergencyCallTogether"
    invoke-static { v0, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyTogether:Landroid/widget/Button;
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setFocusable(Z)V
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 188
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->refreshEmergencyButtonText()V
  .line 190
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "forgotPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mForgotPatternButton:Landroid/widget/Button;
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_lockscreen_forgot_pattern_button_text"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setText(I)V
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mForgotPatternButton:Landroid/widget/Button;
    new-instance v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$3;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->setDefaultTouchRecepient(Landroid/view/View;)V
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setSaveEnabled(Z)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setFocusable(Z)V
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    new-instance v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;
    invoke-direct { v3, p0, v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;)V
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setOnPatternListener(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;)V
  .line 208
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isVisiblePatternEnabled()Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L1
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setInStealthMode(Z)V
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isTactileFeedbackEnabled()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setTactileFeedbackEnabled(Z)V
  .line 214
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->Normal:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 218
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->setFocusableInTouchMode(Z)V
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 222
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonyPlmn()Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 223
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonySpn()Ljava/lang/CharSequence;
    move-result-object v2
  .line 221
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getCarrierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setCarrierText(Ljava/lang/CharSequence;)V
  .line 225
    return-void
  :L2
  .line 161
    const-string v3, "UnlockScreen"
    const-string v4, "landscape mode"
    invoke-static { v3, v4 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "layout"
    const-string v5, "lp32_keyguard_screen_unlock_landscape"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    goto/16 :L0
  :L3
    move v0, v2
  .line 208
    goto :L1
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
  .registers 2
  .prologue
  .line 36
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCancelPatternRunnable:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
  .registers 2
  .prologue
  .line 36
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    return-object v0
.end method

.method static synthetic access$608(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
  .registers 3
  .prologue
  .line 36
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mTotalFailedPatternAttempts:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mTotalFailedPatternAttempts:I
    return v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
  .registers 2
  .prologue
  .line 36
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$702(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;I)I
  .registers 2
  .prologue
  .line 36
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
    return p1
.end method

.method static synthetic access$708(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
  .registers 3
  .prologue
  .line 36
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;J)V
  .registers 4
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->handleAttemptLockout(J)V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Z
  .registers 2
  .prologue
  .line 36
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEnableFallback:Z
    return v0
.end method

.method private handleAttemptLockout(J)V
  .registers 10
  .prologue
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPattern()V
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setEnabled(Z)V
  .line 441
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
  .line 442
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;
    sub-long v2, p1, v2
    const-wide/16 v4, 1000
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;JJ)V
  .line 467
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->start()Landroid/os/CountDownTimer;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 468
    return-void
.end method

.method private refreshEmergencyButtonText()V
  .registers 3
  .prologue
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->updateEmergencyCallButtonState(Landroid/widget/Button;)V
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->updateEmergencyCallButtonState(Landroid/widget/Button;)V
  .line 230
    return-void
.end method

.method private updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
  .registers 6
  .prologue
    const/4 v3, 0
    const/16 v2, 8
  .line 104
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->ordinal()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 121
    return-void
  :L1
  .line 106
    const-string v0, "UnlockScreen"
    const-string v1, "mode normal"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
    goto :L0
  :L2
  .line 111
    const-string v0, "UnlockScreen"
    const-string v1, "mode ForgotLockPattern"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L0
  :L3
  .line 117
    const-string v0, "UnlockScreen"
    const-string v1, "mode VerifyUnlocked"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
    goto :L0
  .line 104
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
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 360
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 361
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 362
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setOnPatternListener(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;)V
  .line 364
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
  .line 242
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 243
    if-eqz v0, :L0
  .line 244
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLastPokeTime:J
    sub-long/2addr v2, v4
    const-wide/16 v4, 6900
    cmp-long v1, v2, v4
    if-lez v1, :L0
  .line 246
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLastPokeTime:J
  :L0
  .line 248
    return v0
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 312
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 281
    invoke-super { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onAttachedToWindow()V
  .line 287
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 290
    return-void
.end method

.method public onClockVisibilityChanged()V
  .registers 1
  .prologue
  .line 477
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 296
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 302
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 305
    return-void
.end method

.method public onDeviceProvisioned()V
  .registers 1
  .prologue
  .line 474
    return-void
.end method

.method public onKeyboardChange(Z)V
  .registers 2
  .prologue
  .line 308
    return-void
.end method

.method public onPause()V
  .registers 2
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCountdownTimer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCountdownTimer:Landroid/os/CountDownTimer;
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  .line 319
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCountdownTimer:Landroid/os/CountDownTimer;
  :L0
  .line 321
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 2
  .prologue
  .line 480
    return-void
.end method

.method public onPhoneStateChanged(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 471
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->refreshEmergencyButtonText()V
  .line 472
    return-void
.end method

.method public onRefreshBatteryInfo(ZZI)V
  .registers 5
  .prologue
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->onRefreshBatteryInfo(ZZI)V
  .line 256
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 4
  .prologue
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 266
    return-void
.end method

.method public onResume()V
  .registers 5
  .prologue
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->resetStatusInfo(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;)V
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->enableInput()V
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setEnabled(Z)V
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternView:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPattern()V
  .line 334
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mForgotPatternButton:Landroid/widget/Button;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->doesFallbackUnlockScreenExist()Z
    move-result v0
    if-eqz v0, :L3
  .line 335
    const/4 v0, 0
  :L0
  .line 334
    invoke-virtual { v1, v0 }, Landroid/widget/Button;->setVisibility(I)V
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getLockoutAttemptDeadline()J
    move-result-wide v0
  .line 339
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-eqz v2, :L1
  .line 340
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->handleAttemptLockout(J)V
  :L1
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->isVerifyUnlockOnly()Z
    move-result v0
    if-eqz v0, :L4
  .line 345
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
  :L2
  .line 353
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->refreshEmergencyButtonText()V
  .line 354
    return-void
  :L3
  .line 335
    const/4 v0, 4
    goto :L0
  :L4
  .line 346
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEnableFallback:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mTotalFailedPatternAttempts:I
    const/4 v1, 5
    if-lt v0, v1, :L5
  .line 348
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
    goto :L2
  :L5
  .line 350
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->Normal:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->updateFooter(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
    goto :L2
.end method

.method public onRingerModeChanged(I)V
  .registers 2
  .prologue
  .line 271
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 2
  .prologue
  .line 277
    return-void
.end method

.method public onTimeChanged()V
  .registers 2
  .prologue
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mStatusView:Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->onTimeChanged()V
  .line 261
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
  .prologue
  .line 368
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onWindowFocusChanged(Z)V
  .line 369
    if-eqz p1, :L0
  .line 371
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->onResume()V
  :L0
  .line 373
    return-void
.end method

.method public setEnableFallback(Z)V
  .registers 2
  .prologue
  .line 234
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->mEnableFallback:Z
  .line 235
    return-void
.end method
