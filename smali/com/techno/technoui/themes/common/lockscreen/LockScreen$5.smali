.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field final synthetic val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 428
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-eqz v0, :L0
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$5;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->close()V
  :L0
  .line 434
    return-void
.end method
