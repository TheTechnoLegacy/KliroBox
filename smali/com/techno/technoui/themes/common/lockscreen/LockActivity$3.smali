.class public Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;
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

.field final synthetic val$beat:Ljava/lang/Runnable;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$last:[J

.field final synthetic val$wrote:[Z

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Landroid/os/Handler;Ljava/lang/Runnable;[JLjava/io/File;[Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 119
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$h:Landroid/os/Handler;
    iput-object p3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$beat:Ljava/lang/Runnable;
    iput-object p4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$last:[J
    iput-object p5, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$f:Ljava/io/File;
    iput-object p6, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$wrote:[Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L1 .. :L4 } :L5
  .registers 9
  .prologue
    const/4 v1, 0
  .line 123
    move v2, v1
  :L0
    const/16 v0, 60
    if-ge v2, v0, :L6
  :L1
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$h:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$beat:Ljava/lang/Runnable;
    invoke-virtual { v0, v3 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 125
    const-wide/16 v4, 500
    invoke-static { v4, v5 }, Ljava/lang/Thread;->sleep(J)V
  .line 126
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$last:[J
    const/4 v3, 0
    aget-wide v6, v0, v3
    sub-long/2addr v4, v6
  .line 127
    const-wide/16 v6, 2500
    cmp-long v0, v4, v6
    if-lez v0, :L4
  .line 128
    new-instance v3, Ljava/lang/StringBuilder;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "UI thread busy for "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, " ms. Main thread stack:\n"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 129
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->getThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v4
    array-length v5, v4
    move v0, v1
  :L2
    if-ge v0, v5, :L3
    aget-object v6, v4, v0
  .line 130
    const-string v7, "  at "
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v6
    const/16 v7, 10
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 129
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 132
    new-instance v0, Ljava/io/FileWriter;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$f:Ljava/io/File;
    invoke-direct { v0, v4 }, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
  .line 133
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
  .line 134
    invoke-virtual { v0 }, Ljava/io/FileWriter;->close()V
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$3;->val$wrote:[Z
    const/4 v3, 0
    const/4 v4, 1
    aput-boolean v4, v0, v3
  :L4
  .line 123
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L5
  .line 138
    move-exception v0
  :L6
  .line 141
    return-void
.end method
