.class public Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;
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
  .line 199
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCancelled()V
  .registers 2
  .prologue
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->cancelGate()V
  .line 212
    return-void
.end method

.method public onUnlocked()V
  .registers 4
  .prologue
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlocked:Z
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->access$000(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 204
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v2, 0
    iput-object v2, v1, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->pendingLaunch:Landroid/content/Intent;
  .line 205
    if-eqz v0, :L0
  .line 206
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launch(Landroid/content/Intent;)V
  :L0
  .line 208
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
  .line 209
    return-void
.end method
