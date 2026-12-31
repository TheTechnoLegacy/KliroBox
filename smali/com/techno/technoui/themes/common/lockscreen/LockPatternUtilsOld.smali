.class public final Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
.super Ljava/lang/Object;
.source "LockPatternUtilsOld.java"

.field final static FAILED_ATTEMPTS_BEFORE_RESET:I = 20

.field final static FAILED_ATTEMPTS_BEFORE_TIMEOUT:I = 5

.field final static FAILED_ATTEMPT_TIMEOUT_MS:J = 30000L

.field final static MIN_LOCK_PATTERN_SIZE:I = 4

.field final static MIN_PATTERN_REGISTER_FAIL:I = 3

.field private static sDeadline:J

.field private final mContext:Landroid/content/Context;

.field private final p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->mContext:Landroid/content/Context;
  .line 24
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-direct { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 25
    return-void
.end method

.method public static getCarrierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 87
    if-eqz p0, :L1
    if-nez p1, :L1
  :L0
  .line 94
    return-object p0
  :L1
  .line 89
    if-eqz p0, :L2
    if-eqz p1, :L2
  .line 90
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "|"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L0
  :L2
  .line 91
    if-nez p0, :L3
    if-eqz p1, :L3
    move-object p0, p1
  .line 92
    goto :L0
  :L3
  .line 94
    const-string p0, ""
    goto :L0
.end method

.method public checkPattern(Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<*>;)Z"
    }
  .end annotation
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L5
  .registers 10
  .prologue
    const/4 v1, 0
  :L0
  .line 42
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    new-array v3, v0, [I
    move v2, v1
  :L1
  .line 43
    array-length v0, v3
    if-ge v2, v0, :L2
  .line 44
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
  .line 45
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v5, "getRow"
    const/4 v6, 0
    new-array v6, v6, [Ljava/lang/Class;
    invoke-virtual { v0, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 46
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v5
    const-string v6, "getColumn"
    const/4 v7, 0
    new-array v7, v7, [Ljava/lang/Class;
    invoke-virtual { v5, v6, v7 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v5
  .line 47
    const/4 v6, 0
    new-array v6, v6, [Ljava/lang/Object;
    invoke-virtual { v0, v4, v6 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    mul-int/lit8 v6, v0, 3
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/Object;
    invoke-virtual { v5, v4, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v0, v6
    aput v0, v3, v2
  .line 43
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L1
  :L2
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->mContext:Landroid/content/Context;
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->check(Landroid/content/Context;[I)Z
  :L3
    move-result v0
  :L4
  .line 51
    return v0
  :L5
  .line 50
    move-exception v0
    move v0, v1
  .line 51
    goto :L4
.end method

.method public getLockoutAttemptDeadline()J
  .registers 7
  .prologue
  .line 61
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
  .line 62
    sget-wide v2, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->sDeadline:J
    cmp-long v2, v2, v0
    if-ltz v2, :L0
    sget-wide v2, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->sDeadline:J
    const-wide/16 v4, 30000
    add-long/2addr v0, v4
    cmp-long v0, v2, v0
    if-lez v0, :L2
  :L0
  .line 63
    const-wide/16 v0, 0
  :L1
  .line 65
    return-wide v0
  :L2
    sget-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->sDeadline:J
    goto :L1
.end method

.method public getNextAlarm()Ljava/lang/String;
  .registers 2
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method isEmergencyCallCapable()Z
  .registers 2
  .prologue
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallCapable()Z
    move-result v0
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 36
    const/4 v0, 1
    return v0
.end method

.method public isVisiblePatternEnabled()Z
  .registers 2
  .prologue
  .line 32
    const/4 v0, 1
    return v0
.end method

.method public p40()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .registers 2
  .prologue
  .line 28
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    return-object v0
.end method

.method public setLockoutAttemptDeadline()J
  .registers 5
  .prologue
  .line 56
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    const-wide/16 v2, 30000
    add-long/2addr v0, v2
    sput-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->sDeadline:J
  .line 57
    sget-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->sDeadline:J
    return-wide v0
.end method

.method public updateEmergencyCallButtonState(Landroid/widget/Button;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  .prologue
  .line 77
    const/4 v1, 0
  :L0
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->mContext:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getCallState()I
  :L1
    move-result v0
  :L2
  .line 83
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    const/4 v2, 1
    invoke-virtual { v1, p1, v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  .line 84
    return-void
  :L3
  .line 80
    move-exception v0
    move v0, v1
    goto :L2
.end method

.method updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  .registers 5
  .prologue
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->p40:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  .line 74
    return-void
.end method
