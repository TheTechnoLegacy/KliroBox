.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
.super Landroid/widget/LinearLayout;
.implements Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityView44;
.source "KeyguardPatternView44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static MIN_PATTERN_BEFORE_POKE_WAKELOCK:I = 2

.field private final static PATTERN_CLEAR_TIMEOUT_MS:I = 2000

.field private final static TAG:Ljava/lang/String; = "SecurityPatternView"

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_FIRST_DOTS_MS:I = 2000

.field private final static UNLOCK_PATTERN_WAKE_INTERVAL_MS:I = 7000

.field private mBouncerFrame:Landroid/graphics/drawable/Drawable;

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;

.field private mCancelPatternRunnable:Ljava/lang/Runnable;

.field private mCountdownTimer:Landroid/os/CountDownTimer;

.field private mEcaView:Landroid/view/View;

.field private mEnableFallback:Z

.field private mFailedPatternAttemptsSinceLastTimeout:I

.field private mForgotPatternButton:Landroid/widget/Button;

.field private mLastPokeTime:J

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;

.field private mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;

.field private mTempRect:Landroid/graphics/Rect;

.field private mTotalFailedPatternAttempts:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 87
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 88
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 91
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 50
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mFailedPatternAttemptsSinceLastTimeout:I
  .line 51
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTotalFailedPatternAttempts:I
  .line 52
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 65
    const-wide/16 v0, -7000
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLastPokeTime:J
  .line 70
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCancelPatternRunnable:Ljava/lang/Runnable;
  .line 75
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
  .line 92
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .registers 2
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Z
  .registers 2
  .prologue
  .line 33
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEnableFallback:Z
    return v0
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
  .registers 2
  .prologue
  .line 33
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Ljava/lang/Runnable;
  .registers 2
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCancelPatternRunnable:Ljava/lang/Runnable;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .registers 2
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    return-object v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;I)I
  .registers 2
  .prologue
  .line 33
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTotalFailedPatternAttempts:I
    return p1
.end method

.method static synthetic access$508(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
  .registers 3
  .prologue
  .line 33
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTotalFailedPatternAttempts:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTotalFailedPatternAttempts:I
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
  .registers 2
  .prologue
  .line 33
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;I)I
  .registers 2
  .prologue
  .line 33
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mFailedPatternAttemptsSinceLastTimeout:I
    return p1
.end method

.method static synthetic access$608(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
  .registers 3
  .prologue
  .line 33
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mFailedPatternAttemptsSinceLastTimeout:I
    add-int/lit8 v1, v0, 1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mFailedPatternAttemptsSinceLastTimeout:I
    return v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;J)V
  .registers 4
  .prologue
  .line 33
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->handleAttemptLockout(J)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
  .registers 2
  .prologue
  .line 33
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
  .registers 1
  .prologue
  .line 33
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->displayDefaultSecurityMessage()V
    return-void
.end method

.method private displayDefaultSecurityMessage()V
  .registers 4
  .prologue
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    const-string v1, "kg_pattern_instructions"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;->setMessage(IZ)V
  .line 208
    return-void
.end method

.method private handleAttemptLockout(J)V
  .registers 10
  .prologue
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setEnabled(Z)V
  .line 285
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
  .line 286
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEnableFallback:Z
    if-eqz v0, :L0
  .line 287
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
  :L0
  .line 290
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$3;
    sub-long v2, p1, v2
    const-wide/16 v4, 1000
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;JJ)V
  .line 312
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$3;->start()Landroid/os/CountDownTimer;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCountdownTimer:Landroid/os/CountDownTimer;
  .line 313
    return-void
.end method

.method private maybeEnableFallback(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 280
    return-void
.end method

.method private updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
  .registers 4
  .prologue
    const/16 v1, 8
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    if-nez v0, :L1
  :L0
  .line 157
    return-void
  :L1
  .line 144
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;->ordinal()I
    move-result v0
    packed-switch v0, :L5
    goto :L0
  :L2
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L0
  :L3
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L0
  :L4
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L0
  .line 144
  :L5
  .packed-switch 0
    :L2
    :L3
    :L4
  .end packed-switch
.end method

.method public cleanUp()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 217
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setOnPatternListener(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;)V
  .line 219
    return-void
.end method

.method public getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .registers 2
  .prologue
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    return-object v0
.end method

.method public hideBouncer(I)V
  .registers 5
  .prologue
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEcaView:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  .line 347
    invoke-static { v0, v1, v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;->hideBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .line 348
    return-void
.end method

.method public needsInput()Z
  .registers 2
  .prologue
  .line 317
    const/4 v0, 0
    return v0
.end method

.method protected onFinishInflate()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 104
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onFinishInflate()V
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    if-nez v0, :L4
  .line 106
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 108
    const-string v0, "lockPatternView"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setSaveEnabled(Z)V
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setFocusable(Z)V
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;
    const/4 v4, 0
    invoke-direct { v3, p0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;)V
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setOnPatternListener(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;)V
  .line 114
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isVisiblePatternEnabled()Z
    move-result v0
    if-nez v0, :L5
    move v0, v1
  :L1
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setInStealthMode(Z)V
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isTactileFeedbackEnabled()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setTactileFeedbackEnabled(Z)V
  .line 119
    const-string v0, "forgot_password_button"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    if-eqz v0, :L2
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    const-string v2, "kg_forgot_pattern_button_text"
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setText(I)V
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mForgotPatternButton:Landroid/widget/Button;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$2;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L2
  .line 130
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->setFocusableInTouchMode(Z)V
  .line 132
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->maybeEnableFallback(Landroid/content/Context;)V
  .line 133
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
  .line 134
    const-string v0, "keyguard_selector_fade_container"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEcaView:Landroid/view/View;
  .line 135
    const-string v0, "keyguard_bouncer_frame"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 136
    if-eqz v0, :L3
  .line 137
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  :L3
  .line 139
    return-void
  :L4
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    goto/16 :L0
  :L5
    move v0, v2
  .line 114
    goto :L1
.end method

.method public onPause()V
  .registers 2
  .prologue
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCountdownTimer:Landroid/os/CountDownTimer;
    if-eqz v0, :L0
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCountdownTimer:Landroid/os/CountDownTimer;
    invoke-virtual { v0 }, Landroid/os/CountDownTimer;->cancel()V
  .line 324
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCountdownTimer:Landroid/os/CountDownTimer;
  :L0
  .line 326
    return-void
.end method

.method public onResume(I)V
  .registers 2
  .prologue
  .line 330
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->reset()V
  .line 331
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v0, 0
  .line 161
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
  .line 164
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLastPokeTime:J
    sub-long/2addr v2, v4
  .line 165
    if-eqz v1, :L0
    const-wide/16 v4, 6900
    cmp-long v2, v2, v4
    if-lez v2, :L0
  .line 166
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLastPokeTime:J
  :L0
  .line 168
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v2, v0, v0, v0, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 169
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 170
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    invoke-virtual { p1, v2, v3 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 171
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v2, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    if-nez v2, :L1
    if-eqz v1, :L2
  :L1
    const/4 v0, 1
  :L2
  .line 172
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    neg-int v1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    neg-int v2, v2
    int-to-float v2, v2
    invoke-virtual { p1, v1, v2 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
  .line 173
    return v0
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
  .prologue
  .line 223
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onWindowFocusChanged(Z)V
  .line 224
    if-eqz p1, :L0
  .line 226
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->reset()V
  :L0
  .line 228
    return-void
.end method

.method public reset()V
  .registers 5
  .prologue
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->enableInput()V
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setEnabled(Z)V
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternView:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->getLockoutAttemptDeadline()J
    move-result-wide v0
  .line 184
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-eqz v2, :L2
  .line 185
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->handleAttemptLockout(J)V
  :L0
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->isVerifyUnlockOnly()Z
    move-result v0
    if-eqz v0, :L3
  .line 192
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;->VerifyUnlocked:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
  :L1
  .line 200
    return-void
  :L2
  .line 187
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->displayDefaultSecurityMessage()V
    goto :L0
  :L3
  .line 193
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEnableFallback:Z
    if-eqz v0, :L4
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mTotalFailedPatternAttempts:I
    const/4 v1, 5
    if-lt v0, v1, :L4
  .line 195
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
    goto :L1
  :L4
  .line 197
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;->Normal:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->updateFooter(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$FooterMode;)V
    goto :L1
.end method

.method public setKeyguardCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;)V
  .registers 2
  .prologue
  .line 95
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
  .line 96
    return-void
.end method

.method public setLockPatternUtils(Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;)V
  .registers 2
  .prologue
  .line 99
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 100
    return-void
.end method

.method public showBouncer(I)V
  .registers 5
  .prologue
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mSecurityMessageDisplay:Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mEcaView:Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->mBouncerFrame:Landroid/graphics/drawable/Drawable;
  .line 341
    invoke-static { v0, v1, v2, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewHelper44;->showBouncer(Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;Landroid/view/View;Landroid/graphics/drawable/Drawable;I)V
  .line 342
    return-void
.end method

.method public showUsabilityHint()V
  .registers 1
  .prologue
  .line 212
    return-void
.end method
