.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  }
.end annotation

.field private final static BATTERY_INFO:I = 15

.field public final static BATTERY_LOW_ICON:I = 0

.field private final static CARRIER_HELP_TEXT:I = 12

.field private final static CARRIER_TEXT:I = 11

.field public final static CHARGING_ICON:I = 0

.field private final static DEBUG:Z = false

.field private final static HELP_MESSAGE_TEXT:I = 13

.field private final static INSTRUCTION_RESET_DELAY:J = 2000L

.field private final static INSTRUCTION_TEXT:I = 10

.field public final static LOCK_ICON:I = 0

.field private final static OWNER_INFO:I = 14

.field private final static TAG:Ljava/lang/String; = "KeyguardStatusView"

.field public ALARM_ICON:I

.field private mAlarmStatusView:Landroid/widget/TextView;

.field private mBatteryLevel:I

.field private mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;

.field private mCarrierHelpText:Ljava/lang/CharSequence;

.field private mCarrierText:Ljava/lang/CharSequence;

.field private mCarrierView:Landroid/widget/TextView;

.field private mContainer:Landroid/view/View;

.field private mDateFormatString:Ljava/lang/String;

.field private mDateView:Landroid/widget/TextView;

.field private mEmergencyButtonEnabledBecauseSimLocked:Z

.field private mEmergencyCallButton:Landroid/widget/Button;

.field private final mEmergencyCallButtonEnabledInScreen:Z

.field private mHelpMessageText:Ljava/lang/String;

.field private mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;

.field private mInstructionText:Ljava/lang/String;

.field private mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;

.field private mOwnerInfoText:Ljava/lang/CharSequence;

.field private mOwnerInfoView:Landroid/widget/TextView;

.field protected mPhoneState:I

.field private mPlmn:Ljava/lang/CharSequence;

.field private mPluggedIn:Z

.field private mShowingBatteryInfo:Z

.field private mShowingStatus:Z

.field protected mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field private mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;

.field private mSpn:Ljava/lang/CharSequence;

.field private mStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field private mStatus1View:Landroid/widget/TextView;

.field private mTransientTextManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;

.field private mTransportView:Landroid/view/View;

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;Z)V
  .registers 12
  .prologue
    const/4 v5, 1
    const/4 v1, 0
  .line 163
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 75
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingBatteryInfo:Z
  .line 78
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPluggedIn:Z
  .line 81
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
  .line 619
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
  .line 660
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
  .line 165
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mContainer:Landroid/view/View;
  .line 166
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "i40_ic_lock_idle_alarm"
    const-string v3, "drawable"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ALARM_ICON:I
  .line 167
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "kg40_abbrev_wday_month_day_no_year"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateFormatString:Ljava/lang/String;
  .line 168
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 169
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 170
    iput-object p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .line 172
    const-string v0, "carrier"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierView:Landroid/widget/TextView;
  .line 173
    const-string v0, "date"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateView:Landroid/widget/TextView;
  .line 174
    const-string v0, "status1"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
  .line 175
    const-string v0, "alarm_status"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
  .line 176
    const-string v0, "propertyOf"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
  .line 177
    const-string v0, "transport"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransportView:Landroid/view/View;
  .line 178
    const-string v0, "emergencyCallButton"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
  .line 179
    iput-boolean p5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButtonEnabledInScreen:Z
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransportView:Landroid/view/View;
    if-eqz v0, :L0
  .line 183
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransportView:Landroid/view/View;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    if-eqz v0, :L1
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    const-string v2, "kg40_lockscreen_emergency_call"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setText(I)V
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, p0 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setFocusable(Z)V
  :L1
  .line 192
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierView:Landroid/widget/TextView;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Landroid/widget/TextView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransientTextManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 197
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->resetStatusInfo()V
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->refreshDate()V
  .line 199
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateOwnerInfo()V
  .line 202
    const/4 v0, 5
    new-array v2, v0, [Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierView:Landroid/widget/TextView;
    aput-object v0, v2, v1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateView:Landroid/widget/TextView;
    aput-object v0, v2, v5
    const/4 v0, 2
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
    aput-object v3, v2, v0
    const/4 v0, 3
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
    aput-object v3, v2, v0
    const/4 v0, 4
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
    aput-object v3, v2, v0
  .line 204
    array-length v3, v2
    move v0, v1
  :L2
    if-ge v0, v3, :L4
    aget-object v1, v2, v0
  .line 205
    if-eqz v1, :L3
  .line 206
    invoke-virtual { v1, v5 }, Landroid/view/View;->setSelected(Z)V
  :L3
  .line 204
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 209
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getAltTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 2
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateCarrierStateWithSimStatus(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;I)V
  .registers 2
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateEmergencyCallButtonState(I)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;)Landroid/view/View;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mContainer:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingBatteryInfo:Z
    return p1
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPluggedIn:Z
    return p1
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;I)I
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;ILjava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSpn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method private findViewById(I)Landroid/view/View;
  .registers 3
  .prologue
  .line 549
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mContainer:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private getAltTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 359
    const/4 v0, 0
  .line 360
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingBatteryInfo:Z
    if-eqz v1, :L4
  .line 362
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPluggedIn:Z
    if-eqz v1, :L3
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L2
  .line 365
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_charged"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 369
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L1
  .line 378
    return-object v0
  :L2
  .line 367
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_plugged_in"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 370
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
    const/16 v2, 20
    if-ge v1, v2, :L1
  .line 372
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_low_battery"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 373
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L1
  :L4
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierText:Ljava/lang/CharSequence;
    goto :L1
.end method

.method private getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method private getPriorityTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 382
    const/4 v0, 0
  .line 383
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInstructionText:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInstructionText:Ljava/lang/String;
  .line 386
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L0
  .line 406
    return-object v0
  :L1
  .line 387
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingBatteryInfo:Z
    if-eqz v1, :L5
  .line 389
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPluggedIn:Z
    if-eqz v1, :L4
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L3
  .line 392
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_charged"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 396
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L0
  :L3
  .line 394
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_plugged_in"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L4
  .line 397
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
    const/16 v2, 20
    if-ge v1, v2, :L0
  .line 399
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_low_battery"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 400
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L0
  :L5
  .line 402
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->inWidgetMode()Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
    if-eqz v1, :L0
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
    goto :L0
.end method

.method private getText(I)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 242
    if-nez p1, :L1
    const/4 v0, 0
  :L0
    return-object v0
  :L1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
.end method

.method private inWidgetMode()Z
  .registers 2
  .prologue
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransportView:Landroid/view/View;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransportView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private static makeCarierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 680
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 681
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L4
  :L1
  .line 682
    if-eqz v0, :L5
    if-eqz v1, :L5
  .line 683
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
  :L2
  .line 689
    return-object p0
  :L3
    move v0, v2
  .line 680
    goto :L0
  :L4
    move v1, v2
  .line 681
    goto :L1
  :L5
  .line 684
    if-nez v0, :L2
  .line 686
    if-eqz v1, :L6
    move-object p0, p1
  .line 687
    goto :L2
  :L6
  .line 689
    const-string p0, ""
    goto :L2
.end method

.method private makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 542
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L0
  .line 543
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  :L0
  .line 545
    return-object p1
.end method

.method private ri(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 455
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "id"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private rs(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 451
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "string"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private update(ILjava/lang/CharSequence;)V
  .registers 7
  .prologue
  .line 259
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->inWidgetMode()Z
    move-result v0
    if-eqz v0, :L2
  .line 262
    packed-switch p1, :L3
  :L0
  .line 278
    return-void
  :L1
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mTransientTextManager:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    const/4 v1, 0
    const-wide/16 v2, 2000
    invoke-virtual { v0, p2, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->post(Ljava/lang/CharSequence;IJ)V
    goto :L0
  :L2
  .line 276
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingStatus:Z
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
    goto :L0
  .line 262
  :L3
  .packed-switch 10
    :L1
    :L0
    :L1
    :L1
    :L0
    :L1
  .end packed-switch
.end method

.method private updateAlarmInfo()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L2
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getNextAlarm()Ljava/lang/String;
    move-result-object v2
  .line 321
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingStatus:Z
    if-eqz v0, :L3
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    const/4 v0, 1
  :L0
  .line 322
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 323
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->ALARM_ICON:I
    invoke-virtual { v2, v3, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 324
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L4
  :L1
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L2
  .line 326
    return-void
  :L3
    move v0, v1
  .line 321
    goto :L0
  :L4
  .line 324
    const/16 v1, 8
    goto :L1
.end method

.method private updateCarrierStateWithSimStatus(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 6
  .prologue
    const/4 v0, 0
    const/4 v3, 1
  .line 471
    const/4 v1, 0
  .line 473
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
  .line 474
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 475
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 476
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->ordinal()I
    move-result v2
    packed-switch v2, :L8
  :L0
  .line 531
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setCarrierText(Ljava/lang/CharSequence;)V
  .line 532
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setCarrierHelpText(I)V
  .line 533
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPhoneState:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateEmergencyCallButtonState(I)V
  .line 534
    return-void
  :L1
  .line 478
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSpn:Ljava/lang/CharSequence;
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
    goto :L0
  :L2
  .line 483
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_network_locked_message"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
  .line 482
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 485
    const-string v0, "kg40_lockscreen_instructions_when_pattern_disabled"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 494
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_missing_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
  .line 493
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 496
    const-string v0, "kg40_lockscreen_missing_sim_instructions_long"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L4
  .line 500
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_missing_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
  .line 501
    const-string v0, "kg40_lockscreen_permanent_disabled_sim_instructions"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v0
  .line 502
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto :L0
  :L5
  .line 507
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_missing_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
  .line 506
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 509
    const-string v0, "kg40_lockscreen_missing_sim_instructions"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v0
  .line 510
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto :L0
  :L6
  .line 515
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "kg40_lockscreen_sim_locked_message"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
  .line 514
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 517
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto/16 :L0
  :L7
  .line 522
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "kg40_lockscreen_sim_puk_locked_message"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPlmn:Ljava/lang/CharSequence;
  .line 521
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 524
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isPukUnlockScreenEnable()Z
    move-result v2
    if-nez v2, :L0
  .line 526
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto/16 :L0
  .line 476
  :L8
  .packed-switch 0
    :L1
    :L2
    :L3
    :L5
    :L7
    :L6
    :L4
  .end packed-switch
.end method

.method private updateCarrierText()V
  .registers 3
  .prologue
  .line 351
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->inWidgetMode()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 354
    return-void
.end method

.method private updateEmergencyCallButtonState(I)V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 609
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    if-eqz v0, :L3
  .line 610
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 611
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallEnabledWhileSimLocked()Z
    move-result v0
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyButtonEnabledBecauseSimLocked:Z
    if-eqz v0, :L4
    move v0, v1
  :L0
  .line 613
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButtonEnabledInScreen:Z
    if-nez v3, :L1
    if-eqz v0, :L2
  :L1
    move v2, v1
  :L2
  .line 614
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, v1, p1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  :L3
  .line 617
    return-void
  :L4
    move v0, v2
  .line 611
    goto :L0
.end method

.method private updateOwnerInfo()V
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 329
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
  .line 330
    const-string v3, "lock_screen_owner_info_enabled"
    invoke-static { v2, v3, v0 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v3
    if-eqz v3, :L4
  :L0
  .line 332
    if-eqz v0, :L5
  .line 333
    const-string v0, "lock_screen_owner_info"
    invoke-static { v2, v0 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L1
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
    if-eqz v0, :L3
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 336
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoView:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L6
    const/16 v0, 8
  :L2
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L3
  .line 338
    return-void
  :L4
    move v0, v1
  .line 330
    goto :L0
  :L5
  .line 333
    const/4 v0, 0
    goto :L1
  :L6
    move v0, v1
  .line 336
    goto :L2
.end method

.method private updateStatus1()V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 341
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
    if-eqz v1, :L1
  .line 342
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 343
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getPriorityTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v2
  .line 344
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 345
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
    iget v1, v1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    invoke-virtual { v2, v1, v0, v0, v0 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 346
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mStatus1View:Landroid/widget/TextView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingStatus:Z
    if-eqz v2, :L2
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 348
    return-void
  :L2
  .line 346
    const/4 v0, 4
    goto :L0
.end method

.method public getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .registers 4
  .prologue
  .line 420
    if-nez p1, :L1
  .line 421
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  :L0
  .line 447
    return-object v0
  :L1
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceProvisioned()Z
    move-result v0
    if-nez v0, :L5
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p1, v0, :L2
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne p1, v0, :L5
  :L2
    const/4 v0, 1
  :L3
  .line 428
    if-eqz v0, :L4
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L4
  .line 429
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L14
  .line 447
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L5
  .line 424
    const/4 v0, 0
    goto :L3
  :L6
  .line 431
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L7
  .line 433
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L8
  .line 435
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L9
  .line 437
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L10
  .line 439
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L11
  .line 441
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L12
  .line 443
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  :L13
  .line 445
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    goto :L0
  .line 429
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

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 668
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mEmergencyCallButton:Landroid/widget/Button;
    if-ne p1, v0, :L0
  .line 669
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->takeEmergencyCallAction()V
  :L0
  .line 671
    return-void
.end method

.method public onPause()V
  .registers 3
  .prologue
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 284
    return-void
.end method

.method public onResume()V
  .registers 3
  .prologue
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 291
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->resetStatusInfo()V
  .line 292
    return-void
.end method

.method refreshDate()V
  .registers 4
  .prologue
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mDateFormatString:Ljava/lang/String;
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 413
    return-void
.end method

.method resetStatusInfo()V
  .registers 2
  .prologue
  .line 295
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInstructionText:Ljava/lang/String;
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingBatteryInfo:Z
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDevicePluggedIn()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mPluggedIn:Z
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getBatteryLevel()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mBatteryLevel:I
  .line 299
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
  .line 300
    return-void
.end method

.method public setCarrierHelpText(I)V
  .registers 4
  .prologue
  .line 237
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierHelpText:Ljava/lang/CharSequence;
  .line 238
    const/16 v0, 12
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierHelpText:Ljava/lang/CharSequence;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
  .line 239
    return-void
.end method

.method setCarrierText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 221
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mCarrierText:Ljava/lang/CharSequence;
  .line 222
    const/16 v0, 11
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
  .line 223
    return-void
.end method

.method public setHelpMessage(II)V
  .registers 5
  .prologue
  .line 253
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 254
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mHelpMessageText:Ljava/lang/String;
  .line 255
    const/16 v0, 13
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mHelpMessageText:Ljava/lang/String;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
  .line 256
    return-void
  :L1
  .line 254
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method setInstructionText(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 216
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mInstructionText:Ljava/lang/String;
  .line 217
    const/16 v0, 10
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
  .line 218
    return-void
.end method

.method setOwnerInfo(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 226
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mOwnerInfoText:Ljava/lang/CharSequence;
  .line 227
    const/16 v0, 14
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->update(ILjava/lang/CharSequence;)V
  .line 228
    return-void
.end method

.method updateStatusLines(Z)V
  .registers 2
  .prologue
  .line 311
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->mShowingStatus:Z
  .line 312
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateAlarmInfo()V
  .line 313
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateOwnerInfo()V
  .line 314
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatus1()V
  .line 315
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateCarrierText()V
  .line 316
    return-void
.end method
