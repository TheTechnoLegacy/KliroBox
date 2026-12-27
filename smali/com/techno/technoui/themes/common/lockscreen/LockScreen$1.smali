.class public Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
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
  .line 81
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 5
  .prologue
  .line 84
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
  .line 85
    const-string v1, "android.intent.action.SCREEN_ON"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->shouldLock()Z
    move-result v0
    if-eqz v0, :L0
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
  :L0
  .line 100
    return-void
  :L1
  .line 90
    const-string v1, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
    if-nez v0, :L0
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hide()V
    goto :L0
  :L2
  .line 94
    const-string v1, "android.intent.action.USER_PRESENT"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->patternPending()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->bypassGate:Z
    if-eqz v0, :L0
  :L3
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
    goto :L0
.end method
