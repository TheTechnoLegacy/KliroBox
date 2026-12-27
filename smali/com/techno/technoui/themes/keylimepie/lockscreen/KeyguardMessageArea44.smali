.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;
.super Landroid/widget/TextView;
.source "KeyguardMessageArea44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$Helper;
  }
.end annotation

.field private final static ANNOUNCEMENT_DELAY:J = 250L

.field private final static ANNOUNCE_TOKEN:Ljava/lang/Object;

.field final static BATTERY_LOW_ICON:I = 0

.field final static CHARGING_ICON:I = 0

.field protected final static FADE_DURATION:I = 750

.field final static SECURITY_MESSAGE_DURATION:I = 5000

.field private final static TAG:Ljava/lang/String; = "KeyguardMessageArea44"

.field protected mBatteryCharged:Z

.field protected mBatteryIsLow:Z

.field mBatteryLevel:I

.field mCharging:Z

.field mClearMessageRunnable:Ljava/lang/Runnable;

.field private mHandler:Landroid/os/Handler;

.field private mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field mMessage:Ljava/lang/CharSequence;

.field private mSeparator:Ljava/lang/CharSequence;

.field mShowingBatteryInfo:Z

.field mShowingBouncer:Z

.field mShowingMessage:Z

.field mTimeout:J

.field mUpdateMonitor:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 46
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->ANNOUNCE_TOKEN:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 171
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 172
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 175
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 63
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBatteryInfo:Z
  .line 66
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBouncer:Z
  .line 69
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mCharging:Z
  .line 72
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryLevel:I
  .line 77
    const-wide/16 v0, 5000
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mTimeout:J
  .line 90
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mClearMessageRunnable:Ljava/lang/Runnable;
  .line 151
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 177
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 180
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mUpdateMonitor:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mUpdateMonitor:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 182
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mHandler:Landroid/os/Handler;
  .line 184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_text_message_separator"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mSeparator:Ljava/lang/CharSequence;
  .line 186
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
  .line 187
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;IZ)V
  .registers 3
  .prologue
  .line 44
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->hideMessage(IZ)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;I)V
  .registers 2
  .prologue
  .line 44
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->showMessage(I)V
    return-void
.end method

.method private varargs concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v2, 0
  .line 223
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 224
    aget-object v0, p1, v2
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 225
    aget-object v0, p1, v2
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L0
  .line 227
    const/4 v0, 1
  :L1
    array-length v2, p1
    if-ge v0, v2, :L4
  .line 228
    aget-object v2, p1, v0
  .line 229
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L3
  .line 230
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L2
  .line 231
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mSeparator:Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L2
  .line 233
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L3
  .line 227
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
  .line 236
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private getChargeInfo(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 252
    const/4 v0, 0
  .line 253
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingBatteryInfo:Z
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingMessage:Z
    if-nez v1, :L1
  .line 255
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mCharging:Z
    if-eqz v1, :L3
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryCharged:Z
    if-eqz v0, :L2
  .line 258
    const-string v0, "keyguard_charged"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
  :L0
  .line 259
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
  .line 257
    invoke-virtual { v1, v0, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 260
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L1
  .line 267
    return-object v0
  :L2
  .line 259
    const-string v0, "keyguard_plugged_in"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 261
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mBatteryIsLow:Z
    if-eqz v1, :L1
  .line 263
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_low_battery"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 264
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L1
.end method

.method private hideMessage(IZ)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 271
    if-lez p1, :L2
  .line 272
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 273
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 274
    if-eqz p2, :L0
  .line 275
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L0
  .line 282
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L1
  .line 289
    return-void
  :L2
  .line 284
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setAlpha(F)V
  .line 285
    if-eqz p2, :L1
  .line 286
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
    goto :L1
.end method

.method private showMessage(I)V
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
  .line 292
    if-lez p1, :L1
  .line 293
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 294
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 295
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L0
  .line 299
    return-void
  :L1
  .line 297
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setAlpha(F)V
    goto :L0
.end method

.method getCurrentMessage()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 240
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingMessage:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mMessage:Ljava/lang/CharSequence;
  :L0
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method getOwnerInfo()Ljava/lang/String;
  .registers 4
  .prologue
    const/4 v0, 1
  .line 244
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  .line 245
    const-string v2, "lock_screen_owner_info_enabled"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v2
    if-eqz v2, :L2
  :L0
  .line 247
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingMessage:Z
    if-nez v0, :L3
  .line 248
    const-string v0, "lock_screen_owner_info"
    invoke-static { v1, v0 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 247
    return-object v0
  :L2
  .line 245
    const/4 v0, 0
    goto :L0
  :L3
  .line 248
    const/4 v0, 0
    goto :L1
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 191
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isScreenOn()Z
    move-result v0
  .line 192
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setSelected(Z)V
  .line 193
    return-void
.end method

.method public securityMessageChanged()V
  .registers 9
  .prologue
  .line 196
    const/high16 v0, 0x3f800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setAlpha(F)V
  .line 197
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mShowingMessage:Z
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->update()V
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mClearMessageRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 200
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mTimeout:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L0
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mClearMessageRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mTimeout:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mHandler:Landroid/os/Handler;
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->ANNOUNCE_TOKEN:Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->mHandler:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44$AnnounceRunnable;-><init>(Landroid/view/View;Ljava/lang/CharSequence;)V
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->ANNOUNCE_TOKEN:Ljava/lang/Object;
  .line 205
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    const-wide/16 v6, 250
    add-long/2addr v4, v6
  .line 204
    invoke-virtual { v0, v1, v2, v4, v5 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z
  .line 206
    return-void
.end method

.method update()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 216
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 217
    const/4 v1, 3
    new-array v1, v1, [Ljava/lang/CharSequence;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getChargeInfo(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v2
    aput-object v2, v1, v4
    const/4 v2, 1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getOwnerInfo()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->getCurrentMessage()Ljava/lang/CharSequence;
    move-result-object v3
    aput-object v3, v1, v2
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 218
    iget v0, v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    invoke-virtual { p0, v0, v4, v4, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 219
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardMessageArea44;->setText(Ljava/lang/CharSequence;)V
  .line 220
    return-void
.end method
