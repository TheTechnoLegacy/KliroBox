.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startCellActivatedAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;

.field final synthetic val$cellState:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 568
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->val$cellState:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 10
  .prologue
  .line 571
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)I
    move-result v0
    int-to-float v2, v0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)I
    move-result v0
    int-to-float v3, v0
    const-wide/16 v4, 192
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)Landroid/view/animation/Interpolator;
    move-result-object v6
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;->val$cellState:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    const/4 v8, 0
    invoke-static/range { v1 .. v8 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
  .line 573
    return-void
.end method
