.class final Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
.super Ljava/lang/Object;
.source "StatusBarPolicy.java"

.field final alarm:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field final battery:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private batteryKey:I

.field final bluetooth:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private bluetoothConnected:Z

.field final clock:Landroid/widget/TextView;

.field private final connectivity:Landroid/net/ConnectivityManager;

.field private final context:Landroid/content/Context;

.field final data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private dataActivity:I

.field private dataState:I

.field final gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private final hasTelephony:Z

.field private listening:Z

.field private final phone:Landroid/telephony/TelephonyManager;

.field private final phoneListener:Landroid/telephony/PhoneStateListener;

.field final phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private serviceState:Landroid/telephony/ServiceState;

.field private signalStrength:Landroid/telephony/SignalStrength;

.field final volume:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.field private final wifi:Landroid/net/wifi/WifiManager;

.field final wifiIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;

.method constructor <init>(Landroid/content/Context;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;Landroid/widget/TextView;)V
  .registers 14
  .prologue
    const/16 v1, 8
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->batteryKey:I
  .line 157
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->receiver:Landroid/content/BroadcastReceiver;
  .line 201
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$2;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneListener:Landroid/telephony/PhoneStateListener;
  .line 67
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
  .line 68
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 69
    iput-object p3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetooth:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 70
    iput-object p4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 71
    iput-object p5, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->volume:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 72
    iput-object p6, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 73
    iput-object p7, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 74
    iput-object p8, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->battery:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 75
    iput-object p9, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->alarm:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
  .line 76
    iput-object p10, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->clock:Landroid/widget/TextView;
  .line 77
    const-string v0, "phone"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
  .line 78
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v2, "wifi"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifi:Landroid/net/wifi/WifiManager;
  .line 79
    const-string v0, "connectivity"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/ConnectivityManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->connectivity:Landroid/net/ConnectivityManager;
  .line 80
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const-string v2, "android.hardware.telephony"
    invoke-virtual { v0, v2 }, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasTelephony:Z
  .line 81
    iget-object v0, p2, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 82
    iget-object v0, p3, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 83
    iget-object v0, p4, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 84
    iget-object v0, p5, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 85
    iget-object v0, p6, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 86
    iget-object v2, p7, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasTelephony:Z
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v2, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 87
    iget-object v0, p9, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 88
    const-string v0, "stat_sys_signal_null"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p7, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 89
    const-string v0, "stat_sys_battery_unknown"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p8, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 90
    const-string v0, "stat_notify_alarm"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p9, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 91
    return-void
  :L1
    move v0, v1
  .line 86
    goto :L0
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->refresh()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/content/Intent;)V
  .registers 2
  .prologue
  .line 39
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateBattery(Landroid/content/Intent;)V
    return-void
.end method

.method static synthetic access$1002(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;
  .registers 2
  .prologue
  .line 39
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->signalStrength:Landroid/telephony/SignalStrength;
    return-object p1
.end method

.method static synthetic access$1102(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/telephony/ServiceState;)Landroid/telephony/ServiceState;
  .registers 2
  .prologue
  .line 39
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->serviceState:Landroid/telephony/ServiceState;
    return-object p1
.end method

.method static synthetic access$1202(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;I)I
  .registers 2
  .prologue
  .line 39
    iput p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataState:I
    return p1
.end method

.method static synthetic access$1302(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;I)I
  .registers 2
  .prologue
  .line 39
    iput p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataActivity:I
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateAlarm()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateVolume()V
    return-void
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Z)Z
  .registers 2
  .prologue
  .line 39
    iput-boolean p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetoothConnected:Z
    return p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateBluetooth()V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/content/Intent;)V
  .registers 2
  .prologue
  .line 39
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateGps(Landroid/content/Intent;)V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateWifi()V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateSignalStrength()V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 1
  .prologue
  .line 39
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateDataIcon()V
    return-void
.end method

.method private airplane()Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 360
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-virtual { v2 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const-string v3, "airplane_mode_on"
    invoke-static { v2, v3, v1 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v2
    if-ne v2, v0, :L1
  :L0
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method private dataOnWifi()Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 443
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 444
    const-string v2, "data_icon_wifi"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :L0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiConnected()Z
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method private hasService()Z
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 364
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->airplane()Z
    move-result v2
    if-eqz v2, :L1
    move v0, v1
  :L0
  .line 371
    return v0
  :L1
  .line 367
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->serviceState:Landroid/telephony/ServiceState;
    if-eqz v2, :L0
  .line 370
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->serviceState:Landroid/telephony/ServiceState;
    invoke-virtual { v2 }, Landroid/telephony/ServiceState;->getState()I
    move-result v2
  .line 371
    if-eq v2, v0, :L2
    const/4 v3, 3
    if-ne v2, v3, :L0
  :L2
    move v0, v1
    goto :L0
.end method

.method private netType()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L6
  .registers 8
  .prologue
    const/4 v1, 0
  :L0
  .line 406
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkType()I
  :L1
    move-result v0
  :L2
  .line 412
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/common/statusbar/MockSignal;->type(Landroid/content/Context;I)I
    move-result v2
  .line 413
    const-string v3, "20"
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
  .line 414
    invoke-static { v4 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v4
    const-string v5, "classic_era"
    const-string v6, "20"
    invoke-interface { v4, v5, v6 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 413
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
  .line 415
    if-eq v2, v0, :L3
    const/4 v1, 1
  :L3
  .line 416
    packed-switch v2, :L17
  :L4
  .line 438
    const-string v0, "g"
  :L5
    return-object v0
  :L6
  .line 409
    move-exception v0
    move v0, v1
    goto :L2
  :L7
  .line 418
    const-string v0, "e"
    goto :L5
  :L8
  .line 424
    const-string v0, "3g"
    goto :L5
  :L9
  .line 429
    if-eqz v3, :L10
    const-string v0, "h"
    goto :L5
  :L10
    const-string v0, "3g"
    goto :L5
  :L11
  .line 432
    const-string v0, "1x"
    goto :L5
  :L12
  .line 434
    if-eqz v1, :L13
    const-string v0, "4g"
    goto :L5
  :L13
    if-eqz v3, :L14
    const-string v0, "h"
    goto :L5
  :L14
    const-string v0, "3g"
    goto :L5
  :L15
  .line 436
    if-eqz v3, :L16
    const-string v0, "h"
    goto :L5
  :L16
    const-string v0, "3g"
    goto :L5
  .line 416
  :L17
  .packed-switch 2
    :L7
    :L8
    :L11
    :L8
    :L8
    :L11
    :L9
    :L9
    :L9
    :L4
    :L8
    :L12
    :L8
    :L9
    :L4
    :L4
    :L4
    :L4
    :L15
  .end packed-switch
.end method

.method private refresh()V
  .registers 1
  .prologue
  .line 196
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateWifi()V
  .line 197
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateSignalStrength()V
  .line 198
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateDataIcon()V
  .line 199
    return-void
.end method

.method private res(Ljava/lang/String;)I
  .registers 6
  .prologue
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "sb_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private signalLevel()I
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 8
  .prologue
    const/4 v1, 4
    const/4 v2, 2
    const/4 v3, 0
  .line 375
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->signalStrength:Landroid/telephony/SignalStrength;
  .line 376
    if-nez v4, :L1
  :L0
  .line 385
    return v3
  :L1
  .line 380
    const-class v0, Landroid/telephony/SignalStrength;
    const-string v5, "getLevel"
    const/4 v6, 0
    new-array v6, v6, [Ljava/lang/Class;
    invoke-virtual { v0, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    const/4 v5, 0
    new-array v5, v5, [Ljava/lang/Object;
    invoke-virtual { v0, v4, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 381
    const/4 v5, 0
    const/4 v6, 4
    invoke-static { v6, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v5, v0 }, Ljava/lang/Math;->max(II)I
  :L2
    move-result v3
    goto :L0
  :L3
  .line 382
    move-exception v0
  .line 384
    invoke-virtual { v4 }, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I
    move-result v0
  .line 385
    if-le v0, v2, :L4
    const/16 v4, 99
    if-ne v0, v4, :L6
  :L4
    move v0, v3
  :L5
    move v3, v0
    goto :L0
  :L6
    const/16 v3, 12
    if-lt v0, v3, :L7
    move v0, v1
    goto :L5
  :L7
    const/16 v1, 8
    if-lt v0, v1, :L8
    const/4 v0, 3
    goto :L5
  :L8
    const/4 v1, 5
    if-lt v0, v1, :L9
    move v0, v2
    goto :L5
  :L9
    const/4 v0, 1
    goto :L5
.end method

.method private static step(I)I
  .registers 3
  .prologue
    const/4 v0, 4
  .line 246
    if-gt p0, v0, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    const/16 v1, 14
    if-gt p0, v1, :L2
    const/4 v0, 1
    goto :L0
  :L2
    const/16 v1, 29
    if-gt p0, v1, :L3
    const/4 v0, 2
    goto :L0
  :L3
    const/16 v1, 49
    if-gt p0, v1, :L4
    const/4 v0, 3
    goto :L0
  :L4
  .line 247
    const/16 v1, 69
    if-le p0, v1, :L0
    const/16 v0, 89
    if-gt p0, v0, :L5
    const/4 v0, 5
    goto :L0
  :L5
    const/4 v0, 6
    goto :L0
.end method

.method private tint()V
  .registers 4
  .prologue
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v1, v1, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v2, v2, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->image:Landroid/widget/ImageView;
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/statusbar/ColorInd;->apply(Landroid/content/Context;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
  .line 484
    return-void
.end method

.method private updateAlarm()V
  .registers 3
  .prologue
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    const-string v1, "alarm"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
  .line 282
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->alarm:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v1, v1, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v0
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 283
    return-void
  :L1
  .line 282
    const/16 v0, 8
    goto :L0
.end method

.method private updateBattery(Landroid/content/Intent;)V
  .registers 11
  .prologue
    const/4 v2, 2
    const/4 v3, 5
    const/4 v0, 1
    const/4 v1, 0
  .line 251
    const-string v4, "level"
    invoke-virtual { p1, v4, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    mul-int/lit8 v4, v4, 100
    const-string v5, "scale"
    const/16 v6, 100
    invoke-virtual { p1, v5, v6 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v5
    invoke-static { v0, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
    div-int v5, v4, v5
  .line 252
    const-string v4, "status"
    invoke-virtual { p1, v4, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    if-ne v4, v2, :L3
    move v4, v0
  :L0
  .line 254
    if-eqz v4, :L14
  .line 256
    const/16 v4, 14
    if-gt v5, v4, :L4
    move v0, v1
  :L1
  .line 257
    add-int/lit8 v4, v0, 10
  .line 258
    iget v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->batteryKey:I
    if-ne v4, v2, :L8
  :L2
  .line 278
    return-void
  :L3
    move v4, v1
  .line 252
    goto :L0
  :L4
  .line 256
    const/16 v4, 29
    if-le v5, v4, :L1
    const/16 v0, 49
    if-gt v5, v0, :L5
    move v0, v2
    goto :L1
  :L5
    const/16 v0, 69
    if-gt v5, v0, :L6
    const/4 v0, 3
    goto :L1
  :L6
    const/16 v0, 89
    if-gt v5, v0, :L7
    const/4 v0, 4
    goto :L1
  :L7
    move v0, v3
    goto :L1
  :L8
  .line 261
    new-instance v6, Landroid/graphics/drawable/AnimationDrawable;
    invoke-direct { v6 }, Landroid/graphics/drawable/AnimationDrawable;-><init>()V
    move v5, v0
  :L9
  .line 262
    if-gt v5, v3, :L12
  .line 263
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v8, "stat_sys_battery_charge_anim"
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-direct { p0, v7 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v7
    invoke-virtual { v2, v7 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v7
  .line 264
    if-ne v5, v0, :L11
    if-ge v0, v3, :L11
    const/16 v2, 2000
  :L10
  .line 263
    invoke-virtual { v6, v7, v2 }, Landroid/graphics/drawable/AnimationDrawable;->addFrame(Landroid/graphics/drawable/Drawable;I)V
  .line 262
    add-int/lit8 v2, v5, 1
    move v5, v2
    goto :L9
  :L11
  .line 264
    const/16 v2, 1000
    goto :L10
  :L12
  .line 266
    invoke-virtual { v6, v1 }, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->battery:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 268
    invoke-virtual { v6 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
    move v0, v4
  :L13
  .line 277
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->batteryKey:I
    goto :L2
  :L14
  .line 270
    invoke-static { v5 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->step(I)I
    move-result v0
  .line 271
    iget v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->batteryKey:I
    if-eq v0, v1, :L2
  .line 274
    const/4 v1, 7
    new-array v1, v1, [I
    fill-array-data v1, :L15
  .line 275
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->battery:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "stat_sys_battery_"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    aget v1, v1, v0
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v3, v1 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L13
  .line 274
  :L15
  .array-data 4
    0x0
    0xa
    0x14
    0x28
    0x3c
    0x50
    0x64
  .end array-data
.end method

.method private updateBluetooth()V
  .catch Ljava/lang/SecurityException; { :L0 .. :L1 } :L12
  .catch Ljava/lang/SecurityException; { :L3 .. :L5 } :L13
  .registers 8
  .prologue
    const/4 v6, 2
    const/4 v1, 1
    const/4 v2, 0
  :L0
  .line 297
  .line 299
    invoke-static { }, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;
    move-result-object v3
  .line 300
    if-eqz v3, :L8
    invoke-virtual { v3 }, Landroid/bluetooth/BluetoothAdapter;->getState()I
  :L1
    move-result v0
    const/16 v4, 12
    if-ne v0, v4, :L8
    move v0, v1
  :L2
  .line 301
    if-eqz v0, :L5
  :L3
  .line 303
    iget-boolean v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetoothConnected:Z
    const/4 v5, 1
    invoke-virtual { v3, v5 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v5
    if-eq v5, v6, :L4
    const/4 v5, 2
  .line 304
    invoke-virtual { v3, v5 }, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I
    move-result v3
    if-ne v3, v6, :L9
  :L4
    or-int/2addr v1, v4
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetoothConnected:Z
  :L5
  .line 309
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetooth:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetoothConnected:Z
    if-eqz v1, :L10
  .line 310
    const-string v1, "stat_sys_data_bluetooth_connected"
  :L6
  .line 309
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 311
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->bluetooth:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v1, v1, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    if-eqz v0, :L11
    move v0, v2
  :L7
    invoke-virtual { v1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 312
    return-void
  :L8
    move v0, v2
  .line 300
    goto :L2
  :L9
    move v1, v2
  .line 304
    goto :L4
  :L10
  .line 310
    const-string v1, "stat_sys_data_bluetooth"
    goto :L6
  :L11
  .line 311
    const/16 v0, 8
    goto :L7
  :L12
  .line 306
    move-exception v0
    move v0, v2
    goto :L5
  :L13
    move-exception v1
    goto :L5
.end method

.method private updateDataIcon()V
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L17
  .registers 8
  .prologue
    const/4 v4, 2
    const/4 v2, 1
    const/4 v1, 0
  .line 448
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasTelephony:Z
    if-nez v0, :L1
  :L0
  .line 480
    return-void
  :L1
  .line 451
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
  .line 453
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->airplane()Z
    move-result v3
    if-eqz v3, :L4
    move v0, v1
  :L2
  .line 478
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v2, v2, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    if-eqz v0, :L16
  :L3
    invoke-virtual { v2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 479
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->tint()V
    goto :L0
  :L4
  .line 455
    const/4 v3, 5
    if-eq v0, v3, :L5
    if-nez v0, :L15
  :L5
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getDataState()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataState:I
  :L6
  .line 461
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasService()Z
    move-result v0
    if-eqz v0, :L14
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataState:I
    if-eq v0, v4, :L7
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataOnWifi()Z
    move-result v0
    if-eqz v0, :L14
  :L7
  .line 462
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->netType()Ljava/lang/String;
    move-result-object v3
  .line 463
    const-string v0, "4g"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-virtual { v3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    const-string v4, "fy_stat_sys_data_fully_connected_4g"
    const-string v5, "drawable"
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
  .line 465
    invoke-virtual { v6 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v6
  .line 464
    invoke-virtual { v3, v4, v5, v6 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  :L8
    move v0, v2
  .line 472
    goto :L2
  :L9
  .line 467
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataActivity:I
    if-ne v0, v2, :L11
    const-string v0, "in_"
  :L10
  .line 470
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "stat_sys_data_"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v4, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
    goto :L8
  :L11
  .line 468
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataActivity:I
    if-ne v0, v4, :L12
    const-string v0, "out_"
    goto :L10
  :L12
  .line 469
    iget v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->dataActivity:I
    const/4 v4, 3
    if-ne v0, v4, :L13
    const-string v0, "inandout_"
    goto :L10
  :L13
    const-string v0, "connected_"
    goto :L10
  :L14
    move v0, v1
  .line 473
    goto/16 :L2
  :L15
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->data:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    const-string v3, "stat_sys_no_sim"
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
    move v0, v2
    goto/16 :L2
  :L16
  .line 478
    const/16 v1, 8
    goto/16 :L3
  :L17
  .line 458
    move-exception v0
    goto/16 :L6
.end method

.method private updateGps(Landroid/content/Intent;)V
  .registers 7
  .prologue
    const/16 v4, 500
    const/4 v3, 0
  .line 341
    const-string v0, "enabled"
    invoke-virtual { p1, v0, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
  .line 342
    const-string v1, "android.location.GPS_FIX_CHANGE"
    invoke-virtual { p1 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    const-string v1, "stat_sys_gps_on"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 357
    return-void
  :L1
  .line 345
    const-string v1, "android.location.GPS_ENABLED_CHANGE"
    invoke-virtual { p1 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    if-nez v0, :L2
  .line 346
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L2
  .line 349
    new-instance v0, Landroid/graphics/drawable/AnimationDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/AnimationDrawable;-><init>()V
  .line 350
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    const-string v2, "stat_sys_gps_acquiring"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1, v4 }, Landroid/graphics/drawable/AnimationDrawable;->addFrame(Landroid/graphics/drawable/Drawable;I)V
  .line 351
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    const-string v2, "stat_sys_gps_on"
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1, v4 }, Landroid/graphics/drawable/AnimationDrawable;->addFrame(Landroid/graphics/drawable/Drawable;I)V
  .line 352
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V
  .line 353
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 354
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->gps:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
.end method

.method private updateSignalStrength()V
  .registers 4
  .prologue
  .line 390
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasTelephony:Z
    if-nez v0, :L1
  :L0
  .line 402
    return-void
  :L1
  .line 393
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->airplane()Z
    move-result v0
    if-eqz v0, :L3
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    const-string v1, "stat_sys_signal_flightmode"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  :L2
  .line 401
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->tint()V
    goto :L0
  :L3
  .line 395
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->hasService()Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    const/4 v1, 5
    if-eq v0, v1, :L5
  :L4
  .line 396
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    const-string v1, "stat_sys_signal_null"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
    goto :L2
  :L5
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, "stat_sys_r_signal_"
  :L6
  .line 399
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneSignal:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->signalLevel()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
    goto :L2
  :L7
  .line 398
    const-string v0, "stat_sys_signal_"
    goto :L6
.end method

.method private updateVolume()V
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v3, 1
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    const-string v2, "audio"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/AudioManager;
  .line 287
    invoke-virtual { v0 }, Landroid/media/AudioManager;->getRingerMode()I
    move-result v0
  .line 288
    if-eqz v0, :L0
    if-ne v0, v3, :L5
  :L0
    move v2, v3
  :L1
  .line 289
    if-eqz v2, :L3
  .line 290
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->volume:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    if-ne v0, v3, :L6
  .line 291
    const-string v0, "stat_sys_ringer_vibrate"
  :L2
  .line 290
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v4, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  :L3
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->volume:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v3, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    if-eqz v2, :L7
    move v0, v1
  :L4
    invoke-virtual { v3, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 294
    return-void
  :L5
    move v2, v1
  .line 288
    goto :L1
  :L6
  .line 291
    const-string v0, "stat_sys_ringer_silent"
    goto :L2
  :L7
  .line 293
    const/16 v0, 8
    goto :L4
.end method

.method private updateWifi()V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L4
  .registers 6
  .prologue
    const/4 v1, 0
  .line 325
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiConnected()Z
    move-result v0
    if-nez v0, :L1
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 338
    return-void
  :L1
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifi:Landroid/net/wifi/WifiManager;
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v0
  .line 332
    invoke-virtual { v0 }, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v0
    const/4 v2, 4
    invoke-static { v0, v2 }, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I
  :L2
    move-result v0
  :L3
  .line 336
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "stat_sys_wifi_signal_"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    add-int/lit8 v0, v0, 1
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->res(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->setImageResource(I)Z
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->wifiIcon:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarIcon;->view:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L4
  .line 333
    move-exception v0
    move v0, v1
    goto :L3
.end method

.method private wifiConnected()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L4
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 316
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->connectivity:Landroid/net/ConnectivityManager;
    invoke-virtual { v2 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v2
  .line 317
    if-eqz v2, :L3
    invoke-virtual { v2 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v3
    if-eqz v3, :L3
    invoke-virtual { v2 }, Landroid/net/NetworkInfo;->getType()I
  :L1
    move-result v2
    if-ne v2, v0, :L3
  :L2
  .line 319
    return v0
  :L3
    move v0, v1
  .line 317
    goto :L2
  :L4
  .line 318
    move-exception v0
    move v0, v1
  .line 319
    goto :L2
.end method

.method start()V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 8
  .prologue
    const/4 v6, 1
    const/4 v0, 0
  .line 98
    new-instance v1, Landroid/content/IntentFilter;
    invoke-direct { v1 }, Landroid/content/IntentFilter;-><init>()V
  .line 99
    const-string v2, "android.intent.action.TIME_TICK"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 100
    const-string v2, "android.intent.action.TIME_SET"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 101
    const-string v2, "android.intent.action.CONFIGURATION_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 102
    const-string v2, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 103
    const-string v2, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 104
    const-string v2, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 105
    const-string v2, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 106
    const-string v2, "android.media.VIBRATE_SETTING_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 107
    const-string v2, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 108
    const-string v2, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 109
    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 110
    const-string v2, "android.net.wifi.STATE_CHANGE"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 111
    const-string v2, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 112
    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 113
    const-string v2, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 114
    const-string v2, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 115
    const-string v2, "android.location.GPS_ENABLED_CHANGE"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 116
    const-string v2, "android.location.GPS_FIX_CHANGE"
    invoke-virtual { v1, v2 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 117
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->receiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v2, v3, v1 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 118
    const/16 v1, 448
  .line 121
    const/4 v2, 3
    new-array v2, v2, [I
    const/16 v3, 449
    aput v3, v2, v0
    aput v1, v2, v6
    const/4 v1, 2
    const/16 v3, 256
    aput v3, v2, v1
    array-length v1, v2
  :L0
    if-ge v0, v1, :L2
    aget v3, v2, v0
  :L1
  .line 124
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneListener:Landroid/telephony/PhoneStateListener;
    invoke-virtual { v4, v5, v3 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L2
  .line 130
    iput-boolean v6, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->listening:Z
  .line 131
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateClock()V
  .line 132
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateAlarm()V
  .line 133
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateVolume()V
  .line 134
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateBluetooth()V
  .line 135
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateWifi()V
  .line 136
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateSignalStrength()V
  .line 137
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateDataIcon()V
  .line 138
    return-void
  :L3
  .line 126
    move-exception v3
  .line 121
    add-int/lit8 v0, v0, 1
    goto :L0
.end method

.method stop()V
  .catch Ljava/lang/IllegalArgumentException; { :L2 .. :L3 } :L6
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 4
  .prologue
    const/4 v1, 0
  .line 141
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->listening:Z
    if-nez v0, :L1
  :L0
  .line 155
    return-void
  :L1
  .line 144
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->listening:Z
  :L2
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->receiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L3
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phone:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->phoneListener:Landroid/telephony/PhoneStateListener;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L4
    goto :L0
  :L5
  .line 152
    move-exception v0
    goto :L0
  :L6
  .line 147
    move-exception v0
    goto :L3
.end method

.method updateClock()V
  .registers 6
  .prologue
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "H:mm"
  :L0
  .line 232
    new-instance v1, Ljava/text/SimpleDateFormat;
    invoke-direct { v1, v0 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v1
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->context:Landroid/content/Context;
    invoke-static { v0 }, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
    const/4 v0, -1
  :L1
  .line 234
    if-ltz v0, :L5
  .line 235
    new-instance v2, Landroid/text/SpannableStringBuilder;
    invoke-direct { v2, v1 }, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V
  .line 236
    new-instance v3, Landroid/text/style/RelativeSizeSpan;
    const v4, 1060320051
    invoke-direct { v3, v4 }, Landroid/text/style/RelativeSizeSpan;-><init>(F)V
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    const/16 v4, 34
    invoke-virtual { v2, v3, v0, v1, v4 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->clock:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 241
    return-void
  :L3
  .line 231
    const-string v0, "h:mm a"
    goto :L0
  :L4
  .line 233
    const/16 v0, 32
    invoke-virtual { v1, v0 }, Ljava/lang/String;->lastIndexOf(I)I
    move-result v0
    goto :L1
  :L5
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->clock:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L2
.end method
