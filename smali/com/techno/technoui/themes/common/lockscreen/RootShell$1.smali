.class public Lcom/techno/technoui/themes/common/lockscreen/RootShell$1;
.super Ljava/lang/Thread;
.source "RootShell.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/RootShell;->run([Ljava/lang/String;)Ljava/lang/String;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$p:Ljava/lang/Process;

.method constructor <init>(Ljava/lang/Process;)V
  .registers 2
  .prologue
  .line 13
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/RootShell$1;->val$p:Ljava/lang/Process;
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 17
    const-wide/16 v0, 8000
  :L0
    invoke-static { v0, v1 }, Ljava/lang/Thread;->sleep(J)V
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/RootShell$1;->val$p:Ljava/lang/Process;
    invoke-virtual { v0 }, Ljava/lang/Process;->destroy()V
  :L1
  .line 22
    return-void
  :L2
  .line 19
    move-exception v0
    goto :L1
.end method
