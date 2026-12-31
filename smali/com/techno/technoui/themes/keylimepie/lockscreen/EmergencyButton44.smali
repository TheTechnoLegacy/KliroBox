.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;
.super Landroid/widget/Button;
.source "EmergencyButton44.java"

.field private final static ACTION_EMERGENCY_DIAL:Ljava/lang/String; = "com.android.phone.EmergencyDialer.DIAL"

.field private final static EMERGENCY_CALL_TIMEOUT:I = 10000

.field mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;

.field private mPowerManager:Landroid/os/PowerManager;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 59
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 60
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 63
    invoke-direct { p0, p1, p2 }, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 42
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 64
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .registers 3
  .prologue
  .line 37
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
    return-void
.end method

.method private updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 113
  .line 114
    const/4 v0, 2
    if-ne p2, v0, :L1
  .line 115
    const/4 v0, 1
  :L0
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v2, p0, p2, v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->updateEmergencyCallButtonState(Landroid/widget/Button;IZZ)V
  .line 128
    return-void
  :L1
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L3
  .line 117
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isSimLocked()Z
    move-result v0
  .line 118
    if-eqz v0, :L2
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isEmergencyCallEnabledWhileSimLocked()Z
    move-result v0
    goto :L0
  :L2
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSecure()Z
    move-result v0
    goto :L0
  :L3
    move v0, v1
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 68
    invoke-super { p0 }, Landroid/widget/Button;->onAttachedToWindow()V
  .line 69
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 70
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 74
    invoke-super { p0 }, Landroid/widget/Button;->onDetachedFromWindow()V
  .line 75
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mInfoCallback:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 76
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 80
    invoke-super { p0 }, Landroid/widget/Button;->onFinishInflate()V
  .line 81
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 82
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "power"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mPowerManager:Landroid/os/PowerManager;
  .line 83
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 88
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getPhoneState()I
    move-result v0
  .line 89
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v1
  .line 90
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->updateEmergencyCallButton(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;I)V
  .line 91
    return-void
.end method

.method public takeEmergencyCallAction()V
  .registers 3
  .prologue
  .line 99
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getCallState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->resumeCall()Z
  :L0
  .line 110
    return-void
  :L1
  .line 104
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->reportEmergencyCallAction(Z)V
  .line 105
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.android.phone.EmergencyDialer.DIAL"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 106
    const/high16 v1, 0x10800000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 108
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/EmergencyButton44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    goto :L0
.end method
