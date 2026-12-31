.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;
.super Landroid/os/CountDownTimer;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->handleAttemptLockout(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;JJ)V
  .registers 6
  .prologue
  .line 547
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-direct { p0, p2, p3, p4, p5 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 6
  .prologue
  .line 560
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setEnabled(Z)V
  .line 561
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_pattern_instructions"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$502(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Ljava/lang/String;)Ljava/lang/String;
  .line 562
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$600(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .line 564
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$802(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;I)I
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$1000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Z
    move-result v0
    if-eqz v0, :L1
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$1100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
  :L0
  .line 570
    return-void
  :L1
  .line 568
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;->Normal:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$1100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$FooterMode;)V
    goto :L0
.end method

.method public onTick(J)V
  .registers 10
  .prologue
  .line 551
    const-wide/16 v0, 1000
    div-long v0, p1, v0
    long-to-int v0, v0
  .line 552
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
  .line 553
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp23_lockscreen_too_many_failed_attempts_countdown"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
  .line 554
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    aput-object v0, v4, v5
  .line 552
    invoke-virtual { v2, v3, v4 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$502(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Ljava/lang/String;)Ljava/lang/String;
  .line 555
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$4;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$600(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .line 556
    return-void
.end method
