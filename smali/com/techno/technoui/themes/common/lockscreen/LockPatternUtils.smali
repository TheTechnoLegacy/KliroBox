.class public final Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
.super Ljava/lang/Object;
.source "LockPatternUtils.java"

.field final static FAILED_ATTEMPTS_BEFORE_RESET:I = 20

.field public final static FAILED_ATTEMPTS_BEFORE_TIMEOUT:I = 5

.field final static FAILED_ATTEMPT_TIMEOUT_MS:J = 30000L

.field public final static ID_DEFAULT_STATUS_WIDGET:I = -2

.field final static ID_EMPTY:I = -3

.field final static MIN_LOCK_PATTERN_SIZE:I = 4

.field public final static MIN_PATTERN_REGISTER_FAIL:I = 3

.field private static sLockoutDeadline:J

.field private final mContext:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 61
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
  .line 63
    return-void
.end method

.method public static isSafeModeEnabled()Z
  .registers 1
  .prologue
  .line 70
    const/4 v0, 0
    return v0
.end method

.method private order()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List",
      "<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 4
  .prologue
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->ids(Landroid/content/Context;)Ljava/util/List;
    move-result-object v1
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->statusIndex(Landroid/content/Context;)I
    move-result v0
  .line 123
    if-ltz v0, :L0
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-le v0, v2, :L1
  :L0
  .line 124
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
  :L1
  .line 126
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 127
    const/4 v1, -2
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v2, v0, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 128
    return-object v2
.end method

.method private store(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .prologue
    const/4 v2, -1
  .line 132
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 134
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
    move v1, v2
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 135
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    const/4 v6, -2
    if-ne v5, v6, :L2
  .line 136
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v1
    move v0, v1
  :L1
    move v1, v0
  .line 140
    goto :L0
  :L2
  .line 137
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    if-lez v5, :L3
  .line 138
    invoke-interface { v3, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    move v0, v1
    goto :L1
  :L4
  .line 141
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v0
    if-ne v1, v0, :L6
  :L5
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->save(Landroid/content/Context;Ljava/util/List;)V
  .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;->setStatusIndex(Landroid/content/Context;I)V
  .line 146
    return-void
  :L6
    move v2, v1
    goto :L5
.end method

.method public addAppWidget(II)V
  .registers 6
  .prologue
  .line 149
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->order()Ljava/util/List;
    move-result-object v0
  .line 150
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 151
    const/4 v1, 0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    invoke-static { p2, v2 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 152
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->store(Ljava/util/List;)V
  .line 153
    return-void
.end method

.method public checkPattern(Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)Z"
    }
  .end annotation
  .registers 4
  .prologue
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->idx(Ljava/util/List;)[I
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->check(Landroid/content/Context;[I)Z
    move-result v0
    return v0
.end method

.method public getAppWidgets()[I
  .registers 5
  .prologue
  .line 112
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->order()Ljava/util/List;
    move-result-object v2
  .line 113
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v0
    new-array v3, v0, [I
  .line 114
    const/4 v0, 0
    move v1, v0
  :L0
    array-length v0, v3
    if-ge v1, v0, :L1
  .line 115
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    aput v0, v3, v1
  .line 114
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 117
    return-object v3
.end method

.method public getCurrentUser()I
  .registers 2
  .prologue
  .line 66
    const/4 v0, 0
    return v0
.end method

.method getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
  .registers 3
  .prologue
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    const-string v1, "device_policy"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/admin/DevicePolicyManager;
    return-object v0
.end method

.method public getFallbackAppWidgetId()I
  .registers 2
  .prologue
  .line 163
    const/4 v0, -1
    return v0
.end method

.method public getLockoutAttemptDeadline()J
  .registers 7
  .prologue
  .line 54
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
  .line 55
    sget-wide v2, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->sLockoutDeadline:J
    cmp-long v2, v2, v0
    if-ltz v2, :L0
    sget-wide v2, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->sLockoutDeadline:J
    const-wide/16 v4, 30000
    add-long/2addr v0, v4
    cmp-long v0, v2, v0
    if-lez v0, :L2
  :L0
  .line 56
    const-wide/16 v0, 0
  :L1
  .line 58
    return-wide v0
  :L2
    sget-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->sLockoutDeadline:J
    goto :L1
.end method

.method public getNextAlarm()Ljava/lang/String;
  .registers 3
  .prologue
  .line 83
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;-><init>(Landroid/content/Context;)V
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public isEmergencyCallCapable()Z
  .registers 5
  .prologue
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "config_voice_capable"
    const-string v2, "bool"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 88
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public isEmergencyCallEnabledWhileSimLocked()Z
  .registers 5
  .prologue
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "config_enableEmergencyCallWhileSimLocked"
    const-string v2, "bool"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 93
    if-eqz v0, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isSecure()Z
  .registers 2
  .prologue
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 40
    const/4 v0, 1
    return v0
.end method

.method public isVisiblePatternEnabled()Z
  .registers 2
  .prologue
  .line 36
    const/4 v0, 1
    return v0
.end method

.method public removeAppWidget(I)Z
  .registers 4
  .prologue
  .line 156
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->order()Ljava/util/List;
    move-result-object v0
  .line 157
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    move-result v1
  .line 158
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->store(Ljava/util/List;)V
  .line 159
    return v1
.end method

.method public resumeCall()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    const/4 v1, 0
  :L0
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->mContext:Landroid/content/Context;
    const-string v2, "telecom"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telecom/TelecomManager;
  .line 100
    if-eqz v0, :L4
    invoke-virtual { v0 }, Landroid/telecom/TelecomManager;->isInCall()Z
    move-result v2
    if-eqz v2, :L4
  .line 101
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/telecom/TelecomManager;->showInCallScreen(Z)V
  :L1
  .line 102
    const/4 v0, 1
  :L2
  .line 107
    return v0
  :L3
  .line 104
    move-exception v0
  :L4
    move v0, v1
  .line 107
    goto :L2
.end method

.method public setLockoutAttemptDeadline()J
  .registers 5
  .prologue
  .line 49
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    const-wide/16 v2, 30000
    add-long/2addr v0, v2
    sput-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->sLockoutDeadline:J
  .line 50
    sget-wide v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->sLockoutDeadline:J
    return-wide v0
.end method

.method public updateEmergencyCallButtonState(Landroid/widget/Button;IZZ)V
  .registers 6
  .prologue
  .line 178
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L2
    if-eqz p3, :L2
  .line 179
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setVisibility(I)V
  .line 185
    const/4 v0, 2
    if-ne p2, v0, :L3
  .line 186
    const-string v0, "lockscreen_emergency_call"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
  :L0
  .line 190
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setText(I)V
  :L1
  .line 191
    return-void
  :L2
  .line 181
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setVisibility(I)V
    goto :L1
  :L3
  .line 188
    const-string v0, "kg_emergency_call_label"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
.end method

.method public updateEmergencyCallButtonState(Landroid/widget/Button;IZZZ)V
  .registers 7
  .prologue
  .line 171
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->updateEmergencyCallButtonState(Landroid/widget/Button;IZZ)V
  .line 172
    if-eqz p5, :L0
  .line 173
    invoke-virtual { p1 }, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 175
    return-void
.end method

.method public writeFallbackAppWidgetId(I)V
  .registers 2
  .prologue
  .line 167
    return-void
.end method
