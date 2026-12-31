.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
.source "PatternUnlockScreen23.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "UnlockPatternListener"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;

.method private constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .registers 2
  .prologue
  .line 489
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$1;)V
  .registers 3
  .prologue
  .line 489
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 502
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L1
  .line 503
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 7000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L0
  .line 508
    return-void
  :L1
  .line 506
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 2000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
    goto :L0
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 497
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$400(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->checkPattern(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :L1
  .line 512
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Correct:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
  .line 513
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setDisplayMode(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;)V
  .line 514
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    const-string v1, ""
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$502(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Ljava/lang/String;)Ljava/lang/String;
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$600(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .line 516
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->keyguardDone(Z)V
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportSuccessfulUnlockAttempt()V
  :L0
  .line 540
    return-void
  :L1
  .line 519
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L2
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 7000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L2
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Wrong:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setDisplayMode(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;)V
  .line 523
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 3
    if-lt v0, v1, :L3
  .line 524
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$708(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
  .line 525
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$808(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
  .line 526
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$100(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportFailedUnlockAttempt()V
  :L3
  .line 528
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$800(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)I
    move-result v0
    const/4 v1, 5
    if-lt v0, v1, :L4
  .line 529
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$400(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->setLockoutAttemptDeadline()J
    move-result-wide v0
  .line 530
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v2, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$900(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;J)V
    goto :L0
  :L4
  .line 533
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "string"
    const-string v4, "lp23_lockscreen_pattern_wrong"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$502(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;Ljava/lang/String;)Ljava/lang/String;
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$600(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)V
  .line 535
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
  .line 536
    invoke-static { v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$300(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 2000
  .line 535
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->postDelayed(Ljava/lang/Runnable;J)Z
    goto/16 :L0
.end method

.method public onPatternStart()V
  .registers 3
  .prologue
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$000(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;
    invoke-static { v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;->access$300(Lcom/techno/technoui/themes/gingerbread/lockscreen/PatternUnlockScreen23;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 494
    return-void
.end method
