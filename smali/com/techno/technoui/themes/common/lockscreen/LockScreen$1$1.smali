.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;)V
  .registers 2
  .prologue
  .line 145
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    iget-boolean v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->held:Z
    if-eqz v0, :L0
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->attached:Z
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->show()V
  :L0
  .line 152
    return-void
.end method
