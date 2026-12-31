.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->hideAnimated()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field done:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;

.field final synthetic val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
  .registers 3
  .prologue
  .line 413
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 417
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->done:Z
    if-eqz v0, :L1
  :L0
  .line 424
    return-void
  :L1
  .line 420
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->done:Z
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->closing:Z
    if-eqz v0, :L0
  .line 422
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$4;->val$a:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->close()V
    goto :L0
.end method
