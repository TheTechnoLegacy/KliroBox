.class Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LockActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->showTrace(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;)V
  .registers 2
  .prologue
  .line 260
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    if-eqz v0, :L0
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->testMode:Z
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->ls:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
  :L0
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->finish()V
  .line 269
    return-void
.end method
