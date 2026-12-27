.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
.source "PatternUnlockScreen40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "UnlockPatternListener"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;

.method private constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
  .registers 2
  .prologue
  .line 314
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$1;)V
  .registers 3
  .prologue
  .line 314
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)V
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 327
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L1
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 7000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L0
  .line 333
    return-void
  :L1
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    const/16 v1, 2000
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
    goto :L0
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 322
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .prologue
    const/4 v1, 1
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->checkPattern(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :L1
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v0
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 338
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setDisplayMode(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;)V
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v0
    const-string v2, ""
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setInstructionText(Ljava/lang/String;)V
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->keyguardDone(Z)V
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportSuccessfulUnlockAttempt()V
  :L0
  .line 375
    return-void
  :L1
  .line 345
    const/4 v0, 0
  .line 346
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 2
    if-le v2, v3, :L2
  .line 347
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v2
    const/16 v3, 7000
    invoke-interface { v2, v3 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->pokeWakelock(I)V
  :L2
  .line 349
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v2
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setDisplayMode(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;)V
  .line 350
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 3
    if-lt v2, v3, :L3
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$608(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$708(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
    move v0, v1
  :L3
  .line 355
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$700(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)I
    move-result v2
    const/4 v3, 5
    if-lt v2, v3, :L5
  .line 357
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtilsOld;->setLockoutAttemptDeadline()J
    move-result-wide v2
  .line 358
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$800(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;J)V
  :L4
  .line 371
    if-eqz v0, :L0
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;->reportFailedUnlockAttempt()V
    goto :L0
  :L5
  .line 361
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
  .line 362
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v3
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->getContext()Landroid/content/Context;
    move-result-object v4
    const-string v5, "string"
    const-string v6, "kg40_lockscreen_pattern_wrong"
    invoke-static { v4, v5, v6 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    invoke-virtual { v3, v4 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 361
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->setInstructionText(Ljava/lang/String;)V
  .line 363
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    move-result-object v2
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->updateStatusLines(Z)V
  .line 364
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
  .line 365
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Ljava/lang/Runnable;
    move-result-object v2
    const-wide/16 v4, 2000
  .line 364
    invoke-virtual { v1, v2, v4, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L4
.end method

.method public onPatternStart()V
  .registers 3
  .prologue
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/PatternUnlockScreen40;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 319
    return-void
.end method
