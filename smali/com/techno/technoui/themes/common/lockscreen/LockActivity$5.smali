.class Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->onStop()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.field final synthetic val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 332
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 335
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-wide v2, v2, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->leftAt:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 1000
    cmp-long v0, v0, v2
    if-gez v0, :L3
    const/4 v0, 1
  :L0
  .line 336
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->shouldLock()Z
    move-result v1
    if-nez v1, :L1
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
    if-eqz v0, :L2
  :L1
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->comeBack()V
  :L2
  .line 339
    return-void
  :L3
  .line 335
    const/4 v0, 0
    goto :L0
.end method
