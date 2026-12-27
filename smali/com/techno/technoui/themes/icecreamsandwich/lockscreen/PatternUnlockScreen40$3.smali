.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;
.super Landroid/os/CountDownTimer;
.source "PatternUnlockScreen40.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->handleAttemptLockout(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;JJ)V
  .registers 6
  .prologue
  .line 382
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-direct { p0, p2, p3, p4, p5 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 7
  .prologue
    const/4 v5, 1
  .line 395
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v0
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setEnabled(Z)V
  .line 396
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
  .line 397
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "kg40_lockscreen_pattern_instructions"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 396
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setInstructionText(Ljava/lang/String;)V
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v0
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$702(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;I)I
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$900(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Z
    move-result v0
    if-eqz v0, :L1
  .line 402
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
  :L0
  .line 406
    return-void
  :L1
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$1000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$FooterMode;)V
    goto :L0
.end method

.method public onTick(J)V
  .registers 10
  .prologue
    const/4 v6, 1
  .line 386
    const-wide/16 v0, 1000
    div-long v0, p1, v0
    long-to-int v0, v0
  .line 387
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
  .line 388
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "string"
    const-string v5, "kg40_lockscreen_too_many_failed_attempts_countdown"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    new-array v4, v6, [Ljava/lang/Object;
    const/4 v5, 0
  .line 389
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    aput-object v0, v4, v5
  .line 387
    invoke-virtual { v2, v3, v4 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setInstructionText(Ljava/lang/String;)V
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v0
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
  .line 391
    return-void
.end method
