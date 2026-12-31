.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
.super Landroid/content/BroadcastReceiver;
.source "BatteryController.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "BatteryController"

.field private final mChangeCallbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;",
      ">;"
    }
  .end annotation
.end field

.field private mCharged:Z

.field private mCharging:Z

.field private mLevel:I

.field private mPluggedIn:Z

.field private final mPowerManager:Landroid/os/PowerManager;

.field private mPowerSave:Z

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 33
    const-string v0, "BatteryController"
    const/4 v1, 3
    invoke-static { v0, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    sput-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->DEBUG:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 44
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
  .line 35
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
  .line 45
    const-string v0, "power"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerManager:Landroid/os/PowerManager;
  .line 47
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 48
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 49
    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 50
    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGING"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 51
    invoke-virtual { p1, p0, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 53
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->updatePowerSave()V
  .line 54
    return-void
.end method

.method private fireBatteryLevelChanged()V
  .registers 7
  .prologue
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 112
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mLevel:I
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPluggedIn:Z
    iget-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharging:Z
    invoke-interface { v0, v3, v4, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;->onBatteryLevelChanged(IZZ)V
  .line 112
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 115
    return-void
.end method

.method private firePowerSaveChanged()V
  .registers 4
  .prologue
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 119
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;->onPowerSaveChanged()V
  .line 119
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 122
    return-void
.end method

.method private setPowerSave(Z)V
  .registers 5
  .prologue
  .line 104
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerSave:Z
    if-ne p1, v0, :L1
  :L0
  .line 108
    return-void
  :L1
  .line 105
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerSave:Z
  .line 106
    sget-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->DEBUG:Z
    if-eqz v0, :L3
    const-string v1, "BatteryController"
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Power save is "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerSave:Z
    if-eqz v0, :L4
    const-string v0, "on"
  :L2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 107
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->firePowerSaveChanged()V
    goto :L0
  :L4
  .line 106
    const-string v0, "off"
    goto :L2
.end method

.method private updatePowerSave()V
  .registers 2
  .prologue
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerManager:Landroid/os/PowerManager;
    invoke-virtual { v0 }, Landroid/os/PowerManager;->isPowerSaveMode()Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->setPowerSave(Z)V
  .line 101
    return-void
.end method

.method public addStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;)V
  .registers 5
  .prologue
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 67
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mLevel:I
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPluggedIn:Z
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharging:Z
    invoke-interface { p1, v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;->onBatteryLevelChanged(IZZ)V
  .line 68
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 57
    const-string v0, "BatteryController state:"
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
  .line 58
    const-string v0, "  mLevel="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mLevel:I
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(I)V
  .line 59
    const-string v0, "  mPluggedIn="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPluggedIn:Z
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Z)V
  .line 60
    const-string v0, "  mCharging="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharging:Z
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Z)V
  .line 61
    const-string v0, "  mCharged="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharged:Z
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Z)V
  .line 62
    const-string v0, "  mPowerSave="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerSave:Z
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Z)V
  .line 63
    return-void
.end method

.method public isPowerSave()Z
  .registers 2
  .prologue
  .line 96
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPowerSave:Z
    return v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 75
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 76
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L7
  .line 77
    const/high16 v0, 0x42c80000
    const-string v3, "level"
  .line 78
    invoke-virtual { p2, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v0, v3
    const-string v3, "scale"
    const/16 v4, 100
  .line 79
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v0, v3
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mLevel:I
  .line 80
    const-string v0, "plugged"
    invoke-virtual { p2, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L5
    move v0, v1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mPluggedIn:Z
  .line 82
    const-string v0, "status"
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 84
    const/4 v0, 5
    if-ne v3, v0, :L6
    move v0, v1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharged:Z
  .line 85
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharged:Z
    if-nez v0, :L2
    const/4 v0, 2
    if-ne v3, v0, :L3
  :L2
    move v2, v1
  :L3
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mCharging:Z
  .line 87
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->fireBatteryLevelChanged()V
  :L4
  .line 93
    return-void
  :L5
    move v0, v2
  .line 80
    goto :L0
  :L6
    move v0, v2
  .line 84
    goto :L1
  :L7
  .line 88
    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
  .line 89
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->updatePowerSave()V
    goto :L4
  :L8
  .line 90
    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGING"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 91
    const-string v0, "mode"
    invoke-virtual { p2, v0, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->setPowerSave(Z)V
    goto :L4
.end method

.method public removeStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;)V
  .registers 3
  .prologue
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 72
    return-void
.end method
