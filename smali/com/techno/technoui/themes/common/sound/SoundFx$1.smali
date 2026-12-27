.class public Lcom/techno/technoui/themes/common/sound/SoundFx$1;
.super Landroid/content/BroadcastReceiver;
.source "SoundFx.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/sound/SoundFx;->start(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 37
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 7
  .prologue
    const/4 v3, 0
    const/4 v2, 0
  .line 40
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 41
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 42
    const-string v0, "lock"
    invoke-static { p1, v0, v3, v2 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
  :L0
  .line 50
    return-void
  :L1
  .line 43
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 44
    const-string v0, "unlock"
    invoke-static { p1, v0, v3, v2 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L0
  :L2
  .line 45
    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 46
    const-string v0, "plug"
    invoke-static { p1, v0, v3, v2 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L0
  :L3
  .line 47
    const-string v1, "android.intent.action.ACTION_POWER_DISCONNECTED"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 48
    const-string v0, "unplug"
    invoke-static { p1, v0, v3, v2 }, Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L0
.end method
