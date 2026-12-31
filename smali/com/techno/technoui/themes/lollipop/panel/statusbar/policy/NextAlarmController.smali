.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
.super Landroid/content/BroadcastReceiver;
.source "NextAlarmController.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;
  }
.end annotation

.field private mAlarmManager:Landroid/app/AlarmManager;

.field private final mChangeCallbacks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;",
      ">;"
    }
  .end annotation
.end field

.field private mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 37
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
  .line 32
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mChangeCallbacks:Ljava/util/ArrayList;
  .line 38
    const-string v0, "alarm"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mAlarmManager:Landroid/app/AlarmManager;
  .line 39
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct { v0 }, Landroid/content/IntentFilter;-><init>()V
  .line 40
    const-string v1, "android.intent.action.USER_SWITCHED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 41
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-virtual { v0, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
  .line 42
    invoke-virtual { p1, p0, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
  .line 43
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->updateNextAlarm()V
  .line 44
    return-void
.end method

.method private fireNextAlarmChanged()V
  .registers 5
  .prologue
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 75
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;->onNextAlarmChanged(Landroid/app/AlarmManager$AlarmClockInfo;)V
  .line 75
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 78
    return-void
.end method

.method private updateNextAlarm()V
  .registers 2
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mAlarmManager:Landroid/app/AlarmManager;
    invoke-virtual { v0 }, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
  .line 70
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->fireNextAlarmChanged()V
  .line 71
    return-void
.end method

.method public addStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;)V
  .registers 3
  .prologue
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-interface { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;->onNextAlarmChanged(Landroid/app/AlarmManager$AlarmClockInfo;)V
  .line 54
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 47
    const-string v0, "NextAlarmController state:"
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
  .line 48
    const-string v0, "  mNextAlarm="
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-virtual { p2, v0 }, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
  .line 49
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 61
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 62
    const-string v1, "android.intent.action.USER_SWITCHED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
  .line 63
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 64
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->updateNextAlarm()V
  :L1
  .line 66
    return-void
.end method

.method public removeStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;)V
  .registers 3
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->mChangeCallbacks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 58
    return-void
.end method
