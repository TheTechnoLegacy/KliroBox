.class public Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "QsDragGrid.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/settings/interfaces/QsDragGrid;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsDragGrid;)V
  .registers 2
  .prologue
  .line 88
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 8
  .prologue
    const/4 v6, 0
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    const/4 v1, -1
    if-eq v0, v1, :L3
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v1, v1, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    mul-int/lit8 v1, v1, 3
    if-ge v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    if-lez v0, :L2
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    add-int/lit8 v1, v1, -20
    iput v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  :L0
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->clampScroll()V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    const/4 v1, 1
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLeft()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v3 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getTop()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v4 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getRight()I
    move-result v4
    iget-object v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v5 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getBottom()I
    move-result v5
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onLayout(ZIIII)V
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    cmpl-float v0, v0, v6
    if-eqz v0, :L1
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget-object v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->handler:Landroid/os/Handler;
    const-wide/16 v2, 25
    invoke-virtual { v0, p0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L1
  .line 107
    return-void
  :L2
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getBottom()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    invoke-virtual { v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getTop()I
    move-result v2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v2, v2, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    mul-int/lit8 v2, v2, 3
    sub-int/2addr v1, v2
    if-le v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    iget-object v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
  .line 94
    invoke-virtual { v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getMaxScroll()I
    move-result v1
    if-ge v0, v1, :L0
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    add-int/lit8 v1, v1, 20
    iput v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    goto :L0
  :L3
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    cmpl-float v0, v0, v6
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget-boolean v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    if-nez v0, :L0
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v2, v2, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    float-to-double v2, v1
    const-wide v4, 4606281698874543309L
    mul-double/2addr v2, v4
    double-to-float v1, v2
    iput v1, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iget v0, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    float-to-double v0, v0
    const-wide v2, 4598175219545276416L
    cmpg-double v0, v0, v2
    if-gez v0, :L0
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsDragGrid;
    iput v6, v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    goto/16 :L0
.end method
