.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
.source "PiecewiseLinearIndentationFunctor.java"

.field private final mBaseValues:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private final mLinearPart:F

.method constructor <init>(IIIF)V
  .registers 7
  .prologue
  .line 60
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;-><init>(III)V
  .line 61
    new-instance v0, Ljava/util/ArrayList;
    add-int/lit8 v1, p1, 1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mBaseValues:Ljava/util/ArrayList;
  .line 62
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->initBaseValues()V
  .line 63
    iput p4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mLinearPart:F
  .line 64
    return-void
.end method

.method private getSumOfSquares(I)I
  .registers 4
  .prologue
  .line 83
    add-int/lit8 v0, p1, 1
    mul-int/2addr v0, p1
    mul-int/lit8 v1, p1, 2
    add-int/lit8 v1, v1, 1
    mul-int/2addr v0, v1
    div-int/lit8 v0, v0, 6
    return v0
.end method

.method private initBaseValues()V
  .registers 7
  .prologue
    const/4 v1, 0
  .line 67
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    add-int/lit8 v0, v0, -1
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->getSumOfSquares(I)I
    move-result v3
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mBaseValues:Ljava/util/ArrayList;
    const/4 v2, 0
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move v0, v1
    move v2, v1
  :L0
  .line 70
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    add-int/lit8 v1, v1, -1
    if-ge v0, v1, :L1
  .line 71
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    sub-int/2addr v1, v0
    add-int/lit8 v1, v1, -1
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    sub-int/2addr v4, v0
    add-int/lit8 v4, v4, -1
    mul-int/2addr v1, v4
    add-int/2addr v1, v2
  .line 72
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mBaseValues:Ljava/util/ArrayList;
    int-to-float v4, v1
    int-to-float v5, v3
    div-float/2addr v4, v5
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 70
    add-int/lit8 v0, v0, 1
    move v2, v1
    goto :L0
  :L1
  .line 74
    return-void
.end method

.method public getValue(F)F
  .registers 8
  .prologue
    const/4 v0, 0
    const/high16 v5, 0x3f800000
  .line 88
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mStackStartsAtPeek:Z
    if-eqz v1, :L0
  .line 90
    add-float/2addr p1, v5
  :L0
  .line 92
    cmpg-float v1, p1, v0
    if-gez v1, :L2
  :L1
  .line 108
    return v0
  :L2
  .line 94
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    int-to-float v0, v0
    cmpl-float v0, p1, v0
    if-ltz v0, :L3
  .line 95
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mTotalTransitionDistance:I
    int-to-float v0, v0
    goto :L1
  :L3
  .line 97
    float-to-int v1, p1
  .line 98
    int-to-float v0, v1
    sub-float v2, p1, v0
  .line 100
    if-nez v1, :L4
  .line 101
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mDistanceToPeekStart:I
    int-to-float v0, v0
    mul-float/2addr v0, v2
    goto :L1
  :L4
  .line 103
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mDistanceToPeekStart:I
    int-to-float v3, v0
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mBaseValues:Ljava/util/ArrayList;
    add-int/lit8 v4, v1, -1
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    sub-float v4, v5, v2
    mul-float/2addr v4, v0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mBaseValues:Ljava/util/ArrayList;
  .line 105
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    mul-float/2addr v0, v2
    add-float/2addr v0, v4
  .line 106
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mLinearPart:F
    sub-float v1, v5, v1
    mul-float/2addr v0, v1
    sub-float v1, p1, v5
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mMaxItemsInStack:I
    add-int/lit8 v2, v2, -1
    int-to-float v2, v2
    div-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mLinearPart:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/PiecewiseLinearIndentationFunctor;->mPeekSize:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    add-float/2addr v0, v3
  .line 108
    goto :L1
.end method
