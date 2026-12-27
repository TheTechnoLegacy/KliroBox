.class public Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;
.super Landroid/os/CountDownTimer;
.source "PatternGate.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->startLockout(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;JJ)V
  .registers 6
  .prologue
  .line 414
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-direct { p0, p2, p3, p4, p5 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 3
  .prologue
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$500(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;Z)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$400(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Landroid/widget/TextView;
    move-result-object v0
    const-string v1, "Draw pattern to unlock"
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 421
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$602(I)I
  .line 422
    return-void
.end method

.method public onTick(J)V
  .registers 10
  .prologue
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$5;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$400(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Landroid/widget/TextView;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Try again in "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-wide/16 v2, 1000
    div-long v2, p1, v2
    const-wide/16 v4, 1
    add-long/2addr v2, v4
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " seconds."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 417
    return-void
.end method
