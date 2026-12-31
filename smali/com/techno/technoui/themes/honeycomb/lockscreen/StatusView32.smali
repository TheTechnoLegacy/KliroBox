.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
.super Ljava/lang/Object;
.source "StatusView32.java"

.field public final static BATTERY_LOW_ICON:I

.field public final static CHARGING_ICON:I

.field public final static LOCK_ICON:I

.field public final ALARM_ICON:I

.field private mAlarmStatus:Landroid/widget/TextView;

.field private mBatteryLevel:I

.field private mCarrier:Landroid/widget/TextView;

.field private mDate:Landroid/widget/TextView;

.field private mDateFormatString:Ljava/lang/String;

.field private mHasCarrier:Z

.field private mHasDate:Z

.field private mHelpIconId:I

.field private mHelpMessageId:I

.field private mInstructions:Ljava/lang/String;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;

.field private mPluggedIn:Z

.field private mPropertyOf:Landroid/widget/TextView;

.field private mShowingBatteryInfo:Z

.field private mStatus1:Landroid/widget/TextView;

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.field private mView:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;)V
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 90
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mShowingBatteryInfo:Z
  .line 33
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPluggedIn:Z
  .line 36
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mBatteryLevel:I
  .line 38
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mInstructions:Ljava/lang/String;
  .line 91
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
  .line 92
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "drawable"
    const-string v4, "lp32_ic_lock_idle_alarm"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->ALARM_ICON:I
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "carrier"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    if-eqz v0, :L3
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHasCarrier:Z
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "date"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mDate:Landroid/widget/TextView;
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mDate:Landroid/widget/TextView;
    if-eqz v0, :L4
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHasDate:Z
  .line 97
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_full_wday_month_day_no_year"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mDateFormatString:Ljava/lang/String;
  .line 98
    iput-object p3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
  .line 99
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 101
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->refreshTimeAndDateDisplay()V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "status1"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "id"
    const-string v4, "alarm_status"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->ALARM_ICON:I
    invoke-virtual { v0, v3, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "id"
    const-string v3, "propertyOf"
    invoke-static { v0, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPropertyOf:Landroid/widget/TextView;
  .line 108
    invoke-virtual { p0, p2, p3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->resetStatusInfo(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;)V
  .line 111
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHasCarrier:Z
    if-eqz v0, :L2
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSelected(Z)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L2
  .line 115
    return-void
  :L3
    move v0, v2
  .line 94
    goto/16 :L0
  :L4
    move v0, v2
  .line 96
    goto/16 :L1
.end method

.method private findViewById(I)Landroid/view/View;
  .registers 3
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method onRefreshBatteryInfo(ZZI)V
  .registers 5
  .prologue
  .line 72
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mShowingBatteryInfo:Z
  .line 73
    iput-boolean p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPluggedIn:Z
  .line 74
    iput p3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mBatteryLevel:I
  .line 75
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 76
    return-void
.end method

.method onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 4
  .prologue
  .line 86
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getCarrierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setCarrierText(Ljava/lang/CharSequence;)V
  .line 87
    return-void
.end method

.method public onRingerModeChanged(I)V
  .registers 2
  .prologue
  .line 83
    return-void
.end method

.method onTimeChanged()V
  .registers 1
  .prologue
  .line 79
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->refreshTimeAndDateDisplay()V
  .line 80
    return-void
.end method

.method refreshTimeAndDateDisplay()V
  .registers 4
  .prologue
  .line 223
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHasDate:Z
    if-eqz v0, :L0
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mDate:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mDateFormatString:Ljava/lang/String;
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 226
    return-void
.end method

.method resetStatusInfo(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;)V
  .registers 4
  .prologue
  .line 118
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mInstructions:Ljava/lang/String;
  .line 119
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mShowingBatteryInfo:Z
  .line 120
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDevicePluggedIn()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPluggedIn:Z
  .line 121
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getBatteryLevel()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mBatteryLevel:I
  .line 122
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 123
    return-void
.end method

.method setCarrierText(I)V
  .registers 3
  .prologue
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(I)V
  .line 139
    return-void
.end method

.method setCarrierText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 69
    return-void
.end method

.method setCarrierText(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mCarrier:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 142
    return-void
.end method

.method setHelpMessage(II)V
  .registers 3
  .prologue
  .line 218
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHelpMessageId:I
  .line 219
    iput p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHelpIconId:I
  .line 220
    return-void
.end method

.method setInstructionText(I)V
  .registers 4
  .prologue
    const/4 v0, 0
  .line 126
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(I)V
  .line 127
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v0, v0, v0 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 128
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    if-eqz p1, :L1
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 129
    return-void
  :L1
  .line 128
    const/4 v0, 4
    goto :L0
.end method

.method setInstructionText(Ljava/lang/String;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v1, v0, v0, v0, v0 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 134
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L0
    const/4 v0, 4
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 135
    return-void
.end method

.method setInstructions(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 62
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mInstructions:Ljava/lang/String;
  .line 63
    return-void
.end method

.method updateStatusLines(Z)V
  .registers 9
  .prologue
    const/4 v3, 1
    const/4 v2, 4
    const/4 v1, 0
  .line 152
    if-nez p1, :L5
  .line 153
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    if-eqz p1, :L3
    move v0, v1
  :L0
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
    if-eqz p1, :L4
  :L1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L2
  .line 215
    return-void
  :L3
    move v0, v2
  .line 153
    goto :L0
  :L4
    move v1, v2
  .line 154
    goto :L1
  :L5
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPropertyOf:Landroid/widget/TextView;
    if-eqz v0, :L8
  .line 160
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
  .line 161
    const-string v4, "lock_screen_owner_info"
    invoke-static { v0, v4 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 162
    const-string v5, "lock_screen_owner_info_enabled"
    invoke-static { v0, v5, v3 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L10
    move v0, v3
  :L6
  .line 165
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPropertyOf:Landroid/widget/TextView;
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 166
    iget-object v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPropertyOf:Landroid/widget/TextView;
    if-eqz v0, :L11
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L11
    move v0, v1
  :L7
    invoke-virtual { v5, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L8
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mLockPatternUtils:Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->getNextAlarm()Ljava/lang/String;
    move-result-object v0
  .line 172
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L12
  .line 173
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L9
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mInstructions:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L13
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mInstructions:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L2
  :L10
    move v0, v1
  .line 162
    goto :L6
  :L11
    move v0, v2
  .line 167
    goto :L7
  :L12
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L9
  :L13
  .line 185
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mShowingBatteryInfo:Z
    if-eqz v0, :L18
  .line 187
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mPluggedIn:Z
    if-eqz v0, :L16
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L15
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_lockscreen_charged"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L14
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L2
  :L15
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v4
    const-string v5, "string"
    const-string v6, "lp32_lockscreen_plugged_in"
    invoke-static { v4, v5, v6 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    new-array v3, v3, [Ljava/lang/Object;
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mBatteryLevel:I
  .line 193
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v1
  .line 192
    invoke-virtual { v2, v4, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L14
  :L16
  .line 197
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mBatteryLevel:I
    const/16 v3, 20
    if-ge v0, v3, :L17
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_lockscreen_low_battery"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L2
  :L17
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L2
  :L18
  .line 207
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHelpMessageId:I
    if-eqz v0, :L19
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHelpMessageId:I
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(I)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mHelpIconId:I
    invoke-virtual { v0, v2, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L2
  :L19
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->mStatus1:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L2
.end method
