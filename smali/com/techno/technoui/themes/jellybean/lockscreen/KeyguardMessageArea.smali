.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;
.super Landroid/widget/TextView;
.source "KeyguardMessageArea.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$Helper;
  }
.end annotation

.field final static BATTERY_LOW_ICON:I = 0

.field final static CHARGING_ICON:I = 0

.field protected final static FADE_DURATION:I = 750

.field final static SECURITY_MESSAGE_DURATION:I = 5000

.field protected mBatteryCharged:Z

.field protected mBatteryIsLow:Z

.field mBatteryLevel:I

.field mCharging:Z

.field mClearMessageRunnable:Ljava/lang/Runnable;

.field private mHandler:Landroid/os/Handler;

.field private mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;

.field mMessage:Ljava/lang/CharSequence;

.field private mSeparator:Ljava/lang/CharSequence;

.field mShowingBatteryInfo:Z

.field mShowingBouncer:Z

.field mShowingMessage:Z

.field mTimeout:J

.field mUpdateMonitor:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 148
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 149
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 152
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 47
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBatteryInfo:Z
  .line 50
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBouncer:Z
  .line 53
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mCharging:Z
  .line 56
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryLevel:I
  .line 61
    const-wide/16 v0, 5000
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mTimeout:J
  .line 71
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mClearMessageRunnable:Ljava/lang/Runnable;
  .line 132
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$2;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
  .line 155
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setSelected(Z)V
  .line 158
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mUpdateMonitor:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mUpdateMonitor:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->registerCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 160
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mHandler:Landroid/os/Handler;
  .line 162
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_text_message_separator"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mSeparator:Ljava/lang/CharSequence;
  .line 164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
  .line 165
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;IZ)V
  .registers 3
  .prologue
  .line 39
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->hideMessage(IZ)V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;I)V
  .registers 2
  .prologue
  .line 39
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->showMessage(I)V
    return-void
.end method

.method private varargs concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v2, 0
  .line 193
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 194
    aget-object v0, p1, v2
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 195
    aget-object v0, p1, v2
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L0
  .line 197
    const/4 v0, 1
  :L1
    array-length v2, p1
    if-ge v0, v2, :L4
  .line 198
    aget-object v2, p1, v0
  .line 199
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L3
  .line 200
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L2
  .line 201
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mSeparator:Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L2
  .line 203
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L3
  .line 197
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
  .line 206
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private getChargeInfo(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 222
    const/4 v0, 0
  .line 223
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingBatteryInfo:Z
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingMessage:Z
    if-nez v1, :L1
  .line 225
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mCharging:Z
    if-eqz v1, :L3
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryCharged:Z
    if-eqz v0, :L2
  .line 228
    const-string v0, "lockscreen_charged"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
  :L0
  .line 229
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
  .line 227
    invoke-virtual { v1, v0, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 230
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L1
  .line 238
    return-object v0
  :L2
  .line 229
    const-string v0, "lockscreen_plugged_in"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 231
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mBatteryIsLow:Z
    if-eqz v1, :L1
  .line 233
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_low_battery"
  .line 234
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
  .line 233
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 235
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L1
.end method

.method private hideMessage(IZ)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 242
    if-lez p1, :L2
  .line 243
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 244
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 245
    if-eqz p2, :L0
  .line 246
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea$3;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L0
  .line 253
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L1
  .line 260
    return-void
  :L2
  .line 255
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setAlpha(F)V
  .line 256
    if-eqz p2, :L1
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
    goto :L1
.end method

.method private showMessage(I)V
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
  .line 263
    if-lez p1, :L1
  .line 264
    const-string v0, "alpha"
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 265
    int-to-long v2, p1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 266
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L0
  .line 270
    return-void
  :L1
  .line 268
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setAlpha(F)V
    goto :L0
.end method

.method getCurrentMessage()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 210
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingMessage:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mMessage:Ljava/lang/CharSequence;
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
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  .line 215
    const-string v2, "lock_screen_owner_info_enabled"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v2
    if-eqz v2, :L2
  :L0
  .line 217
    if-eqz v0, :L3
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingMessage:Z
    if-nez v0, :L3
  .line 218
    const-string v0, "lock_screen_owner_info"
    invoke-static { v1, v0 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L1
  .line 217
    return-object v0
  :L2
  .line 215
    const/4 v0, 0
    goto :L0
  :L3
  .line 218
    const/4 v0, 0
    goto :L1
.end method

.method public securityMessageChanged()V
  .registers 5
  .prologue
  .line 168
    const/high16 v0, 0x3f800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setAlpha(F)V
  .line 169
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mShowingMessage:Z
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->update()V
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mClearMessageRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 172
    iget-wide v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mTimeout:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L0
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mClearMessageRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->mTimeout:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
  .line 175
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->announceForAccessibility(Ljava/lang/CharSequence;)V
  .line 176
    return-void
.end method

.method update()V
  .registers 6
  .prologue
    const/4 v4, 0
  .line 186
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 187
    const/4 v1, 3
    new-array v1, v1, [Ljava/lang/CharSequence;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getChargeInfo(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v2
    aput-object v2, v1, v4
    const/4 v2, 1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getOwnerInfo()Ljava/lang/String;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->getCurrentMessage()Ljava/lang/CharSequence;
    move-result-object v3
    aput-object v3, v1, v2
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 188
    iget v0, v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    invoke-virtual { p0, v0, v4, v4, v4 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 189
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardMessageArea;->setText(Ljava/lang/CharSequence;)V
  .line 190
    return-void
.end method
