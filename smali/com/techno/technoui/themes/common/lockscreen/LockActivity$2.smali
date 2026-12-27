.class public Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->startHangWatch()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$last:[J

.field final synthetic val$wrote:[Z

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;[J[ZLjava/io/File;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 109
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$last:[J
    iput-object p3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$wrote:[Z
    iput-object p4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$f:Ljava/io/File;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$last:[J
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    aput-wide v2, v0, v1
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$wrote:[Z
    aget-boolean v0, v0, v1
    if-eqz v0, :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$wrote:[Z
    aput-boolean v1, v0, v1
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$2;->val$f:Ljava/io/File;
    invoke-virtual { v0 }, Ljava/io/File;->delete()Z
  :L0
  .line 117
    return-void
.end method
