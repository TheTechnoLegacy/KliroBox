.class Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.source "LockActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/LockActivity;->installCrashLog()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/LockActivity;Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 169
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/LockActivity;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->val$f:Ljava/io/File;
    iput-object p3, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 173
    new-instance v0, Ljava/io/FileWriter;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->val$f:Ljava/io/File;
    invoke-direct { v0, v1 }, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
  .line 174
    invoke-static { p2 }, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
  .line 175
    invoke-virtual { v0 }, Ljava/io/FileWriter;->close()V
  :L1
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :L2
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/LockActivity$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;
    invoke-interface { v0, p1, p2 }, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
  :L2
  .line 182
    return-void
  :L3
  .line 176
    move-exception v0
    goto :L1
.end method
