.class Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "StatusBarPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .registers 2
  .prologue
  .line 157
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 7
  .prologue
    const/4 v0, 0
  .line 160
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
  .line 161
    const-string v2, "android.intent.action.TIME_TICK"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "android.intent.action.TIME_SET"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "android.intent.action.CONFIGURATION_CHANGED"
  .line 162
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L0
    const-string v2, "android.intent.action.TIMEZONE_CHANGED"
  .line 163
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  :L0
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->updateClock()V
  .line 165
    const-string v0, "android.intent.action.CONFIGURATION_CHANGED"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  :L1
  .line 191
    return-void
  :L2
  .line 168
    const-string v2, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/content/Intent;)V
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto :L1
  :L3
  .line 171
    const-string v2, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto :L1
  :L4
  .line 173
    const-string v2, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    const-string v2, "android.media.VIBRATE_SETTING_CHANGED"
  .line 174
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
  :L5
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$300(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto :L1
  :L6
  .line 176
    const-string v2, "android.bluetooth.adapter.action.STATE_CHANGED"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L7
  .line 177
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$402(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Z)Z
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$500(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto :L1
  :L7
  .line 179
    const-string v2, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L9
  .line 180
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    const-string v2, "android.bluetooth.adapter.extra.CONNECTION_STATE"
    invoke-virtual { p2, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    const/4 v3, 2
    if-ne v2, v3, :L8
    const/4 v0, 1
  :L8
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$402(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Z)Z
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$500(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto :L1
  :L9
  .line 183
    const-string v0, "android.location.GPS_ENABLED_CHANGE"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L10
    const-string v0, "android.location.GPS_FIX_CHANGE"
  .line 184
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  :L10
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0, p2 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$600(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;Landroid/content/Intent;)V
    goto :L1
  :L11
  .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$700(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$800(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/StatusBarPolicy;)V
    goto/16 :L1
.end method
