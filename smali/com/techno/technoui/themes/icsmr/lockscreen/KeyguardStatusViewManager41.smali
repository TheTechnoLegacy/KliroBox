.class public Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardStatusViewManager41.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;,
    Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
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

.field private mDigitalClock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;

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

.field private mStatus:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;

.field private mStatus1View:Landroid/widget/TextView;

.field private mTransientTextManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;

.field private mTransportView:Landroid/view/View;

.field private mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method public constructor <init>(Landroid/view/View;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;Z)V
  .registers 12
  .prologue
    const/4 v5, 1
    const/4 v1, 0
  .line 164
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 76
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingBatteryInfo:Z
  .line 79
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPluggedIn:Z
  .line 82
    const/16 v0, 100
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
  .line 626
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$1;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
  .line 667
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$2;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
  .line 166
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mContainer:Landroid/view/View;
  .line 167
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "i40_ic_lock_idle_alarm"
    const-string v3, "drawable"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ALARM_ICON:I
  .line 168
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "kg40_abbrev_wday_month_day_no_year"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateFormatString:Ljava/lang/String;
  .line 169
    iput-object p3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 170
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
  .line 171
    iput-object p4, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
  .line 173
    const-string v0, "time"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDigitalClock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
  .line 174
    const-string v0, "carrier"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierView:Landroid/widget/TextView;
  .line 175
    const-string v0, "date"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateView:Landroid/widget/TextView;
  .line 176
    const-string v0, "status1"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
  .line 177
    const-string v0, "alarm_status"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
  .line 178
    const-string v0, "propertyOf"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
  .line 179
    const-string v0, "transport"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransportView:Landroid/view/View;
  .line 180
    const-string v0, "emergencyCallButton"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ri(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Button;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
  .line 181
    iput-boolean p5, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButtonEnabledInScreen:Z
  .line 184
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransportView:Landroid/view/View;
    if-eqz v0, :L0
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransportView:Landroid/view/View;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    if-eqz v0, :L1
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    const-string v2, "kg40_lockscreen_emergency_call"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/widget/Button;->setText(I)V
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, p0 }, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setFocusable(Z)V
  :L1
  .line 194
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierView:Landroid/widget/TextView;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Landroid/widget/TextView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransientTextManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 199
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->resetStatusInfo()V
  .line 200
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->refreshDate()V
  .line 201
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateOwnerInfo()V
  .line 204
    const/4 v0, 5
    new-array v2, v0, [Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierView:Landroid/widget/TextView;
    aput-object v0, v2, v1
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateView:Landroid/widget/TextView;
    aput-object v0, v2, v5
    const/4 v0, 2
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
    aput-object v3, v2, v0
    const/4 v0, 3
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
    aput-object v3, v2, v0
    const/4 v0, 4
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
    aput-object v3, v2, v0
  .line 206
    array-length v3, v2
    move v0, v1
  :L2
    if-ge v0, v3, :L4
    aget-object v1, v2, v0
  .line 207
    if-eqz v1, :L3
  .line 208
    invoke-virtual { v1, v5 }, Landroid/view/View;->setSelected(Z)V
  :L3
  .line 206
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 211
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getAltTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 2
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateCarrierStateWithSimStatus(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
    return-void
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;I)V
  .registers 2
  .prologue
  .line 41
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateEmergencyCallButtonState(I)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)Landroid/view/View;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mContainer:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingBatteryInfo:Z
    return p1
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Z)Z
  .registers 2
  .prologue
  .line 41
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPluggedIn:Z
    return p1
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;I)I
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;ILjava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 41
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSpn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method private findViewById(I)Landroid/view/View;
  .registers 3
  .prologue
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mContainer:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private getAltTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 366
    const/4 v0, 0
  .line 367
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingBatteryInfo:Z
    if-eqz v1, :L4
  .line 369
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPluggedIn:Z
    if-eqz v1, :L3
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L2
  .line 372
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_charged"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 376
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L1
  .line 385
    return-object v0
  :L2
  .line 374
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_plugged_in"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 377
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
    const/16 v2, 20
    if-ge v1, v2, :L1
  .line 379
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_low_battery"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 380
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L1
  :L4
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierText:Ljava/lang/CharSequence;
    goto :L1
.end method

.method private getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method private getPriorityTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
  .registers 7
  .prologue
    const/4 v4, 0
  .line 389
    const/4 v0, 0
  .line 390
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInstructionText:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInstructionText:Ljava/lang/String;
  .line 393
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
  :L0
  .line 413
    return-object v0
  :L1
  .line 394
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingBatteryInfo:Z
    if-eqz v1, :L5
  .line 396
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPluggedIn:Z
    if-eqz v1, :L4
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDeviceCharged()Z
    move-result v0
    if-eqz v0, :L3
  .line 399
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_charged"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 403
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L0
  :L3
  .line 401
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_plugged_in"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v2, v4
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L4
  .line 404
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
    const/16 v2, 20
    if-ge v1, v2, :L0
  .line 406
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_low_battery"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 407
    iput v4, p1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L0
  :L5
  .line 409
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->inWidgetMode()Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
    if-nez v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
    if-eqz v1, :L0
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
    goto :L0
.end method

.method private getText(I)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 244
    if-nez p1, :L1
    const/4 v0, 0
  :L0
    return-object v0
  :L1
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
.end method

.method private inWidgetMode()Z
  .registers 2
  .prologue
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransportView:Landroid/view/View;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransportView:Landroid/view/View;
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
  .line 687
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 688
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L4
  :L1
  .line 689
    if-eqz v0, :L5
    if-eqz v1, :L5
  .line 690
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
  .line 696
    return-object p0
  :L3
    move v0, v2
  .line 687
    goto :L0
  :L4
    move v1, v2
  .line 688
    goto :L1
  :L5
  .line 691
    if-nez v0, :L2
  .line 693
    if-eqz v1, :L6
    move-object p0, p1
  .line 694
    goto :L2
  :L6
  .line 696
    const-string p0, ""
    goto :L2
.end method

.method private makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 549
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallCapable()Z
    move-result v0
    if-eqz v0, :L0
  .line 550
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  :L0
  .line 552
    return-object p1
.end method

.method private ri(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 462
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "id"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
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
  .line 458
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "string"
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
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
  .line 261
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->inWidgetMode()Z
    move-result v0
    if-eqz v0, :L2
  .line 264
    packed-switch p1, :L3
  :L0
  .line 280
    return-void
  :L1
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mTransientTextManager:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
    const/4 v1, 0
    const-wide/16 v2, 2000
    invoke-virtual { v0, p2, v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->post(Ljava/lang/CharSequence;IJ)V
    goto :L0
  :L2
  .line 278
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingStatus:Z
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateStatusLines(Z)V
    goto :L0
  .line 264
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
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L2
  .line 327
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getNextAlarm()Ljava/lang/String;
    move-result-object v2
  .line 328
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingStatus:Z
    if-eqz v0, :L3
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    const/4 v0, 1
  :L0
  .line 329
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 330
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->ALARM_ICON:I
    invoke-virtual { v2, v3, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 331
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mAlarmStatusView:Landroid/widget/TextView;
    if-eqz v0, :L4
  :L1
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L2
  .line 333
    return-void
  :L3
    move v0, v1
  .line 328
    goto :L0
  :L4
  .line 331
    const/16 v1, 8
    goto :L1
.end method

.method private updateCarrierStateWithSimStatus(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 6
  .prologue
    const/4 v0, 0
    const/4 v3, 1
  .line 478
    const/4 v1, 0
  .line 480
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
  .line 481
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
  .line 482
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 483
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->ordinal()I
    move-result v2
    packed-switch v2, :L8
  :L0
  .line 538
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->setCarrierText(Ljava/lang/CharSequence;)V
  .line 539
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->setCarrierHelpText(I)V
  .line 540
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPhoneState:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateEmergencyCallButtonState(I)V
  .line 541
    return-void
  :L1
  .line 485
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSpn:Ljava/lang/CharSequence;
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarierString(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
    goto :L0
  :L2
  .line 490
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_network_locked_message"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
  .line 489
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 492
    const-string v0, "kg40_lockscreen_instructions_when_pattern_disabled"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L3
  .line 501
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_missing_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
  .line 500
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 503
    const-string v0, "kg40_lockscreen_missing_sim_instructions_long"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L4
  .line 507
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg41_lockscreen_permanent_disabled_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
  .line 508
    const-string v0, "kg40_lockscreen_permanent_disabled_sim_instructions"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v0
  .line 509
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto :L0
  :L5
  .line 514
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "kg40_lockscreen_missing_sim_message_short"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
  .line 513
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 516
    const-string v0, "kg40_lockscreen_missing_sim_instructions"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v0
  .line 517
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto :L0
  :L6
  .line 522
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "kg40_lockscreen_sim_locked_message"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
  .line 521
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 524
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto/16 :L0
  :L7
  .line 529
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "kg40_lockscreen_sim_puk_locked_message"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->rs(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPlmn:Ljava/lang/CharSequence;
  .line 528
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->makeCarrierStringOnEmergencyCapable(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 531
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isPukUnlockScreenEnable()Z
    move-result v2
    if-nez v2, :L0
  .line 533
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
    goto/16 :L0
  .line 483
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
  .line 358
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->inWidgetMode()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 361
    return-void
.end method

.method private updateEmergencyCallButtonState(I)V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 616
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    if-eqz v0, :L3
  .line 617
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
  .line 618
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->isEmergencyCallEnabledWhileSimLocked()Z
    move-result v0
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyButtonEnabledBecauseSimLocked:Z
    if-eqz v0, :L4
    move v0, v1
  :L0
  .line 620
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButtonEnabledInScreen:Z
    if-nez v3, :L1
    if-eqz v0, :L2
  :L1
    move v2, v1
  :L2
  .line 621
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mLockPatternUtils:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    invoke-virtual { v0, v1, p1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->updateEmergencyCallButtonState(Landroid/widget/Button;IZ)V
  :L3
  .line 624
    return-void
  :L4
    move v0, v2
  .line 618
    goto :L0
.end method

.method private updateOwnerInfo()V
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 336
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
  .line 337
    const-string v3, "lock_screen_owner_info_enabled"
    invoke-static { v2, v3, v0 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v3
    if-eqz v3, :L4
  :L0
  .line 339
    if-eqz v0, :L5
  .line 340
    const-string v0, "lock_screen_owner_info"
    invoke-static { v2, v0 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L1
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
    if-eqz v0, :L3
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 343
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoView:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L6
    const/16 v0, 8
  :L2
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L3
  .line 345
    return-void
  :L4
    move v0, v1
  .line 337
    goto :L0
  :L5
  .line 340
    const/4 v0, 0
    goto :L1
  :L6
    move v0, v1
  .line 343
    goto :L2
.end method

.method private updateStatus1()V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 348
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
    if-eqz v1, :L1
  .line 349
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 350
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getPriorityTextMessage(Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v2
  .line 351
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 352
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
    iget v1, v1, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    invoke-virtual { v2, v1, v0, v0, v0 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 353
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mStatus1View:Landroid/widget/TextView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingStatus:Z
    if-eqz v2, :L2
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 355
    return-void
  :L2
  .line 353
    const/4 v0, 4
    goto :L0
.end method

.method public getStatusForIccState(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
  .registers 4
  .prologue
  .line 427
    if-nez p1, :L1
  .line 428
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->Normal:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
  :L0
  .line 454
    return-object v0
  :L1
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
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
  .line 435
    if-eqz v0, :L4
    sget-object p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  :L4
  .line 436
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L14
  .line 454
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L5
  .line 431
    const/4 v0, 0
    goto :L3
  :L6
  .line 438
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L7
  .line 440
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L8
  .line 442
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L9
  .line 444
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimLocked:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L10
  .line 446
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L11
  .line 448
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->Normal:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L12
  .line 450
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  :L13
  .line 452
    sget-object v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$StatusMode;
    goto :L0
  .line 436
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
  .line 675
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mEmergencyCallButton:Landroid/widget/Button;
    if-ne p1, v0, :L0
  .line 676
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->takeEmergencyCallAction()V
  :L0
  .line 678
    return-void
.end method

.method public onPause()V
  .registers 3
  .prologue
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->removeCallback(Ljava/lang/Object;)V
  .line 286
    return-void
.end method

.method public onResume()V
  .registers 3
  .prologue
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDigitalClock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    if-eqz v0, :L0
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDigitalClock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->updateTime()V
  :L0
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInfoCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mSimStateCallback:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .line 298
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->resetStatusInfo()V
  .line 299
    return-void
.end method

.method refreshDate()V
  .registers 4
  .prologue
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mDateFormatString:Ljava/lang/String;
    new-instance v2, Ljava/util/Date;
    invoke-direct { v2 }, Ljava/util/Date;-><init>()V
    invoke-static { v1, v2 }, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Date;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 420
    return-void
.end method

.method resetStatusInfo()V
  .registers 2
  .prologue
  .line 302
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInstructionText:Ljava/lang/String;
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingBatteryInfo:Z
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isDevicePluggedIn()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mPluggedIn:Z
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mUpdateMonitor:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getBatteryLevel()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mBatteryLevel:I
  .line 306
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateStatusLines(Z)V
  .line 307
    return-void
.end method

.method public setCarrierHelpText(I)V
  .registers 4
  .prologue
  .line 239
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierHelpText:Ljava/lang/CharSequence;
  .line 240
    const/16 v0, 12
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierHelpText:Ljava/lang/CharSequence;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
  .line 241
    return-void
.end method

.method setCarrierText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 223
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mCarrierText:Ljava/lang/CharSequence;
  .line 224
    const/16 v0, 11
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
  .line 225
    return-void
.end method

.method public setHelpMessage(II)V
  .registers 5
  .prologue
  .line 255
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 256
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mHelpMessageText:Ljava/lang/String;
  .line 257
    const/16 v0, 13
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mHelpMessageText:Ljava/lang/String;
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
  .line 258
    return-void
  :L1
  .line 256
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method setInstructionText(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 218
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mInstructionText:Ljava/lang/String;
  .line 219
    const/16 v0, 10
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
  .line 220
    return-void
.end method

.method setOwnerInfo(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 228
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mOwnerInfoText:Ljava/lang/CharSequence;
  .line 229
    const/16 v0, 14
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->update(ILjava/lang/CharSequence;)V
  .line 230
    return-void
.end method

.method updateStatusLines(Z)V
  .registers 2
  .prologue
  .line 318
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->mShowingStatus:Z
  .line 319
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateAlarmInfo()V
  .line 320
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateOwnerInfo()V
  .line 321
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateStatus1()V
  .line 322
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->updateCarrierText()V
  .line 323
    return-void
.end method
