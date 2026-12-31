.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
.super Ljava/lang/Object;
.source "KeyguardUpdateMonitor40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
  }
.end annotation

.field private final static DEBUG:Z = false

.field final static LOW_BATTERY_THRESHOLD:I = 20

.field private final static MSG_BATTERY_UPDATE:I = 302

.field private final static MSG_CARRIER_INFO_UPDATE:I = 303

.field private final static MSG_CLOCK_VISIBILITY_CHANGED:I = 307

.field private final static MSG_DEVICE_PROVISIONED:I = 308

.field private final static MSG_PHONE_STATE_CHANGED:I = 306

.field private final static MSG_RINGER_MODE_CHANGED:I = 305

.field private final static MSG_SIM_STATE_CHANGE:I = 304

.field private final static MSG_TIME_UPDATE:I = 301

.field private final static TAG:Ljava/lang/String; = "KeyguardUpdateMonitor40"

.field private mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;

.field private mClockVisible:Z

.field private mContentObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private mDeviceProvisioned:Z

.field private mFailedAttempts:I

.field private mHandler:Landroid/os/Handler;

.field private mInfoCallbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;",
      ">;"
    }
  .end annotation
.end field

.field private mKeyguardBypassEnabled:Z

.field private mPhoneState:I

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mRingMode:I

.field private mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field private mSimStateCallbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;",
      ">;"
    }
  .end annotation
.end field

.field private mTelephonyPlmn:Ljava/lang/CharSequence;

.field private mTelephonySpn:Ljava/lang/CharSequence;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 178
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 76
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 87
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mFailedAttempts:I
  .line 93
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
  .line 94
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
  .line 179
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
  .line 181
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
  .line 213
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v3, "config_bypass_keyguard_if_slider_open"
    const-string v4, "bool"
    const-string v5, "android"
    invoke-virtual { v0, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 214
    if-eqz v0, :L4
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    if-eqz v0, :L4
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mKeyguardBypassEnabled:Z
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
  .line 217
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "device_provisioned"
  .line 216
    invoke-static { v0, v3, v2 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L5
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
  .line 221
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    if-nez v0, :L3
  .line 222
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$2;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
    invoke-direct { v0, p0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Landroid/os/Handler;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "device_provisioned"
  .line 236
    invoke-static { v3 }, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
  .line 235
    invoke-virtual { v0, v3, v2, v4 }, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v3, "device_provisioned"
    invoke-static { v0, v3, v2 }, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L6
    move v0, v1
  :L2
  .line 243
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    if-eq v0, v3, :L3
  .line 244
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
  .line 245
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    if-eqz v0, :L3
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
    const/16 v4, 308
    invoke-virtual { v3, v4 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L3
  .line 252
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40;->stateFromTelephony(Landroid/content/Context;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 254
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    const/16 v3, 100
    invoke-direct { v0, v1, v3, v2, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;-><init>(IIII)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
  .line 256
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getDefaultPlmn()Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonyPlmn:Ljava/lang/CharSequence;
  .line 259
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 260
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 261
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 262
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 263
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 264
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 265
    const-string v1, "android.intent.action.PHONE_STATE"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 266
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 267
    const-string v1, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 268
    new-instance v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mReceiver:Landroid/content/BroadcastReceiver;
  .line 302
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 303
    return-void
  :L4
    move v0, v2
  .line 214
    goto/16 :L0
  :L5
    move v0, v2
  .line 216
    goto/16 :L1
  :L6
    move v0, v2
  .line 241
    goto :L2
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleTimeUpdate()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)V
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleBatteryUpdate(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)V
    return-void
.end method

.method static synthetic access$1002(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 54
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonySpn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonySpnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleCarrierInfoUpdate()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;)V
  .registers 2
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleSimStateChange(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
  .registers 1
  .prologue
  .line 54
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleClockVisibilityChanged()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Z
  .registers 2
  .prologue
  .line 54
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Z)Z
  .registers 2
  .prologue
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/content/Context;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    return-object v0
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 54
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonyPlmn:Ljava/lang/CharSequence;
    return-object p1
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 3
  .prologue
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getTelephonyPlmnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method private getDefaultPlmn()Ljava/lang/CharSequence;
  .registers 6
  .prologue
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
  .line 461
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "kg40_lockscreen_carrier_default"
    const-string v3, "string"
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 460
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method private getTelephonyPlmnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 445
    const-string v0, "showPlmn"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L2
  .line 446
    const-string v0, "plmn"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 447
    if-eqz v0, :L1
  :L0
  .line 453
    return-object v0
  :L1
  .line 450
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->getDefaultPlmn()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L0
  :L2
  .line 453
    const/4 v0, 0
    goto :L0
.end method

.method private getTelephonySpnFrom(Landroid/content/Intent;)Ljava/lang/CharSequence;
  .registers 4
  .prologue
  .line 469
    const-string v0, "showSpn"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 470
    const-string v0, "spn"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 471
    if-eqz v0, :L1
  :L0
  .line 475
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private handleBatteryUpdate(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)V
  .registers 7
  .prologue
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
  .line 354
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isBatteryUpdateInteresting(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v0
  .line 355
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
  .line 356
    if-eqz v0, :L1
  .line 357
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
  .line 360
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v2
    invoke-static { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v3
    iget v4, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
  .line 359
    invoke-interface { v0, v2, v3, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRefreshBatteryInfo(ZZI)V
  .line 357
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 363
    return-void
.end method

.method private handleCarrierInfoUpdate()V
  .registers 5
  .prologue
  .line 372
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonyPlmn:Ljava/lang/CharSequence;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonySpn:Ljava/lang/CharSequence;
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 372
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 375
    return-void
.end method

.method private handleClockVisibilityChanged()V
  .registers 3
  .prologue
  .line 398
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onClockVisibilityChanged()V
  .line 398
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 401
    return-void
.end method

.method private handleSimStateChange(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;)V
  .registers 5
  .prologue
  .line 381
    iget-object v2, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;->simState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 388
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v2, v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    if-eq v2, v0, :L1
  .line 389
    iput-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 390
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;->onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 390
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 394
    return-void
.end method

.method private handleTimeUpdate()V
  .registers 3
  .prologue
  .line 343
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onTimeChanged()V
  .line 343
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 346
    return-void
.end method

.method private static isBatteryLow(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
  .registers 3
  .prologue
  .line 437
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    const/16 v1, 20
    if-ge v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private static isBatteryUpdateInteresting(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
  .registers 8
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 413
    invoke-static { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v3
  .line 414
    invoke-static { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v4
  .line 415
    if-ne v4, v0, :L2
    if-ne v3, v0, :L2
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->status:I
    iget v5, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->status:I
    if-eq v2, v5, :L2
    move v2, v0
  :L0
  .line 420
    if-ne v4, v3, :L1
    if-eqz v2, :L3
  :L1
  .line 433
    return v0
  :L2
    move v2, v1
  .line 415
    goto :L0
  :L3
  .line 425
    if-eqz v3, :L4
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    iget v4, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    if-ne v2, v4, :L1
  :L4
  .line 430
    if-nez v3, :L5
    invoke-static { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isBatteryLow(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v2
    if-eqz v2, :L5
    iget v2, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    if-ne v2, v3, :L1
  :L5
    move v0, v1
  .line 433
    goto :L1
.end method

.method private static isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
  .registers 4
  .prologue
    const/4 v0, 1
  .line 408
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->plugged:I
    if-eq v1, v0, :L0
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->plugged:I
    const/4 v2, 2
    if-ne v1, v2, :L1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public clearFailedAttempts()V
  .registers 2
  .prologue
  .line 637
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mFailedAttempts:I
  .line 638
    return-void
.end method

.method public getBatteryLevel()I
  .registers 2
  .prologue
  .line 609
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    iget v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    return v0
.end method

.method public getFailedAttempts()I
  .registers 2
  .prologue
  .line 633
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mFailedAttempts:I
    return v0
.end method

.method public getPhoneState()I
  .registers 2
  .prologue
  .line 649
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
    return v0
.end method

.method public getSimState()Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .registers 2
  .prologue
  .line 580
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    return-object v0
.end method

.method public getTelephonyPlmn()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 617
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonyPlmn:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTelephonySpn()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 621
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonySpn:Ljava/lang/CharSequence;
    return-object v0
.end method

.method protected handleDeviceProvisioned()V
  .registers 3
  .prologue
  .line 306
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onDeviceProvisioned()V
  .line 306
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L2
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  .line 312
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
  :L2
  .line 314
    return-void
.end method

.method protected handlePhoneStateChanged(Ljava/lang/String;)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 318
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_IDLE:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 319
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
  :L0
    move v1, v0
  :L1
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L4
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onPhoneStateChanged(I)V
  .line 325
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L2
  .line 320
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_OFFHOOK:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 321
    const/4 v1, 2
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
    goto :L0
  :L3
  .line 322
    sget-object v1, Landroid/telephony/TelephonyManager;->EXTRA_STATE_RINGING:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 323
    const/4 v1, 1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
    goto :L0
  :L4
  .line 328
    return-void
.end method

.method protected handleRingerModeChange(I)V
  .registers 4
  .prologue
  .line 332
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mRingMode:I
  .line 333
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRingerModeChanged(I)V
  .line 333
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 336
    return-void
.end method

.method public isClockVisible()Z
  .registers 2
  .prologue
  .line 645
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mClockVisible:Z
    return v0
.end method

.method public isDeviceCharged()Z
  .registers 3
  .prologue
  .line 604
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    iget v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->status:I
    const/4 v1, 5
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    iget v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    const/16 v1, 100
    if-lt v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public isDevicePluggedIn()Z
  .registers 2
  .prologue
  .line 600
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v0
    return v0
.end method

.method public isDeviceProvisioned()Z
  .registers 2
  .prologue
  .line 629
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mDeviceProvisioned:Z
    return v0
.end method

.method public isKeyguardBypassEnabled()Z
  .registers 2
  .prologue
  .line 596
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mKeyguardBypassEnabled:Z
    return v0
.end method

.method public registerInfoCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;)V
  .registers 5
  .prologue
  .line 543
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 544
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 546
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->shouldShowBatteryInfo()Z
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;->level:I
    invoke-interface { p1, v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRefreshBatteryInfo(ZZI)V
  .line 548
    invoke-interface { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onTimeChanged()V
  .line 549
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mRingMode:I
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRingerModeChanged(I)V
  .line 550
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mPhoneState:I
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onPhoneStateChanged(I)V
  .line 551
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonyPlmn:Ljava/lang/CharSequence;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mTelephonySpn:Ljava/lang/CharSequence;
    invoke-interface { p1, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onRefreshCarrierInfo(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 552
    invoke-interface { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$InfoCallback;->onClockVisibilityChanged()V
  :L0
  .line 557
    return-void
.end method

.method public registerSimStateCallback(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;)V
  .registers 3
  .prologue
  .line 564
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 567
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimState:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;->onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  :L0
  .line 572
    return-void
.end method

.method public release()V
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
    if-eqz v0, :L2
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
    invoke-virtual { v0, v1 }, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
  .line 72
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mContentObserver:Landroid/database/ContentObserver;
  :L2
  .line 74
    return-void
  :L3
  .line 68
    move-exception v0
    goto :L1
.end method

.method public removeCallback(Ljava/lang/Object;)V
  .registers 3
  .prologue
  .line 485
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mInfoCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mSimStateCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 487
    return-void
.end method

.method public reportClockVisible(Z)V
  .registers 4
  .prologue
  .line 575
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mClockVisible:Z
  .line 576
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mHandler:Landroid/os/Handler;
    const/16 v1, 307
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 577
    return-void
.end method

.method public reportFailedAttempt()V
  .registers 2
  .prologue
  .line 641
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mFailedAttempts:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mFailedAttempts:I
  .line 642
    return-void
.end method

.method public reportSimUnlocked()V
  .registers 3
  .prologue
  .line 592
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->handleSimStateChange(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;)V
  .line 593
    return-void
.end method

.method public shouldShowBatteryInfo()Z
  .registers 2
  .prologue
  .line 613
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isPluggedIn(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->mBatteryStatus:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->isBatteryLow(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;)Z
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
