.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;

.field final synthetic val$on:Z

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 479
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;->this$1:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;->val$on:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 6
  :L0
  .prologue
  .line 483
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    const/4 v0, 3
    new-array v2, v0, [Ljava/lang/String;
    const/4 v0, 0
    const-string v3, "su"
    aput-object v3, v2, v0
    const/4 v0, 1
    const-string v3, "-c"
    aput-object v3, v2, v0
    const/4 v3, 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "cmd connectivity airplane-mode "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
  .line 484
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$7$1;->val$on:Z
    if-eqz v0, :L3
    const-string v0, "enable"
  :L1
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    aput-object v0, v2, v3
  .line 483
    invoke-virtual { v1, v2 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v0
  .line 484
    invoke-virtual { v0 }, Ljava/lang/Process;->waitFor()I
  :L2
  .line 488
    return-void
  :L3
  .line 484
    const-string v0, "disable"
  :L4
    goto :L1
  :L5
  .line 485
    move-exception v0
    goto :L2
.end method
