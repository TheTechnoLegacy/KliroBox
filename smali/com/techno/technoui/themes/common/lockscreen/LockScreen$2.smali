.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;
.super Landroid/content/BroadcastReceiver;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 2
  .prologue
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 7
  .prologue
  .line 167
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 168
    const-string v1, "android.intent.action.SCREEN_ON"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->shouldLock()Z
    move-result v0
    if-eqz v0, :L0
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
  :L0
  .line 197
    return-void
  :L1
  .line 173
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v0, :L0
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
    goto :L0
  :L2
  .line 177
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->patternPending()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
    if-eqz v0, :L0
  :L3
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
    goto :L0
  :L4
  .line 182
    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 184
    const-string v0, "reason"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 185
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v1, :L0
    const-string v1, "homekey"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L5
    const-string v1, "recentapps"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  :L5
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->leftAt:J
  .line 187
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;)V
  .line 193
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
    const-wide/16 v2, 250
    invoke-virtual { v1, v0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 194
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->h:Landroid/os/Handler;
    const-wide/16 v2, 900
    invoke-virtual { v1, v0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
