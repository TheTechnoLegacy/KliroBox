.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitor44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;,
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static DEBUG_SIM_STATES:Z = false

.field private final static FAILED_BIOMETRIC_UNLOCK_ATTEMPTS_BEFORE_BACKUP:I = 3

.field private final static LOW_BATTERY_THRESHOLD:I = 20

.field private final static MSG_BATTERY_UPDATE:I = 302

.field protected final static MSG_BOOT_COMPLETED:I = 313

.field private final static MSG_CARRIER_INFO_UPDATE:I = 303

.field private final static MSG_CLOCK_VISIBILITY_CHANGED:I = 307

.field private final static MSG_DEVICE_PROVISIONED:I = 308

.field private final static MSG_DPM_STATE_CHANGED:I = 309

.field private final static MSG_KEYGUARD_VISIBILITY_CHANGED:I = 312

.field private final static MSG_PHONE_STATE_CHANGED:I = 306

.field private final static MSG_RINGER_MODE_CHANGED:I = 305

.field private final static MSG_SIM_STATE_CHANGE:I = 304

.field private final static MSG_TIME_UPDATE:I = 301

.field private final static MSG_USER_REMOVED:I = 311

.field private final static MSG_USER_SWITCHED:I = 310

.field private final static TAG:Ljava/lang/String; = "KeyguardUpdateMonitor44"

.field private static sInstance:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;

.field private mAlternateUnlockEnabled:Z

.field private mBatteryStatus:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;

.field private mBootCompleted:Z

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mCallbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/ref/WeakReference",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;",
      ">;>;"
    }
  .end annotation
.end field

.field private mClockVisible:Z

.field private final mContext:Landroid/content/Context;

.field private mDeviceProvisioned:Z

.field private mDeviceProvisionedObserver:Landroid/database/ContentObserver;

.field private mFailedAttempts:I

.field private mFailedBiometricUnlockAttempts:I

.field private final mHandler:Landroid/os/Handler;

.field private mKeyguardIsVisible:Z

.field private mPhoneState:I

.field private mRingMode:I

.field private mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field private mTelephonyPlmn:Ljava/lang/CharSequence;

.field private mTelephonySpn:Ljava/lang/CharSequence;

.method private constructor <init>(Landroid/content/Context;)V
  .registers 6
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 316
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 86
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 101
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedAttempts:I
  .line 102
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedBiometricUnlockAttempts:I
  .line 108
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
  .line 112
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
  .line 160
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;
  .line 317
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
  .line 318
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBootCompleted:Z
  .line 320
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isDeviceProvisionedInSettingsDb()Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
  .line 323
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    if-nez v0, :L0
  .line 324
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->watchForDeviceProvisioning()V
  :L0
  .line 328
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 329
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
    const/16 v1, 100
    invoke-direct { v0, v3, v1, v2, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;-><init>(IIII)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBatteryStatus:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
  .line 330
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getDefaultPlmn()Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonyPlmn:Ljava/lang/CharSequence;
  .line 333
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 334
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 335
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 336
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 337
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 338
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 339
    const-string v1, "android.intent.action.PHONE_STATE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 340
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 341
    const-string v1, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 342
    const-string v1, "android.app.action.DEVICE_POLICY_MANAGER_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 343
    const-string v1, "android.intent.action.USER_REMOVED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 344
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 346
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 347
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->setPriority(I)V
  .line 348
    const-string v1, "android.intent.action.BOOT_COMPLETED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 349
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 351
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)V
  .registers 1
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleTimeUpdate()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
  .registers 2
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleBatteryUpdate(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
    return-void
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getTelephonySpnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Z
  .registers 2
  .prologue
  .line 57
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    return v0
.end method

.method static synthetic access$1102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Z)Z
  .registers 2
  .prologue
  .line 57
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    return p1
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Z
  .registers 2
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isDeviceProvisionedInSettingsDb()Z
    move-result v0
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)V
  .registers 1
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleCarrierInfoUpdate()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;)V
  .registers 2
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleSimStateChange(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)V
  .registers 1
  .prologue
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleClockVisibilityChanged()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;I)V
  .registers 2
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleKeyguardVisibilityChanged(I)V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$702(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 57
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonyPlmn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 57
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getTelephonyPlmnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 57
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonySpn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method private getDefaultPlmn()Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "keyguard_carrier_default"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
  .registers 3
  .prologue
  .line 310
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sInstance:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    if-nez v0, :L1
  .line 311
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
  :L0
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sInstance:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
  :L1
  .line 313
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sInstance:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    return-object v0
.end method

.method private getTelephonyPlmnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 623
    const-string v0, "showPlmn"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L2
  .line 624
    const-string v0, "plmn"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 625
    if-eqz v0, :L1
  :L0
  .line 627
    return-object v0
  :L1
  .line 625
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->getDefaultPlmn()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L2
  .line 627
    const/4 v0, 0
    goto :L0
.end method

.method private getTelephonySpnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 642
    const-string v0, "showSpn"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 643
    const-string v0, "spn"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 644
    if-eqz v0, :L1
  :L0
  .line 648
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private handleBatteryUpdate(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
  .registers 4
  .prologue
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBatteryStatus:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isBatteryUpdateInteresting(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)Z
    move-result v0
  .line 514
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBatteryStatus:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
  .line 515
    if-eqz v0, :L2
  .line 516
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 518
    if-eqz v0, :L1
  .line 519
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRefreshBatteryInfo(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
  :L1
  .line 516
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 523
    return-void
.end method

.method private handleCarrierInfoUpdate()V
  .registers 5
  .prologue
  .line 532
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 533
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 534
    if-eqz v0, :L1
  .line 535
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonyPlmn:Ljava/lang/CharSequence;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonySpn:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  :L1
  .line 532
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 538
    return-void
.end method

.method private handleClockVisibilityChanged()V
  .registers 3
  .prologue
  .line 567
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 568
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 569
    if-eqz v0, :L1
  .line 570
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onClockVisibilityChanged()V
  :L1
  .line 567
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 573
    return-void
.end method

.method private handleKeyguardVisibilityChanged(I)V
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v2, 0
  .line 580
    if-ne p1, v0, :L3
    move v1, v0
  :L0
  .line 581
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mKeyguardIsVisible:Z
  :L1
  .line 582
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v2, v0, :L4
  .line 583
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 584
    if-eqz v0, :L2
  .line 585
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onKeyguardVisibilityChanged(Z)V
  :L2
  .line 582
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    move v1, v2
  .line 580
    goto :L0
  :L4
  .line 588
    return-void
.end method

.method private handleSimStateChange(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;)V
  .registers 5
  .prologue
  .line 544
    iget-object v2, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;->simState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 551
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v2, v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v2, v0, :L2
  .line 552
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 553
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 555
    if-eqz v0, :L1
  .line 556
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  :L1
  .line 553
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 560
    return-void
.end method

.method private handleTimeUpdate()V
  .registers 3
  .prologue
  .line 500
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 502
    if-eqz v0, :L1
  .line 503
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onTimeChanged()V
  :L1
  .line 500
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 506
    return-void
.end method

.method private static isBatteryUpdateInteresting(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)Z
  .registers 8
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 595
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isPluggedIn()Z
    move-result v3
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isPluggedIn()Z
    move-result v4
  .line 597
    if-ne v4, v0, :L2
    if-ne v3, v0, :L2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
    iget v5, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->status:I
    if-eq v2, v5, :L2
    move v2, v0
  :L0
  .line 602
    if-ne v4, v3, :L1
    if-eqz v2, :L3
  :L1
  .line 615
    return v0
  :L2
    move v2, v1
  .line 597
    goto :L0
  :L3
  .line 607
    if-eqz v3, :L4
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    iget v4, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    if-ne v2, v4, :L1
  :L4
  .line 612
    if-nez v3, :L5
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->isBatteryLow()Z
    move-result v2
    if-eqz v2, :L5
    iget v2, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;->level:I
    if-ne v2, v3, :L1
  :L5
    move v0, v1
  .line 615
    goto :L1
.end method

.method private isDeviceProvisionedInSettingsDb()Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 354
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "device_provisioned"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method public static isSimLocked(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Z
  .registers 2
  .prologue
  .line 782
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p0, v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p0, v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne p0, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public static isSimPinSecure(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Z
  .registers 2
  .prologue
  .line 792
  .line 793
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p0, v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq p0, v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-ne p0, v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private sendUpdates(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .registers 4
  .prologue
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBatteryStatus:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRefreshBatteryInfo(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$BatteryStatus;)V
  .line 688
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onTimeChanged()V
  .line 689
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mRingMode:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRingerModeChanged(I)V
  .line 690
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onPhoneStateChanged(I)V
  .line 691
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonyPlmn:Ljava/lang/CharSequence;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonySpn:Ljava/lang/CharSequence;
    invoke-virtual { p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 692
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onClockVisibilityChanged()V
  .line 693
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 694
    return-void
.end method

.method private watchForDeviceProvisioning()V
  .registers 5
  .prologue
  .line 359
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisionedObserver:Landroid/database/ContentObserver;
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "device_provisioned"
  .line 372
    invoke-static { v1 }, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    const/4 v2, 0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisionedObserver:Landroid/database/ContentObserver;
  .line 371
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 377
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isDeviceProvisionedInSettingsDb()Z
    move-result v0
  .line 378
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    if-eq v0, v1, :L0
  .line 379
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
  .line 380
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    if-eqz v0, :L0
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    const/16 v2, 308
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L0
  .line 384
    return-void
.end method

.method public clearFailedUnlockAttempts()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 745
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedAttempts:I
  .line 746
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedBiometricUnlockAttempts:I
  .line 747
    return-void
.end method

.method public getFailedUnlockAttempts()I
  .registers 2
  .prologue
  .line 741
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedAttempts:I
    return v0
.end method

.method public getMaxBiometricUnlockAttemptsReached()Z
  .registers 3
  .prologue
  .line 766
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedBiometricUnlockAttempts:I
    const/4 v1, 3
    if-lt v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getPhoneState()I
  .registers 2
  .prologue
  .line 758
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
    return v0
.end method

.method public getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .registers 2
  .prologue
  .line 709
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    return-object v0
.end method

.method public getTelephonyPlmn()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 725
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonyPlmn:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTelephonySpn()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 729
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mTelephonySpn:Ljava/lang/CharSequence;
    return-object v0
.end method

.method protected handleBootCompleted()V
  .registers 3
  .prologue
  .line 415
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBootCompleted:Z
  .line 416
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 418
    if-eqz v0, :L1
  .line 419
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onBootCompleted()V
  :L1
  .line 416
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 422
    return-void
.end method

.method protected handleDevicePolicyManagerStateChanged()V
  .registers 3
  .prologue
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L2
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 392
    if-eqz v0, :L1
  .line 393
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onDevicePolicyManagerStateChanged()V
  :L1
  .line 390
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 396
    return-void
.end method

.method protected handleDeviceProvisioned()V
  .registers 3
  .prologue
  .line 448
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 449
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 450
    if-eqz v0, :L1
  .line 451
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onDeviceProvisioned()V
  :L1
  .line 448
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 454
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisionedObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L3
  .line 456
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisionedObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  .line 457
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisionedObserver:Landroid/database/ContentObserver;
  :L3
  .line 459
    return-void
.end method

.method protected handlePhoneStateChanged(Ljava/lang/String;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 466
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_IDLE:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 467
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
  :L0
    move v1, v0
  :L1
  .line 473
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L5
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 475
    if-eqz v0, :L2
  .line 476
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onPhoneStateChanged(I)V
  :L2
  .line 473
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L3
  .line 468
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_OFFHOOK:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 469
    const/4 v1, 2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
    goto :L0
  :L4
  .line 470
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_RINGING:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 471
    const/4 v1, 1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mPhoneState:I
    goto :L0
  :L5
  .line 479
    return-void
.end method

.method protected handleRingerModeChange(I)V
  .registers 4
  .prologue
  .line 486
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mRingMode:I
  .line 487
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 489
    if-eqz v0, :L1
  .line 490
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onRingerModeChanged(I)V
  :L1
  .line 487
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 493
    return-void
.end method

.method protected handleUserRemoved(I)V
  .registers 4
  .prologue
  .line 436
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 438
    if-eqz v0, :L1
  .line 439
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onUserRemoved(I)V
  :L1
  .line 436
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 442
    return-void
.end method

.method protected handleUserSwitched(ILjava/lang/Object;)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 402
    move v1, v2
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
  .line 404
    if-eqz v0, :L1
  .line 405
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;->onUserSwitched(I)V
  :L1
  .line 402
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 408
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->setAlternateUnlockEnabled(Z)V
  .line 409
    return-void
.end method

.method public hasBootCompleted()Z
  .registers 2
  .prologue
  .line 429
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mBootCompleted:Z
    return v0
.end method

.method public isAlternateUnlockEnabled()Z
  .registers 2
  .prologue
  .line 770
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mAlternateUnlockEnabled:Z
    return v0
.end method

.method public isClockVisible()Z
  .registers 2
  .prologue
  .line 754
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mClockVisible:Z
    return v0
.end method

.method public isDeviceProvisioned()Z
  .registers 2
  .prologue
  .line 737
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mDeviceProvisioned:Z
    return v0
.end method

.method public isKeyguardVisible()Z
  .registers 2
  .prologue
  .line 591
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mKeyguardIsVisible:Z
    return v0
.end method

.method public isScreenOn()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 801
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mContext:Landroid/content/Context;
    const-string v1, "power"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    invoke-virtual { v0 }, Landroid/os/PowerManager;->isInteractive()Z
  :L1
    move-result v0
  :L2
  .line 803
    return v0
  :L3
  .line 802
    move-exception v0
  .line 803
    const/4 v0, 1
    goto :L2
.end method

.method public isSimLocked()Z
  .registers 2
  .prologue
  .line 778
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isSimLocked(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Z
    move-result v0
    return v0
.end method

.method public isSimPinSecure()Z
  .registers 2
  .prologue
  .line 788
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->isSimPinSecure(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Z
    move-result v0
    return v0
.end method

.method public registerCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .registers 4
  .prologue
  .line 673
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 674
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-ne v0, p1, :L2
  :L1
  .line 683
    return-void
  :L2
  .line 673
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 680
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 681
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .line 682
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->sendUpdates(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
    goto :L1
.end method

.method public removeCallback(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;)V
  .registers 4
  .prologue
  .line 658
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L2
  .line 659
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-ne v0, p1, :L1
  .line 660
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L1
  .line 658
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 663
    return-void
.end method

.method public reportClockVisible(Z)V
  .registers 4
  .prologue
  .line 704
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mClockVisible:Z
  .line 705
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    const/16 v1, 307
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 706
    return-void
.end method

.method public reportEmergencyCallAction(Z)V
  .registers 2
  .prologue
  .line 809
    return-void
.end method

.method public reportFailedBiometricUnlockAttempt()V
  .registers 2
  .prologue
  .line 762
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedBiometricUnlockAttempts:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedBiometricUnlockAttempts:I
  .line 763
    return-void
.end method

.method public reportFailedUnlockAttempt()V
  .registers 2
  .prologue
  .line 750
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedAttempts:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mFailedAttempts:I
  .line 751
    return-void
.end method

.method public reportSimUnlocked()V
  .registers 3
  .prologue
  .line 721
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->handleSimStateChange(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$SimArgs;)V
  .line 722
    return-void
.end method

.method public sendKeyguardVisibilityChanged(Z)V
  .registers 4
  .prologue
  .line 698
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mHandler:Landroid/os/Handler;
    const/16 v1, 312
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
  .line 699
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    iput v0, v1, Landroid/os/Message;->arg1:I
  .line 700
    invoke-virtual { v1 }, Landroid/os/Message;->sendToTarget()V
  .line 701
    return-void
  :L1
  .line 699
    const/4 v0, 0
    goto :L0
.end method

.method public setAlternateUnlockEnabled(Z)V
  .registers 2
  .prologue
  .line 774
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->mAlternateUnlockEnabled:Z
  .line 775
    return-void
.end method
