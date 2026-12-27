.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;
.super Landroid/os/CountDownTimer;
.source "PatternUnlockScreen32.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->handleAttemptLockout(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;JJ)V
  .registers 6
  .prologue
  .line 442
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-direct { p0, p2, p3, p4, p5 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 7
  .prologue
    const/4 v5, 1
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v0
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setEnabled(Z)V
  .line 456
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
  .line 457
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp32_lockscreen_pattern_instructions"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 456
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setInstructions(Ljava/lang/String;)V
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v0
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 460
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$702(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;I)I
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$900(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Z
    move-result v0
    if-eqz v0, :L1
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$1000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
  :L0
  .line 466
    return-void
  :L1
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;->Normal:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$1000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$FooterMode;)V
    goto :L0
.end method

.method public onTick(J)V
  .registers 10
  .prologue
    const/4 v6, 1
  .line 446
    const-wide/16 v0, 1000
    div-long v0, p1, v0
    long-to-int v0, v0
  .line 447
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
  .line 448
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "lp32_lockscreen_too_many_failed_attempts_countdown"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    new-array v4, v6, [Ljava/lang/Object;
    const/4 v5, 0
  .line 449
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    aput-object v0, v4, v5
  .line 447
    invoke-virtual { v2, v3, v4 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setInstructions(Ljava/lang/String;)V
  .line 450
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$4;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v0
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 451
    return-void
.end method
