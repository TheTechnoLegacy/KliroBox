.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
.source "KeyguardPatternView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "UnlockPatternListener"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;

.method private constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
  .registers 2
  .prologue
  .line 230
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$1;)V
  .registers 3
  .prologue
  .line 230
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)V
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 242
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L1
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    const-wide/16 v2, 7000
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
  :L0
  .line 248
    return-void
  :L1
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    const-wide/16 v2, 2000
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
    goto :L0
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 237
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
    const/4 v4, 1
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->checkPattern(Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :L1
  .line 252
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->reportSuccessfulUnlockAttempt()V
  .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .line 254
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$502(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;I)I
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->dismiss(Z)V
  :L0
  .line 275
    return-void
  :L1
  .line 257
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 2
    if-le v0, v1, :L2
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    const-wide/16 v2, 7000
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
  :L2
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .line 261
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 3
    if-lt v0, v1, :L3
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$508(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$608(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->reportFailedUnlockAttempt()V
  :L3
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)I
    move-result v0
    const/4 v1, 5
    if-lt v0, v1, :L4
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->setLockoutAttemptDeadline()J
    move-result-wide v0
  .line 269
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v2, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;J)V
    goto :L0
  :L4
  .line 271
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$800(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;
    move-result-object v0
    const-string v1, "kg_wrong_pattern"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->str(Ljava/lang/String;)I
    move-result v1
    invoke-interface { v0, v1, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SecurityMessageDisplay44;->setMessage(IZ)V
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 2000
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method public onPatternStart()V
  .registers 3
  .prologue
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44$UnlockPatternListener;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardPatternView44;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 234
    return-void
.end method
