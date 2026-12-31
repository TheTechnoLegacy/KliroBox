.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;
.super Landroid/widget/TextView;
.source "CarrierText44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
  }
.end annotation

.field private static mSeparator:Ljava/lang/CharSequence;

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 72
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 73
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
  .line 76
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 77
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 78
    return-void
.end method

.method private static concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 217
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 218
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L4
  :L1
  .line 219
    if-eqz v0, :L5
    if-eqz v1, :L5
  .line 220
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mSeparator:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  :L2
  .line 226
    return-object p0
  :L3
    move v0, v2
  .line 217
    goto :L0
  :L4
    move v1, v2
  .line 218
    goto :L1
  :L5
  .line 221
    if-nez v0, :L2
  .line 223
    if-eqz v1, :L6
    move-object p0, p1
  .line 224
    goto :L2
  :L6
  .line 226
    const-string p0, ""
    goto :L2
.end method

.method private getCarrierHelpTextForSimState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
  .line 232
    const/4 v0, 0
  .line 233
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    move-result-object v1
  .line 234
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->ordinal()I
    move-result v1
    packed-switch v1, :L5
  :L0
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
  :L1
  .line 236
    const-string v0, "keyguard_instructions_when_pattern_disabled"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L2
  .line 240
    const-string v0, "keyguard_missing_sim_instructions_long"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 244
    const-string v0, "keyguard_permanent_disabled_sim_instructions"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L4
  .line 248
    const-string v0, "keyguard_missing_sim_instructions"
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v0
    goto :L0
  .line 234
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
  .line 115
  .line 116
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    move-result-object v1
  .line 117
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->ordinal()I
    move-result v1
    packed-switch v1, :L8
  :L0
  .line 165
    return-object v0
  :L1
  .line 119
    invoke-static { p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L2
  .line 128
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_network_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 127
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L3
  .line 137
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_missing_sim_message_short"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 136
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L4
  .line 142
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_permanent_disabled_sim_message_short"
  .line 143
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
  .line 142
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L5
  .line 148
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_missing_sim_message_short"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 147
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L6
  .line 154
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_sim_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 153
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L7
  .line 160
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "keyguard_sim_puk_locked_message"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 159
    invoke-direct { p0, v0, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  .line 117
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

.method private getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
  .registers 4
  .prologue
  .line 184
    if-nez p1, :L1
  .line 185
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->Normal:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
  :L0
  .line 213
    return-object v0
  :L1
  .line 189
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isDeviceProvisioned()Z
    move-result v0
    if-nez v0, :L5
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p1, v0, :L2
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne p1, v0, :L5
  :L2
    const/4 v0, 1
  :L3
  .line 194
    if-eqz v0, :L4
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L4
  .line 195
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$2;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L14
  .line 213
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimMissing:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L5
  .line 189
    const/4 v0, 0
    goto :L3
  :L6
  .line 197
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimMissing:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L7
  .line 199
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L8
  .line 201
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimNotReady:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L9
  .line 203
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimLocked:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L10
  .line 205
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L11
  .line 207
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->Normal:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L12
  .line 209
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  :L13
  .line 211
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;->SimMissing:Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44$StatusMode;
    goto :L0
  .line 195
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
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L0
  .line 174
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->concatenate(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  :L0
  .line 176
    return-object p1
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 94
    invoke-super { p0 }, Landroid/widget/TextView;->onAttachedToWindow()V
  .line 95
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 96
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 100
    invoke-super { p0 }, Landroid/widget/TextView;->onDetachedFromWindow()V
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 102
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 86
    invoke-super { p0 }, Landroid/widget/TextView;->onFinishInflate()V
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "kg_text_message_separator"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->mSeparator:Ljava/lang/CharSequence;
  .line 88
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isScreenOn()Z
    move-result v0
  .line 89
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->setSelected(Z)V
  .line 90
    return-void
.end method

.method protected updateCarrierText(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 5
  .prologue
  .line 81
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->getCarrierTextForSimState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/CarrierText44;->setText(Ljava/lang/CharSequence;)V
  .line 82
    return-void
.end method
