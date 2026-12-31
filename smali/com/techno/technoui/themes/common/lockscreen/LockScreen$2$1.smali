.class Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;)V
  .registers 2
  .prologue
  .line 187
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2$1;->this$1:Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/lockscreen/LockScreen$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->access$000(Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
  .line 191
    return-void
.end method
