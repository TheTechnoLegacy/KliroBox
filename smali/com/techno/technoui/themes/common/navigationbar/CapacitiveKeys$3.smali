.class Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CapacitiveKeys.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->shell(ILjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;

.field final synthetic val$fallback:Ljava/lang/Runnable;

.field final synthetic val$keycode:I

.field final synthetic val$root:Z

.method constructor <init>(Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;ZILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 343
    iput-object p1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$root:Z
    iput p3, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$keycode:I
    iput-object p4, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$fallback:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .registers 8
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 346
  .line 347
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$root:Z
    if-eqz v2, :L3
  :L0
  .line 349
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v2
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0
    const-string v5, "su"
    aput-object v5, v3, v4
    const/4 v4, 1
    const-string v5, "-c"
    aput-object v5, v3, v4
    const/4 v4, 2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "input keyevent "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget v6, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$keycode:I
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v2, v3 }, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Process;->waitFor()I
  :L1
    move-result v2
    if-nez v2, :L5
  :L2
    move v1, v0
  :L3
  .line 354
    if-nez v1, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$fallback:Ljava/lang/Runnable;
    if-eqz v0, :L4
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->this$0:Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys$3;->val$fallback:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/navigationbar/CapacitiveKeys;->post(Ljava/lang/Runnable;)Z
  :L4
  .line 357
    return-void
  :L5
    move v0, v1
  .line 349
    goto :L2
  :L6
  .line 350
    move-exception v0
    goto :L3
.end method
