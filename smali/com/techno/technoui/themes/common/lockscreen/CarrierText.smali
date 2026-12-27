.class public Lcom/techno/technoui/themes/common/lockscreen/CarrierText;
.super Landroid/widget/TextView;
.source "CarrierText.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  }
.end annotation

.field private static mSeparator:Ljava/lang/CharSequence;

.field private mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 64
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 65
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
  .line 68
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/CarrierText;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
  .line 69
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 70
    return-void
.end method

.method private static concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 213
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 214
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L4
  :L1
  .line 215
    if-eqz v0, :L5
    if-eqz v1, :L5
  .line 216
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mSeparator:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L2
  .line 222
    return-object p0
  :L3
    move v0, v2
  .line 213
    goto :L0
  :L4
    move v1, v2
  .line 214
    goto :L1
  :L5
  .line 217
    if-nez v0, :L2
  .line 219
    if-eqz v1, :L6
    move-object p0, p1
  .line 220
    goto :L2
  :L6
  .line 222
    const-string p0, ""
    goto :L2
.end method

.method private getCarrierHelpTextForSimState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
  .line 228
    const/4 v0, 0
  .line 229
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    move-result-object v1
  .line 230
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->ordinal()I
    move-result v1
    packed-switch v1, :L5
  :L0
  .line 253
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
  :L1
  .line 232
    const-string v0, "lockscreen_instructions_when_pattern_disabled"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L2
  .line 236
    const-string v0, "lockscreen_missing_sim_instructions_long"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 240
    const-string v0, "lockscreen_permanent_disabled_sim_instructions"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L4
  .line 244
    const-string v0, "lockscreen_missing_sim_instructions"
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  .line 230
  :L5
  .packed-switch 1
    :L1
    :L2
    :L4
    :L0
    :L0
    :L3
  .end packed-switch
.end method

.method private getCarrierTextForSimState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v0, 0
  .line 111
  .line 112
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    move-result-object v1
  .line 113
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->ordinal()I
    move-result v1
    packed-switch v1, :L8
  :L0
  .line 161
    return-object v0
  :L1
  .line 115
    invoke-static { p2, p3 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L2
  .line 124
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_network_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 123
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L3
  .line 133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_missing_sim_message_short"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 132
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L4
  .line 138
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_permanent_disabled_sim_message_short"
  .line 139
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
  .line 138
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L5
  .line 144
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_missing_sim_message_short"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 143
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L6
  .line 150
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_sim_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 149
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L7
  .line 156
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "lockscreen_sim_puk_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 155
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  .line 113
  :L8
  .packed-switch 0
    :L1
    :L2
    :L3
    :L5
    :L7
    :L6
    :L4
    :L0
  .end packed-switch
.end method

.method private getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  .registers 4
  .prologue
  .line 180
    if-nez p1, :L1
  .line 181
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->Normal:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
  :L0
  .line 209
    return-object v0
  :L1
  .line 185
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->isDeviceProvisioned()Z
    move-result v0
    if-nez v0, :L5
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p1, v0, :L2
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne p1, v0, :L5
  :L2
    const/4 v0, 1
  :L3
  .line 190
    if-eqz v0, :L4
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L4
  .line 191
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$2;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L14
  .line 209
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L5
  .line 185
    const/4 v0, 0
    goto :L3
  :L6
  .line 193
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L7
  .line 195
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L8
  .line 197
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimNotReady:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L9
  .line 199
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L10
  .line 201
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L11
  .line 203
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->Normal:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L12
  .line 205
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  :L13
  .line 207
    sget-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;->SimMissing:Lcom/techno/technoui/themes/common/lockscreen/CarrierText$StatusMode;
    goto :L0
  .line 191
  :L14
  .packed-switch 1
    :L6
    :L7
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
  .end packed-switch
.end method

.method private makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L0
  .line 170
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  :L0
  .line 172
    return-object p1
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 90
    invoke-super { p0 }, Landroid/widget/TextView;->onAttachedToWindow()V
  .line 91
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->registerCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 92
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 96
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 97
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->removeCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 98
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 83
    invoke-super { p0 }, Landroid/widget/TextView;->onFinishInflate()V
  .line 84
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_text_message_separator"
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->mSeparator:Ljava/lang/CharSequence;
  .line 85
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->setSelected(Z)V
  .line 86
    return-void
.end method

.method protected updateCarrierText(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 73
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->getCarrierTextForSimState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
  .line 75
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/CarrierText;->setText(Ljava/lang/CharSequence;)V
  .line 79
    return-void
  :L1
  .line 75
    const/4 v0, 0
    goto :L0
.end method
