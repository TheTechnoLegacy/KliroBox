.class public Lcom/techno/technoui/themes/common/quicksettings/QsExtra$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;->root(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$cmd:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 55
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$1;->val$cmd:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 58
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    const/4 v1, 3
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "su"
    aput-object v3, v1, v2
    const/4 v2, 1
    const-string v3, "-c"
    aput-object v3, v1, v2
    const/4 v2, 2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$1;->val$cmd:Ljava/lang/String;
    aput-object v3, v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v0
  .line 59
    invoke-virtual { v0 }, Ljava/lang/Process;->waitFor()I
  :L1
  .line 62
    return-void
  :L2
  .line 60
    move-exception v0
    goto :L1
.end method
