.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;
.super Landroid/os/CountDownTimer;
.source "KeyguardPatternView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->handleAttemptLockout(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;JJ)V
  .registers 6
  .prologue
  .line 290
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-direct { p0, p2, p3, p4, p5 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 3
  .prologue
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setEnabled(Z)V
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$900(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)V
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$602(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;I)I
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$1000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)Z
    move-result v0
    if-eqz v0, :L1
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;->ForgotLockPattern:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$1100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;)V
  :L0
  .line 310
    return-void
  :L1
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;->Normal:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$1100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$FooterMode;)V
    goto :L0
.end method

.method public onTick(J)V
  .registers 10
  .prologue
    const/4 v5, 1
  .line 294
    const-wide/16 v0, 1000
    div-long v0, p1, v0
    long-to-int v0, v0
  .line 295
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$800(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)Lcom/techno/technoui/themes/jellybean/lockscreen/SecurityMessageDisplay;
    move-result-object v1
    const-string v2, "kg_too_many_failed_attempts_countdown"
  .line 296
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/K;->str(Ljava/lang/String;)I
    move-result v2
    new-array v3, v5, [Ljava/lang/Object;
    const/4 v4, 0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    aput-object v0, v3, v4
  .line 295
    invoke-interface { v1, v2, v5, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SecurityMessageDisplay;->setMessage(IZ[Ljava/lang/Object;)V
  .line 297
    return-void
.end method
