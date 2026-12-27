.class public Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;
.super Landroid/widget/Button;
.source "EmergencyButton.java"

.field private final static ACTION_EMERGENCY_DIAL:Ljava/lang/String; = "com.android.phone.EmergencyDialer.DIAL"

.field private final static EMERGENCY_CALL_TIMEOUT:I = 10000

.field mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mPowerManager:Landroid/os/PowerManager;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 58
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 59
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 62
    invoke-direct { p0, p1, p2 }, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 41
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
  .line 63
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .registers 3
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
    return-void
.end method

.method private updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .registers 9
  .prologue
    const/4 v4, 1
    const/4 v5, 0
  .line 110
  .line 111
    const/4 v0, 2
    if-ne p2, v0, :L1
    move v3, v4
  :L0
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-object v1, p0
    move v2, p2
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->updateEmergencyCallButtonState(Landroid/widget/Button;IZZZ)V
  .line 126
    return-void
  :L1
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L3
  .line 114
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->isSimLocked()Z
    move-result v0
  .line 115
    if-eqz v0, :L2
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallEnabledWhileSimLocked()Z
    move-result v3
    goto :L0
  :L2
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSecure()Z
    move-result v3
    goto :L0
  :L3
    move v3, v5
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 67
    invoke-super { p0 }, Landroid/widget/Button;->onAttachedToWindow()V
  .line 68
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->registerCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 69
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 73
    invoke-super { p0 }, Landroid/widget/Button;->onDetachedFromWindow()V
  .line 74
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mInfoCallback:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->removeCallback(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;)V
  .line 75
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 79
    invoke-super { p0 }, Landroid/widget/Button;->onFinishInflate()V
  .line 80
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 81
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "power"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mPowerManager:Landroid/os/PowerManager;
  .line 82
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton$2;-><init>(Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getPhoneState()I
    move-result v0
  .line 88
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitor;->getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v1
  .line 89
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 90
    return-void
.end method

.method public takeEmergencyCallAction()V
  .registers 3
  .prologue
  .line 98
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getCallState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->resumeCall()Z
  :L0
  .line 107
    return-void
  :L1
  .line 102
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.android.phone.EmergencyDialer.DIAL"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 103
    const/high16 v1, 0x10800000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 105
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lockscreen/EmergencyButton;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    goto :L0
.end method
