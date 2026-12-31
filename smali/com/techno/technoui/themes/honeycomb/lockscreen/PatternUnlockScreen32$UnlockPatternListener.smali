.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
.source "PatternUnlockScreen32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "UnlockPatternListener"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;

.method private constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
  .registers 2
  .prologue
  .line 375
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$1;)V
  .registers 3
  .prologue
  .line 375
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)V
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 388
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L1
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 7000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L0
  .line 394
    return-void
  :L1
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 2000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
    goto :L0
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 383
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .prologue
    const/4 v1, 1
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->checkPattern(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :L1
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v0
    sget-object v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Correct:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
  .line 399
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setDisplayMode(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;)V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v0
    const-string v2, ""
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setInstructions(Ljava/lang/String;)V
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 402
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->keyguardDone(Z)V
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportSuccessfulUnlockAttempt()V
  :L0
  .line 435
    return-void
  :L1
  .line 405
    const/4 v0, 0
  .line 406
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 2
    if-le v2, v3, :L2
  .line 407
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v2
    const/16 v3, 7000
    invoke-interface { v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L2
  .line 409
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v2
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Wrong:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setDisplayMode(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;)V
  .line 410
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 3
    if-lt v2, v3, :L3
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$608(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$708(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
    move v0, v1
  :L3
  .line 415
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$700(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)I
    move-result v2
    const/4 v3, 5
    if-lt v2, v3, :L5
  .line 417
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->setLockoutAttemptDeadline()J
    move-result-wide v2
  .line 418
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$800(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;J)V
  :L4
  .line 431
    if-eqz v0, :L0
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportFailedUnlockAttempt()V
    goto :L0
  :L5
  .line 421
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
  .line 422
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v3
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->getContext()Landroid/content/Context;
    move-result-object v4
    const-string v5, "string"
    const-string v6, "lp32_lockscreen_pattern_wrong"
    invoke-static { v4, v5, v6 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 421
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->setInstructions(Ljava/lang/String;)V
  .line 423
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;
    move-result-object v2
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/StatusView32;->updateStatusLines(Z)V
  .line 424
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
  .line 425
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Ljava/lang/Runnable;
    move-result-object v2
    const-wide/16 v4, 2000
  .line 424
    invoke-virtual { v1, v2, v4, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L4
.end method

.method public onPatternStart()V
  .registers 3
  .prologue
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;->access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/PatternUnlockScreen32;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 380
    return-void
.end method
