.class public Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PatternGate.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$000(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    if-eqz v0, :L0
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$000(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPattern()V
  :L0
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$100(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    move-result-object v0
    if-eqz v0, :L1
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$100(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->clearPattern()V
  :L1
  .line 57
    return-void
.end method
