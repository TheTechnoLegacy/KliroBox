.class public Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
.source "PatternGate.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->pattern51(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
  .registers 2
  .prologue
  .line 147
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 154
    return-void
.end method

.method public onPatternCleared()V
  .registers 1
  .prologue
  .line 152
    return-void
.end method

.method public onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->idx51(Ljava/util/List;)[I
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$300(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;[I)V
  .line 157
    return-void
.end method

.method public onPatternStart()V
  .registers 2
  .prologue
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternGate$4;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternGate;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternGate;->access$200(Lcom/techno/technoui/themes/common/lockscreen/PatternGate;)V
  .line 150
    return-void
.end method
