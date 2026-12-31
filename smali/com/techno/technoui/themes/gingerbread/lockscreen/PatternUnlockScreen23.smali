.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
.super Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;
.implements Lcom/techno/technoui/themes/common/lockscreen/KeyguardScreenP;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;,
    Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static MIN_PATTERN_BEFORE_POKE_WAKELOCK:I = 2

.field private final static PATTERN_CLEAR_TIMEOUT_MS:I = 2000

.field private final static TAG:Ljava/lang/String; = "UnlockScreen"

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_FIRST_DOTS_MS:I = 2000

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_MS:I = 7000

.field private mBatteryLevel:I

.field private mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;

.field private mCancelPatternRunnable:Ljava/lang/Runnable;

.field private mCarrier:Landroid/widget/TextView;

.field private mCountdownTimer:Landroid/os/CountDownTimer;

.field private mCreationOrientation:I

.field private mDate:Landroid/widget/TextView;

.field private mDateFormatString:Ljava/lang/String;

.field private mEmergencyAlone:Landroid/widget/Button;

.field private mEmergencyTogether:Landroid/widget/Button;

.field private mEnableFallback:Z

.field private mFailedPatternAttemptsSinceLastTimeout:I

.field private mFooterForgotPattern:Landroid/view/ViewGroup;

.field private mFooterNormal:Landroid/view/ViewGroup;

.field private mForgotPatternButton:Landroid/widget/Button;

.field private mInstructions:Ljava/lang/String;

.field private mLastPokeTime:J

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;

.field private mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;

.field private mNextAlarm:Ljava/lang/String;

.field private mPluggedIn:Z

.field private mShowingBatteryInfo:Z

.field private mStatus1:Landroid/widget/TextView;

.field private mStatus2:Landroid/widget/TextView;

.field private mStatusSep:Landroid/widget/TextView;

.field private mTotalFailedPatternAttempts:I

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/Configuration;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;I)V
  .registers 14
  .prologue
    const/4 v6, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 160
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;-><init>(Landroid/content/Context;)V
  .line 59
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 60
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mTotalFailedPatternAttempts:I
  .line 61
    iput-object v6, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 78
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
  .line 81
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mPluggedIn:Z
  .line 84
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mBatteryLevel:I
  .line 86
    iput-object v6, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
  .line 88
    iput-object v6, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
  .line 105
    const-wide/16 v4, -7000
    iput-wide v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLastPokeTime:J
  .line 110
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCancelPatternRunnable:Ljava/lang/Runnable;
  .line 161
    iput-object p3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 162
    iput-object p4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 163
    iput-object p5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 164
    iput p6, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mTotalFailedPatternAttempts:I
  .line 165
    rem-int/lit8 v0, p6, 5
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 174
    iget v0, p2, Landroid/content/res/Configuration;->orientation:I
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCreationOrientation:I
  .line 176
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 177
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCreationOrientation:I
    const/4 v4, 2
    if-eq v3, v4, :L2
  .line 178
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "layout"
    const-string v5, "lp23_keyguard_screen_unlock_portrait"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  :L0
  .line 183
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "carrier"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCarrier:Landroid/widget/TextView;
  .line 184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "date"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mDate:Landroid/widget/TextView;
  .line 186
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp23_full_wday_month_day_no_year"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mDateFormatString:Ljava/lang/String;
  .line 187
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->refreshTimeAndDateDisplay()V
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "status1"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
  .line 190
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "statusSep"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
  .line 191
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "status2"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
  .line 193
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->resetStatusInfo()V
  .line 196
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "lockPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "footerNormal"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterNormal:Landroid/view/ViewGroup;
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "footerForgotPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterForgotPattern:Landroid/view/ViewGroup;
  .line 202
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$2;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$2;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .line 208
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "id"
    const-string v5, "emergencyCallAlone"
    invoke-static { v0, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyAlone:Landroid/widget/Button;
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setFocusable(Z)V
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 211
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v4, "id"
    const-string v5, "emergencyCallTogether"
    invoke-static { v0, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyTogether:Landroid/widget/Button;
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setFocusable(Z)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 214
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->refreshEmergencyButtonText()V
  .line 216
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "forgotPattern"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mForgotPatternButton:Landroid/widget/Button;
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp23_lockscreen_forgot_pattern_button_text"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setText(I)V
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mForgotPatternButton:Landroid/widget/Button;
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$3;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
    invoke-virtual { v0, v3 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->setDefaultTouchRecepient(Landroid/view/View;)V
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setSaveEnabled(Z)V
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setFocusable(Z)V
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;
    invoke-direct { v3, p0, v6 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;)V
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setOnPatternListener(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;)V
  .line 234
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isVisiblePatternEnabled()Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L1
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setInStealthMode(Z)V
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->isTactileFeedbackEnabled()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setTactileFeedbackEnabled(Z)V
  .line 240
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
  .line 242
    invoke-virtual { p4, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 243
    invoke-virtual { p4, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 244
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->setFocusableInTouchMode(Z)V
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCarrier:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSelected(Z)V
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCarrier:Landroid/widget/TextView;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCarrier:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 253
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonyPlmn()Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 254
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonySpn()Ljava/lang/CharSequence;
    move-result-object v2
  .line 252
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getCarrierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 251
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 255
    return-void
  :L2
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "layout"
    const-string v5, "lp23_keyguard_screen_unlock_landscape"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    goto/16 :L0
  :L3
    move v0, v2
  .line 234
    goto :L1
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Z
  .registers 2
  .prologue
  .line 40
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEnableFallback:Z
    return v0
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
  .registers 2
  .prologue
  .line 40
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCancelPatternRunnable:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .registers 2
  .prologue
  .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    return-object v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .registers 1
  .prologue
  .line 40
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateStatusLines()V
    return-void
.end method

.method static synthetic access$708(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
  .registers 3
  .prologue
  .line 40
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mTotalFailedPatternAttempts:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mTotalFailedPatternAttempts:I
    return v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
  .registers 2
  .prologue
  .line 40
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;I)I
  .registers 2
  .prologue
  .line 40
    iput p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
    return p1
.end method

.method static synthetic access$808(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
  .registers 3
  .prologue
  .line 40
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;J)V
  .registers 4
  .prologue
  .line 40
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->handleAttemptLockout(J)V
    return-void
.end method

.method private handleAttemptLockout(J)V
  .registers 10
  .prologue
  .line 544
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPattern()V
  .line 545
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setEnabled(Z)V
  .line 546
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
  .line 547
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;
    sub-long v2, p1, v2
    const-wide/16 v4, 1000
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;JJ)V
  .line 571
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->start()Landroid/os/CountDownTimer;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 572
    return-void
.end method

.method private refreshEmergencyButtonText()V
  .registers 3
  .prologue
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyAlone:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->updateEmergencyCallButtonState(Landroid/widget/Button;)V
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEmergencyTogether:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->updateEmergencyCallButtonState(Landroid/widget/Button;)V
  .line 260
    return-void
.end method

.method private refreshTimeAndDateDisplay()V
  .registers 4
  .prologue
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mDate:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mDateFormatString:Ljava/lang/String;
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 346
    return-void
.end method

.method private resetStatusInfo()V
  .registers 2
  .prologue
  .line 268
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDevicePluggedIn()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mPluggedIn:Z
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getBatteryLevel()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mBatteryLevel:I
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
  .line 273
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateStatusLines()V
  .line 274
    return-void
.end method

.method private updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
  .registers 5
  .prologue
    const/4 v2, 0
    const/16 v1, 8
  .line 128
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->ordinal()I
    move-result v0
    packed-switch v0, :L4
  :L0
  .line 142
    return-void
  :L1
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
    goto :L0
  :L2
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L0
  :L3
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterNormal:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mFooterForgotPattern:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
    goto :L0
  .line 128
  :L4
  .packed-switch 0
    :L1
    :L2
    :L3
  .end packed-switch
.end method

.method private updateStatusLines()V
  .registers 9
  .prologue
    const/4 v7, 1
    const/16 v5, 8
    const/4 v6, 0
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
    if-eqz v0, :L3
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mInstructions:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  :L0
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 341
    return-void
  :L2
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
  .line 284
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_lock"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 283
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
    goto :L0
  :L3
  .line 290
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
    if-nez v0, :L7
  .line 292
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mPluggedIn:Z
    if-eqz v0, :L6
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L5
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_charged"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_charging"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L1
  :L5
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_plugged_in"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    new-array v3, v7, [Ljava/lang/Object;
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mBatteryLevel:I
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v3, v6
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L6
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_low_battery"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L7
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
    if-eqz v0, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
    if-nez v0, :L8
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_alarm"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 312
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 313
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 314
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L1
  :L8
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
    if-eqz v0, :L11
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
    if-eqz v0, :L11
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mNextAlarm:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 320
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_battery_short"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    new-array v3, v7, [Ljava/lang/Object;
    const/16 v4, 100
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mBatteryLevel:I
  .line 321
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v3, v6
  .line 319
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_alarm"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 323
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mPluggedIn:Z
    if-eqz v0, :L10
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_charging"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  :L9
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L1
  :L10
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v6, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
    goto :L9
  :L11
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "string"
    const-string v3, "lp23_lockscreen_pattern_instructions"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(I)V
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "lp23_ic_lock_idle_lock"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1, v6, v6, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatusSep:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mStatus2:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L1
.end method

.method public cleanUp()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 475
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 476
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 477
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
  .line 478
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
  .line 354
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 355
    if-eqz v0, :L0
  .line 356
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLastPokeTime:J
    sub-long/2addr v2, v4
    const-wide/16 v4, 6900
    cmp-long v1, v2, v4
    if-lez v1, :L0
  .line 358
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLastPokeTime:J
  :L0
  .line 360
    return v0
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 428
    const/4 v0, 0
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 397
    invoke-super { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onAttachedToWindow()V
  .line 403
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 406
    return-void
.end method

.method public onClockVisibilityChanged()V
  .registers 1
  .prologue
  .line 581
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 412
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 418
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCreationOrientation:I
    if-eq v0, v1, :L0
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->recreateMe(Landroid/content/res/Configuration;)V
  :L0
  .line 421
    return-void
.end method

.method public onDeviceProvisioned()V
  .registers 1
  .prologue
  .line 578
    return-void
.end method

.method public onKeyboardChange(Z)V
  .registers 2
  .prologue
  .line 424
    return-void
.end method

.method public onPause()V
  .registers 2
  .prologue
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCountdownTimer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCountdownTimer:Landroid/os/CountDownTimer;
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  .line 435
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCountdownTimer:Landroid/os/CountDownTimer;
  :L0
  .line 437
    return-void
.end method

.method public onPhoneStateChanged(I)V
  .registers 2
  .prologue
  .line 584
    return-void
.end method

.method public onPhoneStateChanged(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 575
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->refreshEmergencyButtonText()V
  .line 576
    return-void
.end method

.method public onRefreshBatteryInfo(ZZI)V
  .registers 4
  .prologue
  .line 368
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mShowingBatteryInfo:Z
  .line 369
    iput-boolean p2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mPluggedIn:Z
  .line 370
    iput p3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mBatteryLevel:I
  .line 371
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateStatusLines()V
  .line 372
    return-void
.end method

.method public onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCarrier:Landroid/widget/TextView;
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getCarrierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 382
    return-void
.end method

.method public onResume()V
  .registers 5
  .prologue
  .line 442
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->resetStatusInfo()V
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->enableInput()V
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setEnabled(Z)V
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternView:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPattern()V
  .line 450
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mForgotPatternButton:Landroid/widget/Button;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->doesFallbackUnlockScreenExist()Z
    move-result v0
    if-eqz v0, :L3
  .line 451
    const/4 v0, 0
  :L0
  .line 450
    invoke-virtual { v1, v0 }, Landroid/widget/Button;->setVisibility(I)V
  .line 454
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getLockoutAttemptDeadline()J
    move-result-wide v0
  .line 455
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-eqz v2, :L1
  .line 456
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->handleAttemptLockout(J)V
  :L1
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mCallback:Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->isVerifyUnlockOnly()Z
    move-result v0
    if-eqz v0, :L4
  .line 461
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
  :L2
  .line 469
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->refreshEmergencyButtonText()V
  .line 470
    return-void
  :L3
  .line 451
    const/4 v0, 4
    goto :L0
  :L4
  .line 462
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEnableFallback:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mTotalFailedPatternAttempts:I
    const/4 v1, 5
    if-lt v0, v1, :L5
  .line 464
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
    goto :L2
  :L5
  .line 466
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->updateFooter(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
    goto :L2
.end method

.method public onRingerModeChanged(I)V
  .registers 2
  .prologue
  .line 387
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 2
  .prologue
  .line 393
    return-void
.end method

.method public onTimeChanged()V
  .registers 1
  .prologue
  .line 376
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->refreshTimeAndDateDisplay()V
  .line 377
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
  .prologue
  .line 482
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LinearLayoutWithDefaultTouchRecepientP;->onWindowFocusChanged(Z)V
  .line 483
    if-eqz p1, :L0
  .line 485
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->onResume()V
  :L0
  .line 487
    return-void
.end method

.method public setEnableFallback(Z)V
  .registers 2
  .prologue
  .line 264
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->mEnableFallback:Z
  .line 265
    return-void
.end method
