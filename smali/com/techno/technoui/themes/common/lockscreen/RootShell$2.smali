.class public Lcom/techno/technoui/themes/common/lockscreen/RootShell$2;
.super Ljava/lang/Thread;
.source "RootShell.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/RootShell;->dismissKeyguard()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 53
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 56
    const/4 v0, 3
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "su"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "-c"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "wm dismiss-keyguard"
    aput-object v2, v0, v1
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/RootShell;->run([Ljava/lang/String;)Ljava/lang/String;
  .line 57
    return-void
.end method
