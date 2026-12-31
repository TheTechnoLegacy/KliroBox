.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->showGate(Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .registers 2
  .prologue
  .line 299
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCancelled()V
  .registers 2
  .prologue
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->cancelGate()V
  .line 312
    return-void
.end method

.method public onUnlocked()V
  .registers 4
  .prologue
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->access$100(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 304
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v2, 0
    iput-object v2, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 305
    if-eqz v0, :L0
  .line 306
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launch(Landroid/content/Intent;)V
  :L0
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
  .line 309
    return-void
.end method
