.class public Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;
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
  .line 248
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->enabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->shouldLock()Z
    move-result v0
    if-eqz v0, :L0
  .line 252
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$5;->val$l:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
  :L0
  .line 254
    return-void
.end method
