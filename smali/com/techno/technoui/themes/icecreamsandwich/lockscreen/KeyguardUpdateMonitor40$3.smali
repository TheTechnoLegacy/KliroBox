.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;
.super Landroid/content/BroadcastReceiver;
.source "KeyguardUpdateMonitor40.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;-><init>(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)V
  .registers 2
  .prologue
  .line 268
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 10
  .prologue
    const/4 v4, 1
    const/4 v5, 0
  .line 271
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 274
    const-string v1, "android.intent.action.TIME_TICK"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.TIME_SET"
  .line 275
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"
  .line 276
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  :L0
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    const/16 v2, 301
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L1
  .line 300
    return-void
  :L2
  .line 278
    const-string v1, "android.provider.Telephony.SPN_STRINGS_UPDATED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$900(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$802(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$1100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Landroid/content/Intent;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$1002(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    const/16 v2, 303
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    goto :L1
  :L3
  .line 282
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 283
    const-string v0, "status"
    invoke-virtual { p2, v0, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 284
    const-string v1, "plugged"
    invoke-virtual { p2, v1, v5 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v1
  .line 285
    const-string v2, "level"
    invoke-virtual { p2, v2, v5 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
  .line 286
    const-string v3, "health"
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 287
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v4
    const/16 v5, 302
    new-instance v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;
    invoke-direct { v6, v0, v2, v1, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$BatteryStatus;-><init>(IIII)V
    invoke-virtual { v4, v5, v6 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
  .line 289
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    goto :L1
  :L4
  .line 290
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    const/16 v2, 304
  .line 292
    invoke-static { p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;->fromIntent(Landroid/content/Intent;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimArgs;
    move-result-object v3
  .line 291
    invoke-virtual { v1, v2, v3 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    goto/16 :L1
  :L5
  .line 293
    const-string v1, "android.media.RINGER_MODE_CHANGED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    const/16 v2, 305
    const-string v3, "android.media.EXTRA_RINGER_MODE"
    const/4 v4, -1
  .line 295
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 294
    invoke-virtual { v1, v2, v3, v5 }, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    goto/16 :L1
  :L6
  .line 296
    const-string v1, "android.intent.action.PHONE_STATE"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 297
    const-string v0, "state"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 298
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40;)Landroid/os/Handler;
    move-result-object v2
    const/16 v3, 306
    invoke-virtual { v2, v3, v0 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    goto/16 :L1
.end method
