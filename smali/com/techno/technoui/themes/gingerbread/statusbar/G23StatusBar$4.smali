.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;
.super Landroid/content/BroadcastReceiver;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
  .registers 2
  .prologue
  .line 956
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .catch Ljava/lang/Throwable; { :L1 .. :L17 } :L2
  .registers 5
  .prologue
  .line 959
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 960
    if-nez v0, :L1
  :L0
  .line 993
    return-void
  :L1
  .line 964
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 965
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateBattery(Landroid/content/Intent;)V
    goto :L0
  :L2
  .line 990
    move-exception v0
    goto :L0
  :L3
  .line 966
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    const-string v1, "android.intent.action.TIME_SET"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"
  .line 967
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
  :L4
  .line 968
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateClock()V
    goto :L0
  :L5
  .line 969
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
  .line 970
    const-string v0, "time-zone"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 971
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    if-eqz v0, :L7
    invoke-static { v0 }, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    move-result-object v0
  :L6
    invoke-static { v0 }, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;
    move-result-object v0
    iput-object v0, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->cal:Ljava/util/Calendar;
  .line 972
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateClock()V
    goto :L0
  :L7
  .line 971
    invoke-static { }, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;
    move-result-object v0
    goto :L6
  :L8
  .line 973
    const-string v1, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  .line 974
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateVolume()V
    goto :L0
  :L9
  .line 975
    const-string v1, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
    const-string v1, "android.intent.action.ALARM_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L11
  :L10
  .line 976
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateAlarm()V
    goto :L0
  :L11
  .line 977
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L12
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
  .line 978
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L12
    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"
  .line 979
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L12
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"
  .line 980
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L13
  :L12
  .line 981
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateBluetooth()V
    goto/16 :L0
  :L13
  .line 982
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    const-string v1, "android.net.wifi.STATE_CHANGE"
  .line 983
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    const-string v1, "android.net.conn.INET_CONDITION_ACTION"
  .line 984
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L15
  :L14
  .line 985
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateConnectivity()V
    goto/16 :L0
  :L15
  .line 986
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L16
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  :L16
  .line 987
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateSignalStrength()V
  .line 988
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$4;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->updateDataIcon()V
  :L17
    goto/16 :L0
.end method
